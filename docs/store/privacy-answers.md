# Privacy answers — freelancecontracts (matched to code, 2026-12-18)

Code facts: no account/login; no analytics or crash SDK; google_mobile_ads is
in the build but AdConfig holds no AdMob app/unit ids, so isConfigured is
false, the SDK never initialises and no ad is requested; no ATT prompt and no
NSUserTrackingUsageDescription; purchases via RevenueCat (purchases_flutter)
with an anonymous app user id; content and saved items stay on the device.

## Apple App Privacy
- Data Used to Track You: None.
- Data Linked to You: None.
- Data Not Linked to You: Purchase History | Purposes: App Functionality | Linked: No | Tracking: No.
- If AdMob ids are added later, this must be redone before that build ships.

## Google Play Data Safety
- Collects: Purchase history only, collected (not shared), required,
  purpose App functionality, encrypted in transit.
- Account creation: none. Outside-app login: No. Data deletion request: No.
- Canonical CSV: roidnet-dashboard apps/data-safety/freelancecontracts.csv
  (linked from the dashboard page under the basics section).

## Play declarations
- Contains ads: No (until AdMob ids exist). In-app purchases: Yes.
- Target audience: 18+. Content rating: Everyone / PEGI 3 expected.
- Health apps: No. Financial features: No.
- App access: all functionality available without restrictions.
