---
name: release
description: Prepare an App Store release — bump version/build, verify, update release history, commit. Run only when the user asks.
disable-model-invocation: true
background: false
argument-hint: <version, e.g. 1.1.2>
---

Target version: $ARGUMENTS

1. Read the current `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` from `YearJourney/YearJourney.xcodeproj/project.pbxproj` (app and widget targets, Debug and Release). Propose the new version and build number (build = previous + 1) and wait for the user's confirmation.
2. Update both values in every build configuration of both targets so app and widget match; the store rejects a mismatch.
3. Run the `verify` skill. Stop if it fails.
4. Run `python3 -I .claude/skills/localize/check_xcstrings.py YearJourney/YearJourney/Localizable.xcstrings`. Stop if any key is partially translated.
5. Draft, for the user to review:
   - a new row and section in `docs/release-history.md` (Korean, same style as existing entries)
   - App Store "What's New" text in English and Korean (other locales on request via the `localize` approach)
6. After the user approves, commit as `🚀 v<version> 앱스토어 심사 제출` (only the version bump and release-history changes in this commit).
7. Remind the user of the manual steps: Archive in Xcode, upload, fill in "What's New" for each locale, submit for review. If the release changes pricing, the trial, or IAP products, also check those in App Store Connect.
