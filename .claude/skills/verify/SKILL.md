---
name: verify
description: Build the app (which embeds the widget) and run unit tests if a test target exists; report pass/fail with evidence. Run before committing code changes.
background: false
---

Run from `YearJourney/` (the folder containing `YearJourney.xcodeproj`).

1. Build:
   ```sh
   xcodebuild -project YearJourney.xcodeproj -scheme YearJourney -destination 'generic/platform=iOS Simulator' -quiet build
   ```
   Report the exit code and every `error:` line. Also report `warning:` lines in files changed in this task.

2. Tests: run `xcodebuild -list -project YearJourney.xcodeproj`. If a test target exists, pick an available iPhone simulator from `xcrun simctl list devices available` and run:
   ```sh
   xcodebuild -project YearJourney.xcodeproj -scheme YearJourney -destination 'platform=iOS Simulator,name=<iPhone>' -quiet test
   ```
   Report passed/failed counts and the names of failing tests. If there is no test target, say so; don't skip silently.

3. If `Localizable.xcstrings` changed, run from the repo root:
   ```sh
   python3 -I .claude/skills/localize/check_xcstrings.py YearJourney/YearJourney/Localizable.xcstrings
   ```

4. If widget or timeline code changed, state which edge cases from `.claude/rules/widget.md` were verified, and how (test, preview, or reasoning only).

Finish with one line: `VERIFY: PASS` or `VERIFY: FAIL — <reason>`. Never claim a pass without the command output to back it.
