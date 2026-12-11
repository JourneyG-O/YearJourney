"""Report Localizable.xcstrings keys that are translated into some locales but not all 13.

Keys with no translation at all are English-only UI text (intentional as of v1.1.1) and are
listed only with --all.

Usage: python3 -I check_xcstrings.py <path-to-Localizable.xcstrings> [--all]
Exit code 1 when any key is partially translated.
"""

import json
import sys

LOCALES = [
    "de", "en", "es", "es-MX", "fr", "id", "ja",
    "ko", "pt-BR", "pt-PT", "th", "zh-Hans", "zh-Hant",
]


def has_translation(localization):
    unit = localization.get("stringUnit")
    if unit:
        return unit.get("state") == "translated" and bool(unit.get("value"))
    # Plural or device variations: accept when present.
    return "variations" in localization


def main(path, show_english_only):
    with open(path, encoding="utf-8") as file:
        catalog = json.load(file)

    partial = []
    english_only = []
    for key, entry in catalog.get("strings", {}).items():
        if entry.get("shouldTranslate") is False or entry.get("extractionState") == "stale":
            continue
        localizations = entry.get("localizations", {})
        # Keys whose English text is the key itself may omit an explicit "en" entry.
        missing = [
            locale for locale in LOCALES
            if locale != "en" and not has_translation(localizations.get(locale, {}))
        ]
        if len(missing) == len(LOCALES) - 1:
            english_only.append(key)
        elif missing:
            partial.append((key, missing))

    for key, missing in partial:
        print(f"PARTIAL {key!r}: missing {', '.join(missing)}")
    if show_english_only:
        for key in english_only:
            print(f"ENGLISH-ONLY {key!r}")
    print(f"{len(partial)} partially translated key(s), {len(english_only)} English-only key(s)")
    return 1 if partial else 0


if __name__ == "__main__":
    arguments = [argument for argument in sys.argv[1:] if argument != "--all"]
    if len(arguments) != 1:
        print(__doc__)
        sys.exit(2)
    sys.exit(main(arguments[0], "--all" in sys.argv[1:]))
