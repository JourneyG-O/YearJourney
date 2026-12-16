---
paths:
  - "**/*.xcstrings"
---

# Localization rules

- Source language: English. Translated strings must cover all 13 locales: de, en, es, es-MX, fr, id, ja, ko, pt-BR, pt-PT, th, zh-Hans, zh-Hant. Never leave a key partially translated.
- Short UI chrome (tab names, settings labels, buttons like "Today") is English-only on purpose. Sentences users must read and understand (onboarding, paywall, alerts, trial messages) are translated.
- Check with `python3 -I .claude/skills/localize/check_xcstrings.py YearJourney/YearJourney/Localizable.xcstrings`.
- Tone: warm, gentle, companion-like; never pressuring about time passing or about paying. Match the existing strings' tone in each language.
- Keep companion names (Journey, Cheese, Mocha, Roo, Jelly) and "Journey Pass" untranslated.
- Use string keys (e.g. `paywall.benefit.once`) for new text, and check that no locale is left empty or marked "needs review" before finishing.
