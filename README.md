# freelancecontracts

**Freelance Contract Kit** - `com.roidnet.freelancecontracts`

Contracts, clauses and client letters for freelancers, in English and Arabic.
Nothing is published: this repo holds the build, the art and the listing copy.

## What is in it

- 24 contract templates (fixed fee, hourly, retainer, design, web, software,
  website care, writing, translation, photo/video, voice-over, social media,
  marketing, virtual assistant, coaching, mutual NDA, subcontractor, licence,
  master services, statement of work, paid trial, quote, termination, change
  order), written out in full in both languages with `{{placeholders}}` the
  builder fills.
- 57 clauses in 8 groups: what each one means, when to insist on it, and the
  wording to paste.
- 30 client letters: the first nudge on a late invoice, the final notice, the
  scope-creep pushback, the rate rise, the kickoff plan, the deadline you have
  to move, the client who went quiet, the licence that no longer fits, and the
  clean handover.
- 4 calculators: late fee, deposit split, cancellation payout, day rate.
- A 10-step late-payment ladder: what to do on day 3, 14, 21, 45 and 60, with
  the words for each step.
- A 32-point checklist before signing.
- Free slice: 3 contracts, 6 clauses, 4 letters. Pro opens the rest and removes ads.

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

- AdMob app and units: `lib/core/ads/ad_config.dart` is empty on purpose, so
  ads stay off until the record exists (no test ids, no silent fallback).
- RevenueCat: `lib/core/iap_config.dart` has the product ids (`pro.yearly`,
  `pro.lifetime`) and empty SDK keys, so the gate fails closed.
- Release signing: the workflow runs analyze and test only; a signed bundle
  needs his keystore secrets on this repo.
