---
paths:
  - "YearJourney/YearJourney/Core/StoreManager.swift"
  - "YearJourney/YearJourney/Features/PayWall/**"
  - "YearJourney/YearJourney/Resources/Products.storekit"
---

# StoreKit rules

- Journey Pass is a single lifetime non-consumable: `app.stannum.YearJourney.pro.lifetime`. The paywall promises "pay once, keep forever" and "all future updates included"; never take anything away from existing buyers.
- The 7-day trial for new installs is planned for v1.2.0 and not implemented yet (see `docs/plans/2027-renewal.md`). When building it: users who first installed at build 4 or earlier keep today's free experience, and when install origin can't be verified (offline, error), treat the user as existing.
- Purchase state is mirrored to `AppGroupStore` (`WidgetKeys.isPurchased`) so the widget can read it; any new entitlement state must be mirrored the same way.
- Handle every StoreKit failure path explicitly: network errors, pending (Ask to Buy), user cancel, unverified transactions, restore with nothing to restore. Before and after changes, list how each is handled.
- Sandbox values (e.g. `AppTransaction.originalAppVersion`) differ from production; provide a debug-only override, like the existing debug purchase toggle, to test both paths.
