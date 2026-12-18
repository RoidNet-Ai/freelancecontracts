#!/usr/bin/env python3
"""Release-emulator proof for freelancecontracts (CI only).

Drives the exact release APK through onboarding, paywall, discount,
free/locked content, clauses, letters and settings with uiautomator
dumps + screenshots. Prices and ad fill are recorded as PROOF_* lines
(they depend on Play/AdMob serving a sideloaded build); navigation,
free content, the locked gate and no-crash are hard assertions.
"""
import os, re, subprocess, sys, time
import xml.etree.ElementTree as ET

PKG = "com.roidnet.freelancecontracts"
APK = sys.argv[1]
OUT = "proof"
os.makedirs(OUT, exist_ok=True)
fails = []

def sh(*args, timeout=120):
    r = subprocess.run(args, capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout or "") + (r.stderr or "")

def adb(*args, timeout=120):
    return sh("adb", *args, timeout=timeout)

def log(k, v):
    print(f"PROOF_{k} {v}", flush=True)

def dump():
    adb("shell", "uiautomator", "dump", "/sdcard/ui.xml")
    _, out = adb("exec-out", "cat", "/sdcard/ui.xml")
    nodes = []
    try:
        root = ET.fromstring(out[out.index("<?xml"):])
    except Exception:
        return nodes
    for n in root.iter("node"):
        b = n.get("bounds", "")
        m = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", b)
        if not m:
            continue
        x1, y1, x2, y2 = map(int, m.groups())
        nodes.append({"text": n.get("text", ""), "desc": n.get("content-desc", ""),
                      "cx": (x1 + x2) // 2, "cy": (y1 + y2) // 2,
                      "x1": x1, "y1": y1, "x2": x2, "y2": y2,
                      "clickable": n.get("clickable") == "true", "cls": n.get("class","")})
    return nodes

def texts(nodes):
    return [n["text"] or n["desc"] for n in nodes if n["text"] or n["desc"]]

def shot(name):
    adb("shell", "screencap", "-p", f"/sdcard/{name}.png")
    adb("pull", f"/sdcard/{name}.png", f"{OUT}/{name}.png")
    log("SHOT", name)

def tap_xy(x, y, wait=2.5):
    adb("shell", "input", "tap", str(x), str(y))
    time.sleep(wait)

def find(nodes, needle, exact=False):
    for n in nodes:
        for v in (n["text"], n["desc"]):
            if v and ((v == needle) if exact else (needle.lower() in v.lower())):
                return n
    return None

def wait_for(needle, timeout=45, exact=False):
    end = time.time() + timeout
    nodes = []
    while time.time() < end:
        nodes = dump()
        # UMP consent, if it ever shows on the runner's region.
        c = find(nodes, "Consent", exact=True) or find(nodes, "I consent")
        if c and find(nodes, "Do not consent"):
            log("UMP", "consent form shown, tapping Consent")
            tap_xy(c["cx"], c["cy"], 3)
            continue
        if find(nodes, needle, exact):
            return nodes
        time.sleep(2)
    return nodes

def tap_text(needle, timeout=30, exact=False, required=True):
    nodes = wait_for(needle, timeout, exact)
    n = find(nodes, needle, exact)
    if not n:
        log("TAP_MISS", needle)
        if required:
            fails.append(f"tap:{needle}")
        return False
    tap_xy(n["cx"], n["cy"])
    return True

def back(wait=2.5):
    adb("shell", "input", "keyevent", "4")
    time.sleep(wait)

def screen_w():
    _, size = adb("shell", "wm", "size")
    m = re.search(r"(\d+)x(\d+)", size)
    return int(m.group(1)) if m else 1080

def back_to_home():
    for _ in range(4):
        nodes = dump()
        if find(nodes, "of 27 free") or find(nodes, "Tab 1 of 4"):
            return True
        back()
    return False

def swipe_up():
    _, size = adb("shell", "wm", "size")
    m = re.search(r"(\d+)x(\d+)", size)
    w, h = (int(m.group(1)), int(m.group(2))) if m else (1080, 1920)
    adb("shell", "input", "swipe", str(w // 2), str(int(h * 0.62)),
        str(w // 2), str(int(h * 0.28)), "400")
    time.sleep(1.8)

def prices(nodes):
    return sorted({t for t in texts(nodes)
                   if re.search(r"[$€£]\s?\d|\d+[.,]\d{2}\s?(USD|EUR|TRY|TL)", t)})

# --- clean install of the exact release APK ---
adb("uninstall", PKG)
rc, out = adb("install", APK, timeout=300)
log("INSTALL", f"rc={rc} {out.strip()[-120:]}")
if rc != 0:
    fails.append("install")
_, out = adb("shell", "dumpsys", "package", PKG)
for key in ("versionName", "versionCode"):
    m = re.search(rf"{key}=(\S+)", out)
    log(key.upper(), m.group(1) if m else "missing")
adb("shell", "logcat", "-c")

# Launcher icon (drawer), then launch.
adb("shell", "input", "keyevent", "3"); time.sleep(2)
swipe_up(); time.sleep(2)
shot("00_launcher")
adb("shell", "monkey", "-p", PKG, "-c", "android.intent.category.LAUNCHER", "1")
time.sleep(6)

nodes = wait_for("Never work without a contract", 60)
shot("01_onboarding")
log("ONBOARDING", bool(find(nodes, "Never work without a contract")))
if not find(nodes, "Continue"):
    fails.append("onboarding")
tap_text("Continue", exact=True)
tap_text("Continue", exact=True)
tap_text("Continue", exact=True)
nodes = dump()
shot("01b_onboarding_pdf")
log("ONBOARDING_PDF_PAGE", bool(find(nodes, "Add clauses, send a PDF")))
if not find(nodes, "Add clauses, send a PDF"):
    fails.append("onboarding-pdf-page")
tap_text("Start", exact=True)

# Paywall once after onboarding.
nodes = wait_for("Everything unlocked", 60)
end = time.time() + 75
while time.time() < end and not prices(nodes):
    if find(nodes, "not available") or find(nodes, "unavailable"):
        break
    time.sleep(3); nodes = dump()
shot("02_paywall")
log("PAYWALL_PRICES", prices(nodes))
log("PAYWALL_TEXTS", [t for t in texts(nodes) if t][:25])
if not find(nodes, "Everything unlocked"):
    fails.append("paywall")

# Close -> discount page.
n = find(nodes, "Not now", exact=True)
if n:
    tap_xy(n["cx"], n["cy"], 3)
else:
    _, size = adb("shell", "wm", "size")
    w = int(re.search(r"(\d+)x", size).group(1))
    tap_xy(w - 70, 150, 3)
nodes = wait_for("Wait: a lower price", 45)
end = time.time() + 75
while time.time() < end and not prices(nodes):
    if find(nodes, "not available") or find(nodes, "unavailable"):
        break
    time.sleep(3); nodes = dump()
shot("03_discount")
log("DISCOUNT_PRICES", prices(nodes))
log("DISCOUNT_TEXTS", [t for t in texts(nodes) if t][:25])
if not find(nodes, "Wait: a lower price"):
    fails.append("discount")
n = find(nodes, "Not now", exact=True)
if n:
    tap_xy(n["cx"], n["cy"], 3)
else:
    back(3)

# Home: free slice + rewarded entry + banner area above bottom bar.
nodes = wait_for("Favorites", 45)
time.sleep(18)  # give banner/native a chance to fill
nodes = dump()
if not find(nodes, "of 27 free"):
    swipe_up()
    nodes = dump()
shot("04_home")
log("HOME_TEXTS", [t for t in texts(nodes) if t][:30])
log("REWARDED_ENTRY_HOME", bool(find(nodes, "Watch a short ad")))
if not find(nodes, "of 27 free"):
    fails.append("home-free-count")

# Free contract opens: tap list tiles until
# one opens without the locked box; locked tiles carry a PRO badge.
def tile_nodes(nodes):
    out = []
    for n in nodes:
        txt = n["text"] or n["desc"]
        if "\n" in txt and 350 < n["cy"] < 1600 and "Tab " not in txt \
                and "free" not in txt.split("\n")[0] and len(txt) > 25:
            out.append(n)
    return out

def open_tile(want_locked, tries=14):
    seen = set()
    for _ in range(tries):
        nodes = dump()
        for n in tile_nodes(nodes):
            key = (n["text"] or n["desc"])[:60]
            if key in seen:
                continue
            seen.add(key)
            tap_xy(screen_w() // 2, n["cy"], 3.5)
            page = dump()
            locked = bool(find(page, "Part of Pro"))
            if locked == want_locked and not find(page, "of 27 free"):
                return True, key, page
            back_to_home()
            break
        else:
            swipe_up()
            continue
        swipe_up()
    return False, "", dump()

opened, free_title, nodes = open_tile(False)
shot("05_free_contract")
log("FREE_CONTRACT_TITLE", free_title)
log("FREE_CONTRACT_LOCKED_BOX", bool(find(nodes, "Part of Pro")))
log("FREE_CONTRACT_TEXTS", [t for t in texts(nodes) if t][:15])
if not opened:
    fails.append("free-contract")
back_to_home()

# Locked contract: gate + rewarded entry + See Pro -> paywall -> discount -> home.
locked, locked_title, nodes = open_tile(True)
shot("06_locked_contract")
log("LOCKED_GATE", locked)
log("LOCKED_TITLE", locked_title)
log("REWARDED_BUTTON", bool(find(nodes, "Watch and open this one")))
if not locked:
    fails.append("locked-gate")
if find(nodes, "See Pro"):
    tap_text("See Pro", exact=True)
    nodes = wait_for("Everything unlocked", 45)
    log("LOCKED_TO_PAYWALL", bool(find(nodes, "Everything unlocked")))
    n = find(nodes, "Not now", exact=True)
    if n: tap_xy(n["cx"], n["cy"], 3)
    nodes = wait_for("Wait: a lower price", 45)
    log("LOCKED_TO_DISCOUNT", bool(find(nodes, "Wait: a lower price")))
    n = find(nodes, "Not now", exact=True)
    if n: tap_xy(n["cx"], n["cy"], 3)
else:
    back_to_home()

# Build a contract with an added clause, then save a real PDF.
# Relaunch to a known home state (discount/interstitial can leave the
# stack anywhere); dismiss an app-open ad if it appears.
adb("shell", "am", "force-stop", PKG)
time.sleep(2)
adb("shell", "monkey", "-p", PKG, "-c", "android.intent.category.LAUNCHER", "1")
nodes = wait_for("Favorites", 60)
if not find(nodes, "Favorites"):
    back()
    nodes = wait_for("Favorites", 45)
log("RELAUNCH_HOME", bool(find(nodes, "Favorites")))
nodes = dump()
tab_nodes = [n for n in nodes if "Contracts" in (n["text"] + n["desc"])]
if tab_nodes:
    n = max(tab_nodes, key=lambda x: x["cy"])
    tap_xy(n["cx"], n["cy"], 3)
# scroll back to the top of the contracts list
for _ in range(3):
    _, size = adb("shell", "wm", "size")
    m = re.search(r"(\d+)x(\d+)", size)
    w, h = (int(m.group(1)), int(m.group(2))) if m else (1080, 1920)
    adb("shell", "input", "swipe", str(w // 2), str(int(h * 0.30)),
        str(w // 2), str(int(h * 0.75)), "400")
    time.sleep(1.2)
nodes = dump()
log("HOME_FAVORITES_CARD", bool(find(nodes, "Favorites", exact=True)))
log("HOME_PROFILE_CARD", bool(find(nodes, "My details", exact=True)))
opened = False
for _try in range(8):
    nodes = dump()
    n = find(nodes, "Fixed-fee project agreement")
    if n and 300 < n["cy"] < 2100:
        tap_xy(screen_w() // 2, n["cy"], 3)
        # "Use this template" sits below the clause list on the detail
        # page; scroll until it is on screen.
        for _s in range(8):
            nodes = dump()
            if find(nodes, "Use this template"):
                opened = True
                break
            swipe_up()
        if opened:
            break
        back(); time.sleep(1)
    swipe_up()
if opened and find(nodes, "Use this template"):
    tap_text("Use this template", exact=True)
    time.sleep(2)
    nodes = dump(); shot("05b_builder")
    edits = [n for n in nodes if "EditText" in n.get("cls","")]
    log("BUILDER_FIELDS", len(edits))
    # placeholders order: start, freelancer, client, ... fill 2nd and 3rd
    for idx, value in ((1, "SaraHaddad"), (2, "NorthwindStudio")):
        nodes = dump()
        edits = [n for n in nodes if "EditText" in n.get("cls","")]
        if idx < len(edits):
            tap_xy(edits[idx]["cx"], edits[idx]["cy"], 1.5)
            adb("shell", "input", "text", value)
            time.sleep(1)
            adb("shell", "input", "keyevent", "111")
            time.sleep(1)
    # Add clauses: scroll to the button, pick the first free clause.
    for _ in range(6):
        nodes = dump()
        if find(nodes, "Add clauses to this contract"):
            break
        swipe_up()
    if tap_text("Add clauses to this contract", required=False):
        time.sleep(2)
        nodes = dump(); shot("05c_clause_picker")
        log("CLAUSE_PICKER", bool(find(nodes, "Search clauses")))
        # tap the first clause row that is not locked (no lock subtitle)
        picked = False
        for n in tile_nodes(nodes) + [x for x in nodes if x["clickable"]]:
            txt = n["text"] or n["desc"]
            if txt and "Part of Pro" not in txt and 350 < n["cy"] < 2000 and len(txt) > 20:
                tap_xy(screen_w() // 2, n["cy"], 2)
                picked = True
                break
        log("CLAUSE_PICKED_TAP", picked)
        tap_text("Done", required=False)
        time.sleep(2)
    for _ in range(6):
        nodes = dump()
        if find(nodes, "Build contract", exact=True):
            break
        swipe_up()
    if tap_text("Build contract", exact=True, required=False):
        time.sleep(3)
        nodes = dump(); shot("05d_preview_pdf")
        log("PREVIEW_SHARE_PDF", bool(find(nodes, "Share PDF", exact=True)))
        log("PREVIEW_SAVE_PDF", bool(find(nodes, "Save PDF", exact=True)))
        if not find(nodes, "Save PDF", exact=True):
            fails.append("preview-pdf-buttons")
        if tap_text("Save PDF", exact=True, required=False):
            nodes = wait_for("PDF saved", 20)
            shot("05e_pdf_saved")
            log("PDF_SAVED_TOAST", [t for t in texts(nodes) if "PDF" in t][:5])
            if not find(nodes, "PDF saved"):
                fails.append("pdf-save-toast")
    else:
        fails.append("build-contract")
else:
    fails.append("builder-open")
back_to_home()


back_to_home()
# Native ad slot lives after the 5th contract tile; scroll the list.
nodes = dump()
tab_nodes = [n for n in nodes if "Contracts" in (n["text"] + n["desc"])]
if tab_nodes:
    n = max(tab_nodes, key=lambda x: x["cy"])
    tap_xy(n["cx"], n["cy"], 3)
native_seen = False
for i in range(8):
    nodes = dump()
    if find(nodes, "Ad", exact=True) or find(nodes, "Advertisement") or find(nodes, "Test Ad"):
        native_seen = True
        break
    swipe_up()
shot("07_native_scroll")
log("NATIVE_VISIBLE", native_seen)

# Clauses + letters: a free item opens in each.
for tab, name in (("Clauses", "08_clauses"), ("Letters", "09_letters")):
    back_to_home()
    nodes = dump()
    tab_nodes = [n for n in nodes if tab in (n["text"] + n["desc"])]
    if tab_nodes:
        n = max(tab_nodes, key=lambda x: x["cy"])
        tap_xy(n["cx"], n["cy"], 3)
    else:
        fails.append("tab:" + tab)
    time.sleep(2)
    nodes = dump(); shot(name)
    log(name.upper() + "_TEXTS", [t for t in texts(nodes) if t][:20])
    done = False
    seen = set()
    for _ in range(10):
        nodes = dump()
        cand = [n for n in tile_nodes(nodes)
                if (n["text"] or n["desc"])[:60] not in seen]
        if cand:
            n = cand[0]
            seen.add((n["text"] or n["desc"])[:60])
            tap_xy(screen_w() // 2, n["cy"], 3.5)
            page = dump()
            if not find(page, "Part of Pro"):
                done = True
                break
            back()
            # back from a clause/letter returns to its tab list
            time.sleep(1)
        swipe_up()
    nodes = dump()
    shot(name + "_free")
    log(name.upper() + "_FREE_LOCKED_BOX", bool(find(nodes, "Part of Pro")))
    if not done or find(nodes, "Part of Pro"):
        fails.append(name + "-free")
    back_to_home()

# Settings: WhatsApp button, no phone number as text.
nodes = dump()
tab_nodes = [n for n in nodes if "Settings" in (n["text"] + n["desc"])]
if tab_nodes:
    n = max(tab_nodes, key=lambda x: x["cy"])
    tap_xy(n["cx"], n["cy"], 3)
time.sleep(2)
for _ in range(8):
    nodes = dump()
    if find(nodes, "WhatsApp", exact=True):
        break
    swipe_up()
nodes = dump()
shot("10_settings")
all_text = " | ".join(texts(nodes))
log("SETTINGS_WHATSAPP", bool(find(nodes, "WhatsApp", exact=True)))
log("SETTINGS_PHONE_TEXT", bool(re.search(r"\+\d{9,}", all_text)))
log("SETTINGS_TEXTS", [t for t in texts(nodes) if t][:25])
if not find(nodes, "WhatsApp", exact=True):
    fails.append("settings-whatsapp")
if re.search(r"\+\d{9,}", all_text):
    fails.append("settings-phone-visible")

# App-open: background then foreground.
adb("shell", "input", "keyevent", "3"); time.sleep(4)
adb("shell", "monkey", "-p", PKG, "-c", "android.intent.category.LAUNCHER", "1")
time.sleep(8)
shot("11_appopen_return")
_, pid = adb("shell", "pidof", PKG)
log("PID", pid.strip())
if not pid.strip():
    fails.append("process-dead")

_, logcat = adb("shell", "logcat", "-d", timeout=120)
open(f"{OUT}/logcat.txt", "w").write(logcat)
for pat in ("AdsInit:", "Ads: banner", "Ads: native", "Ads: interstitial",
            "Ads: app-open", "Ads: rewarded", "Billing:", "FATAL EXCEPTION"):
    hits = [l.strip()[-220:] for l in logcat.splitlines() if pat in l]
    log("LOGCAT_" + pat.replace(" ", "_").replace(":", ""), hits[-4:])
if "FATAL EXCEPTION" in logcat:
    fails.append("fatal")

log("FAILS", fails)
print("PROOF_RESULT", "PASS" if not fails else "FAIL " + ",".join(fails))
sys.exit(1 if fails else 0)
