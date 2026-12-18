# Store assets — counts and review (2026-12-18)

Verified visually, every image. Counts after this change, per language (EN+AR):
- Play: 8 phone screenshots 1080x1920 + feature graphic 1024x500 + icon 512.
- Apple iPhone: 10 at 1320x2868 and 10 at 1179x2556.
- Apple iPad 13: 10 at 2064x2752.
- Apple header 3840x1646 and search 3840x2560, both languages
  (store/ios/, store/screenshots/<locale>/, fastlane/screenshots/<locale>/).

Rejected and replaced in this change:
- Old store/screenshots copies (11 templates / 29 clauses / 14 letters /
  18 checks, paywall "Purchases are not available") — synced to the current
  fastlane set (27 / 63 / 32 / 32).
- Frame 10 / Play 08 repeated the clause-flow screen and claimed "no ads" —
  now the real Pro screen, subline without that claim. Prices shown are the
  seeded paywall-test values; re-verify against the live store before upload.
- Header printed literal {contracts}/{clauses}/{letters} placeholders and
  search art clipped the phone/title — regenerated with real counts.
- Feature graphic was text on an empty gradient — regenerated with the
  app's own hero screen in a phone frame.

Not uploaded to any store by this change; coordinator decides after review.
