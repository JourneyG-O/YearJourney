# Review checklist

Report a finding when a change does any of the following.

## Widgets
- Imports WidgetKit in `YearJourney/YearJourney/Shared/WidgetUI/` (breaks the app target).
- Reads or writes widget-shared state outside `AppGroupStore.defaults`.
- Changes companion or goal rendering without handling tinted mode (`_tint` images, masks matching the pose).
- Lets the companion be clipped, hidden, or overlapped by the goal item or the D-Day bubble.
- Changes timeline dates without handling midnight rollover, month end, Dec 31 → Jan 1, leap years, or time zones.

## Purchases & trial
- Gates premium features anywhere other than `StoreManager.isPurchased` (or its trial-aware successor).
- Can take features away from existing buyers or existing free users (installed at build 4 or earlier).
- Leaves a StoreKit failure path unhandled: network error, pending, cancel, unverified transaction, empty restore.
- New entitlement state that the widget needs is not mirrored to `AppGroupStore`.
- Gives paid users a worse or less polished result than free users for any companion.

## Strings & UI
- Adds user-facing text outside `Localizable.xcstrings`, leaves a translated key missing any of the 13 locales, or adds an untranslated sentence to onboarding, paywall, alerts, or trial messages.
- Adds `Text` without the `ComicRelief` custom font.
- Creates a second instance of `StoreManager`, `ThemeManager`, or `DayEventManager` instead of `.shared`.
