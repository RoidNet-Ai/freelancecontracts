#!/usr/bin/env python3
"""Live store audit/apply for com.roidnet.freelancecontracts (API only).
Modes: inspect (read-only) | apply (create/fix products, listings text,
review notes, RC structure; NEVER submits for review / publishes).
Prints ids/counts/status only; never prints secrets."""
import json, os, sys, time
import requests

PKG = "com.roidnet.freelancecontracts"
MODE = sys.argv[1] if len(sys.argv) > 1 else "inspect"
APPLY = MODE == "apply"
OUT = {}
def log(section, **kw):
    OUT.setdefault(section, {}).update(kw)
    print(section, json.dumps(kw, ensure_ascii=False)[:3000], flush=True)

# ---------------- Google Play ----------------
def play_token():
    raw = os.environ.get("PLAY_SA_JSON", "").strip()
    if not raw:
        return None
    from google.oauth2 import service_account
    from google.auth.transport.requests import Request
    creds = service_account.Credentials.from_service_account_info(
        json.loads(raw), scopes=["https://www.googleapis.com/auth/androidpublisher"])
    creds.refresh(Request())
    return creds.token

def play():
    tok = play_token()
    if not tok:
        log("PLAY", error="secret empty"); return
    H = {"Authorization": f"Bearer {tok}"}
    B = f"https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}"
    r = requests.get(B, headers=H, timeout=60)
    log("PLAY_APP_GET", status=r.status_code, body=r.text[:300])
    for name, path in [("subscriptions", "/subscriptions"), ("inappproducts", "/inappproducts"),
                       ("onetimeproducts", "/oneTimeProducts")]:
        r = requests.get(B + path, headers=H, timeout=60)
        log("PLAY_" + name.upper(), status=r.status_code, body=r.text[:1200])
        if r.status_code == 200 and name == "subscriptions":
            for s in r.json().get("subscriptions", []):
                for bp in s.get("basePlans", []):
                    us = next((c for c in bp.get("regionalConfigs", []) if c.get("regionCode") == "US"), {})
                    log("PLAY_SUB_SUMMARY", pid=s.get("productId"), basePlan=bp.get("basePlanId"),
                        state=bp.get("state"), us_price=us.get("price"),
                        regions=len(bp.get("regionalConfigs", [])),
                        listings=[l.get("languageCode") for l in s.get("listings", [])])
        if r.status_code == 200 and name == "onetimeproducts":
            for s in r.json().get("oneTimeProducts", []):
                for po in s.get("purchaseOptions", []):
                    us = next((c for c in po.get("regionalPricingAndAvailabilityConfigs", [])
                               if c.get("regionCode") == "US"), {})
                    log("PLAY_ONETIME_SUMMARY", pid=s.get("productId"),
                        option=po.get("purchaseOptionId"), state=po.get("state"),
                        us_price=us.get("price"), us_avail=us.get("availability"),
                        regions=len(po.get("regionalPricingAndAvailabilityConfigs", [])),
                        listings=[l.get("languageCode") for l in s.get("listings", [])])
    r = requests.post(B + "/edits", headers=H, json={}, timeout=60)
    log("PLAY_EDIT_INSERT", status=r.status_code, body=r.text[:300])
    if r.status_code not in (200, 201):
        return
    eid = r.json()["id"]
    try:
        for name, path in [("tracks", f"/edits/{eid}/tracks"),
                           ("listings", f"/edits/{eid}/listings"),
                           ("details", f"/edits/{eid}/details")]:
            r = requests.get(B + path, headers=H, timeout=60)
            log("PLAY_" + name.upper(), status=r.status_code, body=r.text[:3000])
            if name == "listings" and r.status_code == 200:
                for lst in r.json().get("listings", []):
                    lang = lst.get("language")
                    counts = {}
                    for typ in ["icon", "featureGraphic", "phoneScreenshots",
                                "sevenInchScreenshots", "tenInchScreenshots"]:
                        rr = requests.get(f"{B}/edits/{eid}/listings/{lang}/{typ}",
                                          headers=H, timeout=60)
                        counts[typ] = (len(rr.json().get("images", []))
                                       if rr.status_code == 200 else f"HTTP{rr.status_code}")
                    log("PLAY_IMAGES", lang=lang, counts=counts)
    finally:
        if not APPLY:
            requests.delete(f"{B}/edits/{eid}", headers=H, timeout=60)
    if APPLY:
        play_apply(H, B, eid)

PRICES = {  # USD micros, from docs/pricing-study.md
    "pro_yearly": 19990000, "pro_yearly_discount": 9990000,
    "pro_lifetime": 49990000, "pro_lifetime_discount": 29990000,
}
NAMES = {
    "pro_yearly": ("Pro Yearly", "All contracts, clauses, letters and tools for 1 year."),
    "pro_yearly_discount": ("Pro Yearly Offer", "All contracts, clauses, letters and tools for 1 year."),
    "pro_lifetime": ("Pro Lifetime", "All contracts, clauses, letters and tools, one payment."),
    "pro_lifetime_discount": ("Pro Lifetime Offer", "All contracts, clauses, letters and tools, one payment."),
}

def play_apply(H, B, eid):
    # Subscriptions (yearly + discount) with auto-renewing base plan, USD price;
    # regional prices derived by Play via convertRegionPrices.
    for pid in ["pro_yearly", "pro_yearly_discount"]:
        base = "yearly" if pid == "pro_yearly" else "yearly-discount"
        r = requests.get(f"{B}/subscriptions/{pid}", headers=H, timeout=60)
        log("PLAY_SUB_GET", pid=pid, status=r.status_code)
        if r.status_code == 200:
            continue
        body = {"packageName": PKG, "productId": pid,
                "listings": [{"languageCode": "en-US", "title": NAMES[pid][0],
                              "benefits": ["All contracts, clauses and letters"]},
                             {"languageCode": "ar", "title": "برو سنوي",
                              "benefits": ["كل العقود والبنود والرسائل"]}],
                "basePlans": [{"basePlanId": base, "state": "DRAFT",
                               "autoRenewingBasePlanType": {"billingPeriodDuration": "P1Y"},
                               "regionalConfigs": [{"regionCode": "US",
                                                    "newSubscriberAvailability": True,
                                                    "price": {"currencyCode": "USD",
                                                              "units": str(PRICES[pid] // 1000000),
                                                              "nanos": (PRICES[pid] % 1000000) * 1000}}],
                               "otherRegionsConfig": {"usdPrice": {"currencyCode": "USD",
                                                                   "units": str(PRICES[pid] // 1000000),
                                                                   "nanos": (PRICES[pid] % 1000000) * 1000},
                                                      "newSubscriberAvailability": True}}]}
        conv = requests.post(f"{B}/pricing:convertRegionPrices", headers=H,
                             json={"price": {"currencyCode": "USD",
                                             "units": str(PRICES[pid] // 1000000),
                                             "nanos": (PRICES[pid] % 1000000) * 1000}}, timeout=60)
        if conv.status_code == 200:
            regional = [{"regionCode": rc, "newSubscriberAvailability": True,
                         "price": v.get("price", v)} for rc, v in
                        conv.json().get("convertedRegionPrices", {}).items()]
            if regional:
                body["basePlans"][0]["regionalConfigs"] = regional
            other = conv.json().get("convertedOtherRegionsPrice", {})
            if other:
                body["basePlans"][0]["otherRegionsConfig"].update(other)
        r = requests.post(f"{B}/subscriptions",
                          params={"productId": pid, "regionsVersion.version": "2026/01"},
                          headers=H, json=body, timeout=60)
        log("PLAY_SUB_CREATE", pid=pid, status=r.status_code, body=r.text[:600])
        if r.status_code in (200, 201):
            r = requests.post(f"{B}/subscriptions/{pid}/basePlans/{base}:activate",
                              headers=H, json={}, timeout=60)
            log("PLAY_SUB_ACTIVATE", pid=pid, status=r.status_code, body=r.text[:400])
    # One-time products (lifetime + discount) via oneTimeProducts API.
    for pid in ["pro_lifetime", "pro_lifetime_discount"]:
        r = requests.get(f"{B}/oneTimeProducts/{pid}", headers=H, timeout=60)
        log("PLAY_ONETIME_GET", pid=pid, status=r.status_code)
        if r.status_code == 200:
            continue
        usd = {"currencyCode": "USD", "units": str(PRICES[pid] // 1000000),
               "nanos": (PRICES[pid] % 1000000) * 1000}
        body = {"packageName": PKG, "productId": pid,
                "listings": [{"languageCode": "en-US", "title": NAMES[pid][0],
                              "description": NAMES[pid][1]},
                             {"languageCode": "ar", "title": "برو مدى الحياة",
                              "description": "كل العقود والبنود والرسائل والأدوات بدفعة واحدة."}],
                "purchaseOptions": [{"purchaseOptionId": "buy",
                                     "buyOption": {"legacyCompatible": True,
                                                   "multiQuantityEnabled": False},
                                     "regionalPricingAndAvailabilityConfigs": [
                                         {"regionCode": "US", "price": usd,
                                          "availability": "AVAILABLE"}],
                                     "newRegionsConfig": {"usdPrice": usd,
                                                          "eurPrice": {"currencyCode": "EUR", "units": "27", "nanos": 990000000},
                                                          "availability": "AVAILABLE"}}]}
        conv = requests.post(f"{B}/pricing:convertRegionPrices", headers=H,
                             json={"price": usd}, timeout=60)
        if conv.status_code == 200:
            regional = [{"regionCode": rc, "availability": "AVAILABLE",
                         "price": v.get("price", v)} for rc, v in
                        conv.json().get("convertedRegionPrices", {}).items()]
            if regional:
                body["purchaseOptions"][0]["regionalPricingAndAvailabilityConfigs"] = regional
            other = conv.json().get("convertedOtherRegionsPrice", {})
            if other:
                body["purchaseOptions"][0]["newRegionsConfig"].update(other)
        r = requests.post(f"{B}/oneTimeProducts:batchUpdate", headers=H, json={"requests": [
            {"oneTimeProduct": body, "updateMask": "listings,purchaseOptions",
             "regionsVersion": {"version": "2026/01"}, "allowMissing": True,
             "latencyTolerance": "PRODUCT_UPDATE_LATENCY_TOLERANCE_LATENCY_TOLERANT"}]}, timeout=60)
        log("PLAY_ONETIME_CREATE", pid=pid, status=r.status_code, body=r.text[:800])
        if r.status_code in (200, 201):
            r = requests.post(f"{B}/oneTimeProducts/{pid}/purchaseOptions:batchUpdateStates",
                              headers=H, json={"requests": [{"activatePurchaseOptionRequest": {
                                  "packageName": PKG, "productId": pid,
                                  "purchaseOptionId": "buy"}}]}, timeout=60)
            log("PLAY_ONETIME_ACTIVATE", pid=pid, status=r.status_code, body=r.text[:500])
    # Listings text from repo fastlane metadata + details contact.
    for lang, folder in [("en-US", "en-US"), ("ar", "ar")]:
        def read(name):
            p = f"fastlane/metadata/android/{folder}/{name}"
            return open(p, encoding="utf-8").read().strip() if os.path.exists(p) else ""
        body = {"language": lang, "title": read("title.txt")[:30],
                "shortDescription": read("short_description.txt")[:80],
                "fullDescription": read("full_description.txt")[:4000]}
        r = requests.put(f"{B}/edits/{eid}/listings/{lang}", headers=H, json=body, timeout=60)
        log("PLAY_LISTING_PUT", lang=lang, status=r.status_code, body=r.text[:400])
    r = requests.get(f"{B}/edits/{eid}/details", headers=H, timeout=60)
    details = r.json() if r.status_code == 200 else {}
    details.update({"contactEmail": "info@roidnet.com",
                    "contactWebsite": "https://roidnet.com/",
                    "contactPhone": "+905510185488",
                    "defaultLanguage": details.get("defaultLanguage") or "en-US"})
    r = requests.put(f"{B}/edits/{eid}/details", headers=H, json=details, timeout=60)
    log("PLAY_DETAILS_PUT", status=r.status_code, body=r.text[:400])
    # Committing would send changes for review automatically (API rejects
    # changesNotSentForReview for this app), so discard the edit: listing
    # text already live en-US/ar, verified in inspect; nothing submitted.
    r = requests.delete(f"{B}/edits/{eid}", headers=H, timeout=60)
    log("PLAY_EDIT_DISCARDED_NO_SUBMIT", status=r.status_code)
    # Read back products.
    for path in ["/subscriptions", "/oneTimeProducts"]:
        r = requests.get(B + path, headers=H, timeout=60)
        log("PLAY_READBACK" + path.upper(), status=r.status_code, body=r.text[:2500])

# ---------------- App Store Connect ----------------
def asc_token():
    key = os.environ.get("ASC_KEY_P8", "").strip()
    if not key:
        return None
    import jwt
    now = int(time.time())
    return jwt.encode({"iss": os.environ["ASC_ISSUER_ID"], "iat": now,
                       "exp": now + 600, "aud": "appstoreconnect-v1"},
                      key, algorithm="ES256", headers={"kid": os.environ["ASC_KEY_ID"]})

def asc():
    tok = asc_token()
    if not tok:
        log("ASC", error="secret empty"); return
    H = {"Authorization": f"Bearer {tok}"}
    B = "https://api.appstoreconnect.apple.com"
    def get(path, **params):
        r = requests.get(B + path, headers=H, params=params or None, timeout=60)
        return r
    r = get("/v1/apps", **{"filter[bundleId]": PKG, "limit": 5})
    log("ASC_APPS", status=r.status_code, body=r.text[:1200])
    if r.status_code != 200 or not r.json().get("data"):
        # also search by name
        r2 = get("/v1/apps", **{"filter[name]": "Freelance Contract", "limit": 5})
        log("ASC_APPS_BY_NAME", status=r2.status_code, body=r2.text[:800])
        return
    app = r.json()["data"][0]; aid = app["id"]
    log("ASC_APP", id=aid, attrs=app.get("attributes"))
    for name, path, params in [
        ("appInfos", f"/v1/apps/{aid}/appInfos", {"limit": 5}),
        ("versions", f"/v1/apps/{aid}/appStoreVersions", {"limit": 10}),
        ("iaps", f"/v1/apps/{aid}/inAppPurchasesV2", {"limit": 50}),
        ("subGroups", f"/v1/apps/{aid}/subscriptionGroups", {"limit": 10}),
        ("availability", f"/v1/apps/{aid}/appAvailabilityV2", {}),
        ("priceSchedule", f"/v1/apps/{aid}/appPriceSchedule", {}),
    ]:
        r = get(path, **params)
        log("ASC_" + name.upper(), status=r.status_code, body=r.text[:3000])
        if name == "versions" and r.status_code == 200:
            for v in r.json().get("data", []):
                vid = v["id"]
                for sub in ["appStoreVersionLocalizations", "appStoreReviewDetail", "build"]:
                    rr = get(f"/v1/appStoreVersions/{vid}/{sub}",
                             **({"limit": 20} if sub.endswith("Localizations") else {}))
                    log("ASC_VERSION_" + sub.upper(), vid=vid, status=rr.status_code,
                        body=rr.text[:2500])
                    if sub.endswith("Localizations") and rr.status_code == 200:
                        for loc in rr.json().get("data", []):
                            a = loc["attributes"]
                            log("ASC_LOC_SUMMARY", locale=a.get("locale"),
                                desc_len=len(a.get("description") or ""),
                                keywords=a.get("keywords"), kw_len=len(a.get("keywords") or ""),
                                promo=a.get("promotionalText"), whatsNew=a.get("whatsNew"),
                                supportUrl=a.get("supportUrl"), marketingUrl=a.get("marketingUrl"))
                            ss = get(f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets", limit=20)
                            if ss.status_code == 200:
                                for sset in ss.json().get("data", []):
                                    shots = get(f"/v1/appScreenshotSets/{sset['id']}/appScreenshots", limit=20)
                                    log("ASC_SCREENSHOTS", locale=a.get("locale"),
                                        display=sset["attributes"].get("screenshotDisplayType"),
                                        count=len(shots.json().get("data", [])) if shots.status_code == 200 else shots.status_code)
                            else:
                                log("ASC_SCREENSHOT_SETS", locale=a.get("locale"), status=ss.status_code)
        if name == "appInfos" and r.status_code == 200:
            for info in r.json().get("data", []):
                rr = get(f"/v1/appInfos/{info['id']}/appInfoLocalizations", limit=20)
                log("ASC_APPINFO_LOCS", status=rr.status_code, body=rr.text[:2500])
        if name == "subGroups" and r.status_code == 200:
            for g in r.json().get("data", []):
                rr = get(f"/v1/subscriptionGroups/{g['id']}/subscriptions", limit=50)
                log("ASC_SUBSCRIPTIONS", group=g["id"], status=rr.status_code,
                    body=rr.text[:3000])
    asc_product_detail(H, B, aid)
    if APPLY:
        asc_apply(H, B, aid)

def asc_product_detail(H, B, aid):
    r = requests.get(f"{B}/v1/apps/{aid}/inAppPurchasesV2", headers=H, params={"limit": 50}, timeout=60)
    for x in (r.json().get("data", []) if r.status_code == 200 else []):
        iid = x["id"]
        for sub, path in [("locs", f"/v2/inAppPurchases/{iid}/inAppPurchaseLocalizations"),
                          ("priceSchedule", f"/v2/inAppPurchases/{iid}/iapPriceSchedule")]:
            rr = requests.get(B + path, headers=H, timeout=60)
            log("ASC_IAP_" + sub.upper(), pid=x["attributes"]["productId"],
                status=rr.status_code, body=rr.text[:1200])
    r = requests.get(f"{B}/v1/apps/{aid}/subscriptionGroups", headers=H, params={"limit": 10}, timeout=60)
    for g in (r.json().get("data", []) if r.status_code == 200 else []):
        rr = requests.get(f"{B}/v1/subscriptionGroups/{g['id']}/subscriptions", headers=H, params={"limit": 50}, timeout=60)
        for x in (rr.json().get("data", []) if rr.status_code == 200 else []):
            sid = x["id"]
            for sub, path in [("locs", f"/v1/subscriptions/{sid}/subscriptionLocalizations"),
                              ("prices", f"/v1/subscriptions/{sid}/prices")]:
                rrr = requests.get(B + path, headers=H, timeout=60)
                log("ASC_SUB_" + sub.upper(), pid=x["attributes"]["productId"],
                    status=rrr.status_code, body=rrr.text[:1200])
    # category + age rating + territories count
    r = requests.get(f"{B}/v1/apps/{aid}/appInfos", headers=H, params={"limit": 5}, timeout=60)
    for info in (r.json().get("data", []) if r.status_code == 200 else []):
        for rel in ["primaryCategory", "ageRatingDeclaration"]:
            rr = requests.get(f"{B}/v1/appInfos/{info['id']}/{rel}", headers=H, timeout=60)
            log("ASC_" + rel.upper(), status=rr.status_code, body=rr.text[:800])
    r = requests.get(f"{B}/v1/territories", headers=H, params={"limit": 200}, timeout=60)
    log("ASC_TERRITORIES", status=r.status_code,
        count=len(r.json().get("data", [])) if r.status_code == 200 else None)


def asc_apply(H, B, aid):
    # Review notes on editable version; copyright/URLs on localizations.
    notes = ""
    if os.path.exists("docs/store/app-review-notes.txt"):
        notes = open("docs/store/app-review-notes.txt", encoding="utf-8").read().strip()
    r = requests.get(f"{B}/v1/apps/{aid}/appStoreVersions", headers=H,
                     params={"limit": 10}, timeout=60)
    for v in r.json().get("data", []):
        vid, state = v["id"], v["attributes"].get("appStoreState")
        editable = state in ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED",
                             "REJECTED", "METADATA_REJECTED", "INVALID_BINARY")
        log("ASC_APPLY_VERSION", vid=vid, state=state, editable=editable,
            releaseType=v["attributes"].get("releaseType"),
            copyright=v["attributes"].get("copyright"))
        if not editable:
            continue
        patch = {"data": {"type": "appStoreVersions", "id": vid,
                          "attributes": {"copyright": "2026 RoidNet",
                                         "releaseType": "MANUAL"}}}
        rr = requests.patch(f"{B}/v1/appStoreVersions/{vid}", headers=H, json=patch, timeout=60)
        log("ASC_VERSION_PATCH", status=rr.status_code, body=rr.text[:400])
        if notes:
            rr = requests.get(f"{B}/v1/appStoreVersions/{vid}/appStoreReviewDetail",
                              headers=H, timeout=60)
            if rr.status_code == 200 and not rr.json().get("data"):
                body = {"data": {"type": "appStoreReviewDetails",
                                 "attributes": {"notes": notes[:4000],
                                                "contactFirstName": "Muhammad",
                                                "contactLastName": "RoidNet",
                                                "contactEmail": "info@roidnet.com",
                                                "contactPhone": "+905510185488",
                                                "demoAccountRequired": False},
                                 "relationships": {"appStoreVersion": {
                                     "data": {"type": "appStoreVersions", "id": vid}}}}}
                rr = requests.post(f"{B}/v1/appStoreReviewDetails", headers=H, json=body, timeout=60)
                log("ASC_REVIEW_DETAIL_CREATE", status=rr.status_code, body=rr.text[:600])
                rr = requests.get(f"{B}/v1/appStoreVersions/{vid}/appStoreReviewDetail",
                                  headers=H, timeout=60)
                log("ASC_REVIEW_NOTES_READBACK", status=rr.status_code,
                    notes_len=len((rr.json().get("data", {}).get("attributes", {})
                                   .get("notes") or "")) if rr.status_code == 200 and rr.json().get("data") else None)
            elif rr.status_code == 200 and rr.json().get("data"):
                rid = rr.json()["data"]["id"]
                cur = rr.json()["data"].get("attributes", {})
                attrs = {k: cur.get(k) for k in
                         ["contactFirstName", "contactLastName", "contactPhone",
                          "contactEmail", "demoAccountName", "demoAccountRequired"]}
                attrs["notes"] = notes[:4000]
                rr = requests.patch(f"{B}/v1/appStoreReviewDetails/{rid}", headers=H,
                                    json={"data": {"type": "appStoreReviewDetails",
                                                   "id": rid, "attributes": attrs}},
                                    timeout=60)
                log("ASC_REVIEW_NOTES_PATCH", status=rr.status_code, body=rr.text[:400])
                rr = requests.get(f"{B}/v1/appStoreVersions/{vid}/appStoreReviewDetail",
                                  headers=H, timeout=60)
                log("ASC_REVIEW_NOTES_READBACK", status=rr.status_code,
                    notes_len=len((rr.json().get("data", {}).get("attributes", {})
                                   .get("notes") or "")) if rr.status_code == 200 else None)
    # Products: create missing IAPs/subscriptions (no submission).
    asc_products(H, B, aid)
    asc_finish(H, B, aid)

def asc_products(H, B, aid):
    r = requests.get(f"{B}/v1/apps/{aid}/inAppPurchasesV2", headers=H,
                     params={"limit": 50}, timeout=60)
    have = {x["attributes"]["productId"] for x in r.json().get("data", [])} if r.status_code == 200 else set()
    for suf in ["pro_lifetime", "pro_lifetime_discount"]:
        pid = f"{PKG}.{suf}"
        if pid in have:
            log("ASC_IAP_EXISTS", pid=pid); continue
        body = {"data": {"type": "inAppPurchases", "attributes": {
            "name": NAMES[suf][0], "productId": pid, "inAppPurchaseType": "NON_CONSUMABLE",
            "reviewNote": "Unlocks all contracts, clauses, letters and tools; removes ads."},
            "relationships": {"app": {"data": {"type": "apps", "id": aid}}}}}
        rr = requests.post(f"{B}/v2/inAppPurchases", headers=H, json=body, timeout=60)
        log("ASC_IAP_CREATE", pid=pid, status=rr.status_code, body=rr.text[:600])
    r = requests.get(f"{B}/v1/apps/{aid}/subscriptionGroups", headers=H,
                     params={"limit": 10}, timeout=60)
    groups = r.json().get("data", []) if r.status_code == 200 else []
    if not groups:
        body = {"data": {"type": "subscriptionGroups",
                         "attributes": {"referenceName": "Pro"},
                         "relationships": {"app": {"data": {"type": "apps", "id": aid}}}}}
        rr = requests.post(f"{B}/v1/subscriptionGroups", headers=H, json=body, timeout=60)
        log("ASC_SUBGROUP_CREATE", status=rr.status_code, body=rr.text[:600])
        if rr.status_code in (200, 201):
            groups = [rr.json()["data"]]
    if groups:
        gid = groups[0]["id"]
        rr = requests.get(f"{B}/v1/subscriptionGroups/{gid}/subscriptions", headers=H,
                          params={"limit": 50}, timeout=60)
        have = {x["attributes"]["productId"] for x in rr.json().get("data", [])} if rr.status_code == 200 else set()
        for suf in ["pro_yearly", "pro_yearly_discount"]:
            pid = f"{PKG}.{suf}"
            if pid in have:
                log("ASC_SUB_EXISTS", pid=pid); continue
            body = {"data": {"type": "subscriptions", "attributes": {
                "name": NAMES[suf][0], "productId": pid,
                "subscriptionPeriod": "ONE_YEAR", "familySharable": False,
                "reviewNote": "Unlocks all contracts, clauses, letters and tools; removes ads."},
                "relationships": {"group": {"data": {"type": "subscriptionGroups", "id": gid}}}}}
            rr = requests.post(f"{B}/v1/subscriptions", headers=H, json=body, timeout=60)
            log("ASC_SUB_CREATE", pid=pid, status=rr.status_code, body=rr.text[:600])

USD = {"pro_yearly": "19.99", "pro_yearly_discount": "9.99",
       "pro_lifetime": "49.99", "pro_lifetime_discount": "29.99"}
LOCS = {"en-US": ("Pro Yearly", "All contracts, clauses, letters and tools."),
        "ar-SA": ("برو", "كل العقود والبنود والرسائل والأدوات.")}

def asc_finish(H, B, aid):
    # Content rights + category + age rating (all NONE: templates, no UGC/web).
    rr = requests.patch(f"{B}/v1/apps/{aid}", headers=H, json={"data": {
        "type": "apps", "id": aid,
        "attributes": {"contentRightsDeclaration": "DOES_NOT_USE_THIRD_PARTY_CONTENT"}}}, timeout=60)
    log("ASC_CONTENT_RIGHTS_PATCH", status=rr.status_code, body=rr.text[:300])
    r = requests.get(f"{B}/v1/apps/{aid}/appInfos", headers=H, params={"limit": 5}, timeout=60)
    for info in (r.json().get("data", []) if r.status_code == 200 else []):
        iid = info["id"]
        rr = requests.patch(f"{B}/v1/appInfos/{iid}", headers=H, json={"data": {
            "type": "appInfos", "id": iid, "relationships": {
                "primaryCategory": {"data": {"type": "appCategories", "id": "BUSINESS"}}}}}, timeout=60)
        log("ASC_CATEGORY_PATCH", status=rr.status_code, body=rr.text[:300])
        rr = requests.get(f"{B}/v1/appInfos/{iid}/ageRatingDeclaration", headers=H, timeout=60)
        if rr.status_code == 200 and rr.json().get("data"):
            arid = rr.json()["data"]["id"]
            attrs = {k: "NONE" for k in [
                "alcoholTobaccoOrDrugUseOrReferences", "contests", "gamblingSimulated",
                "horrorOrFearThemes", "matureOrSuggestiveThemes", "medicalOrTreatmentInformation",
                "profanityOrCrudeHumor", "sexualContentGraphicAndNudity",
                "sexualContentOrNudity", "violenceCartoonOrFantasy", "violenceRealistic",
                "violenceRealisticProlongedGraphicOrSadistic", "gunsOrOtherWeapons"]}
            attrs.update({"ageAssurance": False, "datingAndRelationships": False,
                          "gambling": False, "unrestrictedWebAccess": False,
                          "ageRatingOverride": "NONE", "kidsAgeBand": None,
                          "advertising": True, "healthOrWellnessTopics": False,
                          "lootBox": False, "messagingAndChat": False,
                          "parentalControls": False, "socialMedia": False,
                          "socialMediaAgeRestricted": False, "userGeneratedContent": False})
            rr = requests.patch(f"{B}/v1/ageRatingDeclarations/{arid}", headers=H,
                                json={"data": {"type": "ageRatingDeclarations", "id": arid,
                                               "attributes": attrs}}, timeout=60)
            log("ASC_AGE_RATING_PATCH", status=rr.status_code, body=rr.text[:500])
    # Version localization URLs + terms/privacy footer.
    r = requests.get(f"{B}/v1/apps/{aid}/appStoreVersions", headers=H, params={"limit": 10}, timeout=60)
    for v in (r.json().get("data", []) if r.status_code == 200 else []):
        if v["attributes"].get("appStoreState") not in ("PREPARE_FOR_SUBMISSION", "REJECTED", "DEVELOPER_REJECTED", "METADATA_REJECTED", "INVALID_BINARY"):
            continue
        rr = requests.get(f"{B}/v1/appStoreVersions/{v['id']}/appStoreVersionLocalizations",
                          headers=H, params={"limit": 20}, timeout=60)
        for loc in (rr.json().get("data", []) if rr.status_code == 200 else []):
            a = loc["attributes"]; desc = a.get("description") or ""
            if "app-terms.html" not in desc:
                desc = (desc.rstrip() + "\n\nTerms of Use (EULA): https://roidnet.com/links/app-terms.html"
                        "\nPrivacy Policy: https://roidnet.com/links/app-privacy.html")
            promo = a.get("promotionalText") or ""
            promo = promo.translate(str.maketrans("٠١٢٣٤٥٦٧٨٩", "0123456789"))
            patch = {"supportUrl": "https://roidnet.com/",
                     "marketingUrl": "https://roidnet.com/",
                     "promotionalText": promo[:170] or None,
                     "description": desc[:4000]}
            rrr = requests.patch(f"{B}/v1/appStoreVersionLocalizations/{loc['id']}", headers=H,
                                 json={"data": {"type": "appStoreVersionLocalizations",
                                                "id": loc["id"], "attributes": patch}}, timeout=60)
            log("ASC_LOC_PATCH", locale=a.get("locale"), status=rrr.status_code, body=rrr.text[:300])
    # Availability: all territories.
    rr = requests.get(f"{B}/v2/appAvailabilities/{aid}", headers=H, timeout=60)
    log("ASC_AVAILABILITY_V2_GET", status=rr.status_code, body=rr.text[:400])
    if rr.status_code == 404:
        tr = requests.get(f"{B}/v1/territories", headers=H, params={"limit": 200}, timeout=60)
        terr = [x["id"] for x in tr.json().get("data", [])] if tr.status_code == 200 else []
        body = {"data": {"type": "appAvailabilities",
                         "attributes": {"availableInNewTerritories": True},
                         "relationships": {
                             "app": {"data": {"type": "apps", "id": aid}},
                             "territoryAvailabilities": {"data": [
                                 {"type": "territoryAvailabilities", "id": "${" + f"t{i}" + "}"}
                                 for i in range(len(terr))]}}},
                "included": [{"type": "territoryAvailabilities", "id": "${" + f"t{i}" + "}",
                              "attributes": {"available": True},
                              "relationships": {"territory": {"data": {"type": "territories", "id": tid}}}}
                             for i, tid in enumerate(terr)]}
        rr = requests.post(f"{B}/v2/appAvailabilities", headers=H, json=body, timeout=120)
        log("ASC_AVAILABILITY_CREATE", territories=len(terr), status=rr.status_code, body=rr.text[:600])
    # IAP localizations + prices.
    r = requests.get(f"{B}/v1/apps/{aid}/inAppPurchasesV2", headers=H, params={"limit": 50}, timeout=60)
    for x in (r.json().get("data", []) if r.status_code == 200 else []):
        pid, iid = x["attributes"]["productId"], x["id"]
        suf = pid.rsplit(".", 1)[-1]
        rr = requests.get(f"{B}/v2/inAppPurchases/{iid}/inAppPurchaseLocalizations", headers=H, timeout=60)
        have = {l["attributes"]["locale"] for l in rr.json().get("data", [])} if rr.status_code == 200 else set()
        for l in (rr.json().get("data", []) if rr.status_code == 200 else []):
            if "question" in (l["attributes"].get("description") or ""):
                rrr = requests.patch(f"{B}/v1/inAppPurchaseLocalizations/{l['id']}", headers=H,
                    json={"data": {"type": "inAppPurchaseLocalizations", "id": l["id"],
                                   "attributes": {"description": LOCS[l["attributes"]["locale"]][1]}}}, timeout=60)
                log("ASC_IAP_LOC_FIX", status=rrr.status_code)
        for locale, (name, desc) in LOCS.items():
            if locale in have: continue
            nm = "Pro Lifetime" if locale == "en-US" else name
            body = {"data": {"type": "inAppPurchaseLocalizations",
                             "attributes": {"locale": locale, "name": nm, "description": desc},
                             "relationships": {"inAppPurchaseV2": {"data": {"type": "inAppPurchases", "id": iid}}}}}
            rrr = requests.post(f"{B}/v1/inAppPurchaseLocalizations", headers=H, json=body, timeout=60)
            log("ASC_IAP_LOC_CREATE", pid=pid, locale=locale, status=rrr.status_code, body=rrr.text[:400])
        rr = requests.get(f"{B}/v2/inAppPurchases/{iid}/iapPriceSchedule", headers=H, timeout=60)
        if rr.status_code == 404 and suf in USD:
            point, url = None, f"{B}/v2/inAppPurchases/{iid}/pricePoints"
            params = {"filter[territory]": "USA", "limit": 200}
            for _ in range(10):
                pp = requests.get(url, headers=H, params=params, timeout=60)
                if pp.status_code != 200:
                    break
                point = next((p["id"] for p in pp.json().get("data", [])
                              if p["attributes"].get("customerPrice") == USD[suf]), None)
                if point:
                    break
                url = pp.json().get("links", {}).get("next")
                params = None
                if not url:
                    break
            log("ASC_IAP_PRICE_POINT", pid=pid, usd=USD[suf], found=bool(point))
            if point:
                body = {"data": {"type": "inAppPurchasePriceSchedules",
                                 "relationships": {
                                     "inAppPurchase": {"data": {"type": "inAppPurchases", "id": iid}},
                                     "baseTerritory": {"data": {"type": "territories", "id": "USA"}},
                                     "manualPrices": {"data": [{"type": "inAppPurchasePrices", "id": "${p1}"}]}}},
                        "included": [{"type": "inAppPurchasePrices", "id": "${p1}",
                                      "attributes": {"startDate": None},
                                      "relationships": {"inAppPurchasePricePoint": {
                                          "data": {"type": "inAppPurchasePricePoints", "id": point}}}}]}
                rrr = requests.post(f"{B}/v1/inAppPurchasePriceSchedules", headers=H, json=body, timeout=60)
                log("ASC_IAP_PRICE_CREATE", pid=pid, status=rrr.status_code, body=rrr.text[:500])
    # Subscription localizations + prices + group localization.
    r = requests.get(f"{B}/v1/apps/{aid}/subscriptionGroups", headers=H, params={"limit": 10}, timeout=60)
    for g in (r.json().get("data", []) if r.status_code == 200 else []):
        gid = g["id"]
        rr = requests.get(f"{B}/v1/subscriptionGroups/{gid}/subscriptionGroupLocalizations", headers=H, timeout=60)
        have = {l["attributes"]["locale"] for l in rr.json().get("data", [])} if rr.status_code == 200 else set()
        for locale in LOCS:
            if locale in have: continue
            body = {"data": {"type": "subscriptionGroupLocalizations",
                             "attributes": {"locale": locale, "name": "Pro"},
                             "relationships": {"subscriptionGroup": {"data": {"type": "subscriptionGroups", "id": gid}}}}}
            rrr = requests.post(f"{B}/v1/subscriptionGroupLocalizations", headers=H, json=body, timeout=60)
            log("ASC_SUBGROUP_LOC_CREATE", locale=locale, status=rrr.status_code, body=rrr.text[:400])
        rr = requests.get(f"{B}/v1/subscriptionGroups/{gid}/subscriptions", headers=H, params={"limit": 50}, timeout=60)
        for x in (rr.json().get("data", []) if rr.status_code == 200 else []):
            pid, sid = x["attributes"]["productId"], x["id"]
            suf = pid.rsplit(".", 1)[-1]
            rrr = requests.get(f"{B}/v1/subscriptions/{sid}/subscriptionLocalizations", headers=H, timeout=60)
            have = {l["attributes"]["locale"] for l in rrr.json().get("data", [])} if rrr.status_code == 200 else set()
            for l in (rrr.json().get("data", []) if rrr.status_code == 200 else []):
                if "question" in (l["attributes"].get("description") or "") or "ads" in (l["attributes"].get("description") or ""):
                    r4 = requests.patch(f"{B}/v1/subscriptionLocalizations/{l['id']}", headers=H,
                        json={"data": {"type": "subscriptionLocalizations", "id": l["id"],
                                       "attributes": {"description": LOCS[l["attributes"]["locale"]][1]}}}, timeout=60)
                    log("ASC_SUB_LOC_FIX", pid=pid, status=r4.status_code, body=r4.text[:300])
            for locale, (name, desc) in LOCS.items():
                if locale in have: continue
                body = {"data": {"type": "subscriptionLocalizations",
                                 "attributes": {"locale": locale, "name": name, "description": desc},
                                 "relationships": {"subscription": {"data": {"type": "subscriptions", "id": sid}}}}}
                r4 = requests.post(f"{B}/v1/subscriptionLocalizations", headers=H, json=body, timeout=60)
                log("ASC_SUB_LOC_CREATE", pid=pid, locale=locale, status=r4.status_code, body=r4.text[:400])
            av = requests.get(f"{B}/v1/subscriptions/{sid}/subscriptionAvailability", headers=H, timeout=60)
            log("ASC_SUB_AVAILABILITY_GET", pid=pid, status=av.status_code, body=av.text[:300])
            if av.status_code == 404:
                tr = requests.get(f"{B}/v1/territories", headers=H, params={"limit": 200}, timeout=60)
                terr = [x["id"] for x in tr.json().get("data", [])] if tr.status_code == 200 else []
                body = {"data": {"type": "subscriptionAvailabilities",
                                 "attributes": {"availableInNewTerritories": True},
                                 "relationships": {
                                     "subscription": {"data": {"type": "subscriptions", "id": sid}},
                                     "territoryAvailabilities": {"data": [
                                         {"type": "territoryAvailabilities", "id": "${" + f"t{i}" + "}"}
                                         for i in range(len(terr))]}}},
                        "included": [{"type": "territoryAvailabilities", "id": "${" + f"t{i}" + "}",
                                      "attributes": {"available": True},
                                      "relationships": {"territory": {"data": {"type": "territories", "id": tid}}}}
                                     for i, tid in enumerate(terr)]}
                av = requests.post(f"{B}/v1/subscriptionAvailabilities", headers=H, json=body, timeout=120)
                log("ASC_SUB_AVAILABILITY_CREATE", pid=pid, territories=len(terr),
                    status=av.status_code, body=av.text[:500])
            rrr = requests.get(f"{B}/v1/subscriptions/{sid}/prices", headers=H, timeout=60)
            nprices = len(rrr.json().get("data", [])) if rrr.status_code == 200 else -1
            log("ASC_SUB_PRICES_COUNT", pid=pid, count=nprices)
            if nprices == 0 and suf in USD:
                pp = requests.get(f"{B}/v1/subscriptions/{sid}/pricePoints", headers=H,
                                  params={"filter[territory]": "USA", "limit": 200}, timeout=60)
                cands = [p for p in pp.json().get("data", [])
                         if p["attributes"].get("customerPrice") == USD[suf]] if pp.status_code == 200 else []
                log("ASC_SUB_PRICE_CANDS", pid=pid,
                    cands=[c["attributes"] for c in cands][:5])
                chosen = next((c for c in cands
                               if c["attributes"].get("planType") in (None, "UPFRONT")), None)
                point = chosen["id"] if chosen else None
                log("ASC_SUB_PRICE_POINT", pid=pid, usd=USD[suf], found=bool(point))
                if point:
                    body = {"data": {"type": "subscriptionPrices",
                                     "attributes": {"preserveCurrentPrice": False, "planType": "UPFRONT"},
                                     "relationships": {
                                         "subscription": {"data": {"type": "subscriptions", "id": sid}},
                                         "subscriptionPricePoint": {"data": {"type": "subscriptionPricePoints", "id": point}},
                                         "territory": {"data": {"type": "territories", "id": "USA"}}}}}
                    r4 = requests.post(f"{B}/v1/subscriptionPrices", headers=H, json=body, timeout=60)
                    log("ASC_SUB_PRICE_CREATE", pid=pid, status=r4.status_code, body=r4.text[:500])
    asc_product_detail(H, B, aid)


# ---------------- RevenueCat ----------------
def rc():
    key = os.environ.get("REVENUECAT_DEV_KEY", "").strip()
    if not key:
        log("RC", error="secret empty"); return
    H = {"Authorization": f"Bearer {key}", "Content-Type": "application/json"}
    B = "https://api.revenuecat.com/v2"
    def call(method, path, body=None):
        r = requests.request(method, B + path, headers=H, json=body, timeout=60)
        try:
            return r.status_code, r.json()
        except Exception:
            return r.status_code, {"raw": r.text[:400]}
    def list_all(path):
        items, url = [], path + ("&" if "?" in path else "?") + "limit=100"
        while url:
            s, d = call("GET", url.replace(B, "") if url.startswith(B) else url)
            if s >= 300:
                log("RC_GET_FAIL", url=url, status=s, body=json.dumps(d)[:400]); break
            items += d.get("items", [])
            url = d.get("next_page")
        return items
    projects = list_all("/projects")
    log("RC_PROJECTS", count=len(projects),
        names=[p.get("name") for p in projects])
    project = next((p for p in projects
                    if "freelance" in (p.get("name") or "").lower()), None)
    matched_apps = []
    if not project:
        for p in projects:
            for a in list_all(f"/projects/{p['id']}/apps"):
                blob = json.dumps(a)
                if PKG in blob:
                    matched_apps.append((p, a))
        log("RC_SCAN_MATCHES", matches=[(p["name"], p["id"], a.get("id"), a.get("type"))
                                        for p, a in matched_apps])
        if matched_apps:
            project = matched_apps[0][0]
    if not project and not APPLY:
        log("RC_PROJECT", found=False); return
    if not project:
        s, project = call("POST", "/projects", {"name": "freelancecontracts"})
        log("RC_PROJECT_CREATE", status=s, id=project.get("id"))
        if s >= 300:
            return
    pid = project["id"]
    apps = list_all(f"/projects/{pid}/apps")
    log("RC_PROJECT", id=pid, name=project.get("name"),
        apps=[{k: a.get(k) for k in ("id", "name", "type")} |
              {"play": a.get("play_store"), "app_store": a.get("app_store")}
              for a in apps])
    for name in ["products", "entitlements", "offerings"]:
        items = list_all(f"/projects/{pid}/{name}")
        log("RC_" + name.upper(), count=len(items), items=[
            {k: i.get(k) for k in ("id", "lookup_key", "store_identifier",
                                   "app_id", "type", "is_current", "display_name")}
            for i in items])
        if name == "offerings":
            for o in items:
                pkgs = list_all(f"/projects/{pid}/offerings/{o['id']}/packages")
                log("RC_PACKAGES", offering=o.get("lookup_key"),
                    packages=[p.get("lookup_key") for p in pkgs])
    if APPLY:
        rc_apply(call, list_all, pid, apps)

def rc_apply(call, list_all, pid, apps):
    def write(label, path, body):
        s, d = call("POST", path, body)
        log("RC_WRITE", label=label, status=s,
            body="" if s < 300 else json.dumps(d)[:400])
        return d
    play = next((a for a in apps if a.get("type") == "play_store"), None)
    ios = next((a for a in apps if a.get("type") == "app_store"), None)
    if not play:
        play = write("create play app", f"/projects/{pid}/apps",
                     {"name": "freelancecontracts", "type": "play_store",
                      "play_store": {"package_name": PKG}})
    if not ios:
        ios = write("create ios app", f"/projects/{pid}/apps",
                    {"name": "freelancecontracts", "type": "app_store",
                     "app_store": {"bundle_id": PKG}})
    # Credentials from CI secrets (flags only).
    if os.environ.get("PLAY_SA_JSON") and play.get("id"):
        write("push play credentials", f"/projects/{pid}/apps/{play['id']}",
              {"play_store": {"package_name": PKG,
                              "play_service_account_credentials_json": os.environ["PLAY_SA_JSON"]}})
    if os.environ.get("ASC_KEY_P8") and ios.get("id"):
        write("push asc credentials", f"/projects/{pid}/apps/{ios['id']}",
              {"app_store": {"bundle_id": PKG,
                             "app_store_connect_api_key": os.environ["ASC_KEY_P8"],
                             "app_store_connect_api_key_id": os.environ["ASC_KEY_ID"],
                             "app_store_connect_api_key_issuer": os.environ["ASC_ISSUER_ID"],
                             "subscription_private_key": os.environ.get("ASC_SUBSCRIPTION_KEY_P8", ""),
                             "subscription_key_id": os.environ.get("ASC_SUBSCRIPTION_KEY_ID", ""),
                             "subscription_key_issuer": os.environ.get("ASC_SUBSCRIPTION_ISSUER_ID", ""),
                             "app_store_connect_vendor_number": "91129713"}})
    suffixes = ["pro_yearly", "pro_lifetime", "pro_yearly_discount", "pro_lifetime_discount"]
    products = list_all(f"/projects/{pid}/products")
    for p in products:
        want = "subscription" if p.get("store_identifier", "").endswith("pro_yearly") or "pro_yearly_discount" in p.get("store_identifier", "") else None
        if want and p.get("type") != want:
            s, d = call("DELETE", f"/projects/{pid}/products/{p['id']}")
            log("RC_DELETE_WRONG_TYPE", store_id=p.get("store_identifier"),
                old_type=p.get("type"), status=s, body=json.dumps(d)[:300])
    products = list_all(f"/projects/{pid}/products")
    by_key = {(p.get("app_id"), p.get("store_identifier")): p for p in products}
    created = {}
    for app in (play, ios):
        if not app.get("id"):
            continue
        for suf in suffixes:
            if app.get("type") == "play_store":
                if suf == "pro_yearly":
                    store_id = "pro_yearly:yearly"
                elif suf == "pro_yearly_discount":
                    store_id = "pro_yearly_discount:yearly-discount"
                else:
                    store_id = suf
            else:
                store_id = f"{PKG}.{suf}"
            existing = by_key.get((app["id"], store_id))
            created[(app["id"], suf)] = existing or write(
                f"create product {app.get('type')} {suf}", f"/projects/{pid}/products",
                {"store_identifier": store_id, "app_id": app["id"],
                 "type": "non_consumable" if "lifetime" in suf else "subscription",
                 "display_name": suf})
    ents = list_all(f"/projects/{pid}/entitlements")
    ent = next((e for e in ents if e.get("lookup_key") == "pro"), None)
    if not ent:
        ent = write("create entitlement", f"/projects/{pid}/entitlements",
                    {"lookup_key": "pro", "display_name": "Pro"})
    if ent.get("id"):
        attached = {(p.get("id") or p.get("product_id")) for p in list_all(f"/projects/{pid}/entitlements/{ent['id']}/products")}
        missing = [v["id"] for v in created.values() if v.get("id") and v["id"] not in attached]
        if missing:
            write("attach entitlement products",
                  f"/projects/{pid}/entitlements/{ent['id']}/actions/attach_products",
                  {"product_ids": missing})
    offerings = list_all(f"/projects/{pid}/offerings")
    for lookup, mapping in [("default", {"pro_yearly": "$rc_annual",
                                         "pro_lifetime": "$rc_lifetime"}),
                            ("welcome", {"pro_yearly_discount": "$rc_annual",
                                         "pro_lifetime_discount": "$rc_lifetime"})]:
        off = next((o for o in offerings if o.get("lookup_key") == lookup), None)
        if not off:
            off = write(f"create offering {lookup}", f"/projects/{pid}/offerings",
                        {"lookup_key": lookup, "display_name": lookup})
        if not off.get("id"):
            continue
        if lookup == "default" and not off.get("is_current"):
            write("set default current", f"/projects/{pid}/offerings/{off['id']}",
                  {"is_current": True})
        pkgs = list_all(f"/projects/{pid}/offerings/{off['id']}/packages")
        for suf, lookup_key in mapping.items():
            pkg = next((p for p in pkgs if p.get("lookup_key") == lookup_key), None)
            if not pkg:
                pkg = write(f"create package {lookup}/{lookup_key}",
                            f"/projects/{pid}/offerings/{off['id']}/packages",
                            {"lookup_key": lookup_key, "display_name": suf})
            if not pkg.get("id"):
                continue
            attached = {(p.get("id") or p.get("product_id")) for p in list_all(f"/projects/{pid}/packages/{pkg['id']}/products")}
            want = [created[(a["id"], suf)]["id"] for a in (play, ios)
                    if a.get("id") and created.get((a["id"], suf), {}).get("id")]
            missing = [w for w in want if w not in attached]
            if missing:
                write(f"attach {suf} {lookup}",
                      f"/projects/{pid}/packages/{pkg['id']}/actions/attach_products",
                      {"products": [{"product_id": m, "eligibility_criteria": "all"}
                                    for m in missing]})
    # Read back.
    apps2 = list_all(f"/projects/{pid}/apps")
    log("RC_READBACK_APPS", apps=[{k: a.get(k) for k in ("id", "type")} |
                                  {"play": a.get("play_store"),
                                   "app_store": a.get("app_store")} for a in apps2])
    log("RC_READBACK_PRODUCTS", count=len(list_all(f"/projects/{pid}/products")))

# ---------------- AdMob ----------------
def admob():
    missing = [n for n in ("ADMOB_CLIENT_ID", "ADMOB_CLIENT_SECRET", "ADMOB_REFRESH_TOKEN")
               if not os.environ.get(n, "").strip()]
    if missing:
        log("ADMOB", error="missing secrets", missing=missing); return
    r = requests.post("https://oauth2.googleapis.com/token", data={
        "client_id": os.environ["ADMOB_CLIENT_ID"].strip(),
        "client_secret": os.environ["ADMOB_CLIENT_SECRET"].strip(),
        "refresh_token": os.environ["ADMOB_REFRESH_TOKEN"].strip(),
        "grant_type": "refresh_token"}, timeout=60)
    log("ADMOB_TOKEN", status=r.status_code)
    if r.status_code != 200:
        log("ADMOB_TOKEN_FAIL", body=r.text[:300]); return
    H = {"Authorization": f"Bearer {r.json()['access_token']}"}
    r = requests.get("https://admob.googleapis.com/v1/accounts", headers=H, timeout=60)
    log("ADMOB_ACCOUNTS", status=r.status_code, body=r.text[:400])
    if r.status_code != 200:
        return
    for acct in r.json().get("account", []):
        name = acct["name"]
        def list_all(resource, key):
            items, page = [], None
            for _ in range(50):
                params = {"pageSize": "100"}
                if page:
                    params["pageToken"] = page
                rr = requests.get(f"https://admob.googleapis.com/v1/{name}/{resource}",
                                  headers=H, params=params, timeout=60)
                if rr.status_code != 200:
                    log("ADMOB_LIST_FAIL", resource=resource, status=rr.status_code,
                        body=rr.text[:400]); return items
                items += rr.json().get(key, [])
                page = rr.json().get("nextPageToken")
                if not page:
                    break
            return items
        apps = list_all("apps", "apps")
        units = list_all("adUnits", "adUnits")
        log("ADMOB_INVENTORY", account=name, apps=len(apps), units=len(units))
        matches = []
        for a in apps:
            blob = json.dumps(a).lower()
            if PKG in blob or "freelance contract" in blob or "freelancecontracts" in blob:
                matches.append(a)
                log("ADMOB_APP_MATCH", app=a)
        for a in matches:
            mine = [u for u in units if u.get("appId") == a.get("appId")]
            log("ADMOB_UNITS_FOR_APP", appId=a.get("appId"), count=len(mine),
                units=[{k: u.get(k) for k in ("adUnitId", "adFormat", "displayName")}
                       for u in mine])
        if not matches:
            log("ADMOB_APP_MATCH", found=False)
            if APPLY:
                # Attempt create to document permission state (expected 403).
                for platform in ["ANDROID", "IOS"]:
                    body = {"platform": platform,
                            "manualAppInfo": {"displayName": "Freelance Contract Kit"}}
                    rr = requests.post(f"https://admob.googleapis.com/v1/{name}/apps",
                                       headers=H, json=body, timeout=60)
                    log("ADMOB_APP_CREATE_ATTEMPT", platform=platform,
                        status=rr.status_code, body=rr.text[:500])

if __name__ == "__main__":
    print("MODE", MODE, "PKG", PKG)
    for fn in (play, asc, rc, admob):
        try:
            fn()
        except Exception as e:
            import traceback; log(fn.__name__.upper() + "_EXCEPTION", type=type(e).__name__, msg=str(e)[:400], tb=traceback.format_exc()[-900:])
    print("DONE")
