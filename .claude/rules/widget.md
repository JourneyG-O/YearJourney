---
paths:
  - "YearJourney/YearJourney/Shared/WidgetUI/**"
  - "YearJourney/YearJourneyWidget/**"
  - "YearJourney/YearJourney/Data/ProgressCalculator.swift"
---

# Widget rules

- Files in `Shared/WidgetUI/` build into both the app and the widget extension: no `import WidgetKit`, and anything they read must come from parameters or `AppGroupStore.defaults`.
- Every visual change must work in tinted (accented) home-screen mode too. Each companion and goal image has a `_tint` variant; check that the right one is used and that masks match the pose.
- Companion images are 512×512 with the character placed inside; the drawn character is smaller than the frame and differs per pose. Don't compute collisions or spacing from the image frame.
- Timeline changes must be checked against: midnight day rollover, month end (28/29/30/31), Dec 31 → Jan 1, leap years, and the user's time zone. State which of these you verified.
- WidgetKit refresh budget is limited. Prefer precomputed entries at known dates (e.g. next midnight) over frequent reloads.
- Small widget = monthly progress (goal item fills up, no companion today). Medium widget = yearly progress with the companion on the bar.
