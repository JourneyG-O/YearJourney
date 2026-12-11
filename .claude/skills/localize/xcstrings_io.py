"""Load and save Localizable.xcstrings in exactly the format Xcode writes.

Usage from a script run with `python3 -I`:
    import sys; sys.path.insert(0, ".claude/skills/localize")
    from xcstrings_io import load, save
    catalog = load(path); ...; save(path, catalog)
"""

import json
import re

_EMPTY_OBJECT = re.compile(r"^( *)(.*)\{\}(,?)$", re.MULTILINE)


def load(path):
    with open(path, encoding="utf-8") as file:
        return json.load(file)


def dumps(catalog):
    text = json.dumps(catalog, ensure_ascii=False, indent=2, separators=(",", " : "))
    # No trailing newline, like Xcode. Xcode writes an empty object as "{", a blank line, then "}" at the parent's indent.
    return _EMPTY_OBJECT.sub(lambda m: f"{m.group(1)}{m.group(2)}{{\n\n{m.group(1)}}}{m.group(3)}", text)


def save(path, catalog):
    with open(path, "w", encoding="utf-8") as file:
        file.write(dumps(catalog))
