# freelancecontracts

**Freelance Contract Kit** - `com.roidnet.freelancecontracts`

Contracts, clauses and client letters for freelancers, in English and Arabic.
Nothing is published: this repo holds the build, the art and the listing copy.

## What is in it

- 27 contract templates (fixed fee, hourly, retainer, design, web, software,
  website care, writing, translation, photo/video, voice-over, social media,
  marketing, virtual assistant, coaching, mutual NDA, subcontractor, licence,
  master services, statement of work, paid trial, quote, termination, change
  order), written out in full in both languages with `{{placeholders}}` the
  builder fills.
- 63 clauses in 8 groups: what each one means, when to insist on it, and the
  wording to paste.
- 32 client letters: the first nudge on a late invoice, the final notice, the
  scope-creep pushback, the rate rise, the kickoff plan, the deadline you have
  to move, the client who went quiet, the licence that no longer fits, and the
  clean handover.
- 4 calculators: late fee, deposit split, cancellation payout, day rate.
- A 10-step late-payment ladder: what to do on day 3, 14, 21, 45 and 60, with
  the words for each step.
- A 32-point checklist before signing.
- Free slice: 35% of every group, rounded up, capped at 100 per group:
  10 contracts, 27 clauses, 12 letters. Tools, the checklist and the
  ladder are free for everyone. A rewarded ad opens one more locked item;
  Pro opens the rest and removes all ads.

## Structure

    lib/content/       templates, clauses, letters, checklist
    lib/features/      screens
    lib/core/          config, strings (EN/AR), theme, store, ads, billing
    store/art.py       store art composer (approved batch-1 pattern)
    store/frames/      this app's own screens, captured at 1320x2868
    fastlane/          Play metadata and screenshots
    test/              content, strings, engine and flow tests

## Build and check

    flutter pub get
    flutter analyze
    flutter test

Store art is regenerated from the app's own screens:

    STORE_FRAMES=1 FRAME_LANG=en flutter test test/store_frames_test.dart
    STORE_FRAMES=1 FRAME_LANG=ar flutter test test/store_frames_test.dart
    python3 store/art.py

## Not wired yet

- AdMob app and units: the built-in ids in `lib/core/ads/ad_config.dart`
  are empty until the AdMob record exists, so ads stay off (no test ids,
  no silent fallback). CI injects the real ids from secrets
  (`ADMOB_APP_ID_ANDROID/IOS`, `ADMOB_BANNER_*`, `ADMOB_INTERSTITIAL_*`,
  `ADMOB_APPOPEN_*`, `ADMOB_NATIVE_*`, `ADMOB_REWARDED_*`) with no code
  change. All five formats are wired: banner above the slim bottom bar,
  interstitial on natural breaks, app-open on return from background,
  native in lists (MediaView factories), rewarded opens one locked item.
- RevenueCat: `pro_yearly` + `pro_lifetime` are live in the default
  offering (read 2026-12-18). The discount products
  (`pro_yearly_discount`, `pro_lifetime_discount`, offering `discount`)
  still have to be created in Play, App Store Connect and RevenueCat;
  until then the discount page says so instead of inventing a price.
- iOS: manual signing pinned to the existing distribution certificate,
  `ios-build.yml` builds an .ipa artifact, `ios_publish.yml` uploads to
  TestFlight only when dispatched by hand. Neither submits for review.
