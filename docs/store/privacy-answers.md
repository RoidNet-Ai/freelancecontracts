# Privacy answers — freelancecontracts (matched to code, 2026-12-18)

Code facts: no account/login; no analytics or crash SDK of our own;
google_mobile_ads runs with this app's real AdMob ids built in
(Android ca-app-pub-1953373847953177~1178112922, iOS
ca-app-pub-1953373847953177~3672414322, five units each), consent (UMP)
first, Pro removes all ads; iOS asks ATT after consent
(NSUserTrackingUsageDescription present, PrivacyInfo NSPrivacyTracking=true);
purchases via RevenueCat (purchases_flutter) with an anonymous app user id;
content and saved items stay on the device.

## Apple App Privacy (matches ios/Runner/PrivacyInfo.xcprivacy exactly)
- Data Used to Track You (3): Device ID, Advertising Data, Product
  Interaction — each: Purposes Third-Party Advertising, Linked: No,
  Tracking: Yes.
- Data Linked to You: None.
- Data Not Linked to You (1): Purchase History | Purposes: App
  Functionality | Linked: No | Tracking: No.

## Google Play Data Safety
- AdMob + RevenueCat standard set (device/other IDs, app interactions,
  crash logs/diagnostics, purchase history), encrypted in transit.
- Account creation: none. Data deletion request: No (no account).
- Canonical CSV: roidnet-dashboard apps/data-safety/freelancecontracts.csv
  (linked from the dashboard page under the basics section).

## Play declarations
- Contains ads: Yes. In-app purchases: Yes.
- Target audience: 18+. Content rating: Everyone / PEGI 3 expected.
- Health apps: No. Financial features: No.
- App access: all functionality available without restrictions.
