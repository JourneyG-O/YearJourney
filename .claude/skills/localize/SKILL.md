---
name: localize
description: Add or update user-facing strings in Localizable.xcstrings across all 13 locales with the app's warm tone. Use when new onboarding, paywall, alert, trial, or widget text is added.
---

Catalog: `YearJourney/YearJourney/Localizable.xcstrings`. Follow `.claude/rules/localization.md`.

1. Collect the new or changed strings. Use dotted keys (`trial.ended.title`), with the English text as the `en` value.
2. Write the translations for all 13 locales, matching the tone of existing strings in each language (read a few neighbouring keys, e.g. `onboarding.*`, first). Keep companion names and "Journey Pass" untranslated. Format specifiers (`%@`, `%lld`) must appear in every translation.
3. Edit the catalog with a small Python script run from the repo root with `python3 -I`, not by hand. Use `load`/`save` from `.claude/skills/localize/xcstrings_io.py` (add that folder to `sys.path`); they reproduce Xcode's exact formatting, so the diff contains only your keys. Add entries with `"state" : "translated"`. Check `git diff` afterwards: only the intended keys should change.
4. Run `python3 -I .claude/skills/localize/check_xcstrings.py YearJourney/YearJourney/Localizable.xcstrings` and fix anything reported.
5. Show the user a table of the new keys with English and Korean so they can check the tone.
