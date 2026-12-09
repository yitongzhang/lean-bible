"""Read English numerals as the King James Version writes them.

"two thousand an hundred seventy and two"                    -> 2172
"forty and two thousand three hundred and threescore"        -> 42360
"six hundred thousand and three thousand and five hundred and fifty" -> 603550

`runs(text)` returns every numeral phrase in a verse, in order, as
(value, phrase). Ordinals ("first", "second") are not numerals here.
"""
import re

UNITS = {
    "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6,
    "seven": 7, "eight": 8, "nine": 9, "ten": 10, "eleven": 11,
    "twelve": 12, "thirteen": 13, "fourteen": 14, "fifteen": 15,
    "sixteen": 16, "seventeen": 17, "eighteen": 18, "nineteen": 19,
    "twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60,
    "seventy": 70, "eighty": 80, "ninety": 90,
    "threescore": 60, "fourscore": 80,
}
MULT = {"hundred": 100, "thousand": 1000}
ARTICLES = {"a", "an"}


def _is_num(tok):
    return tok in UNITS or tok in MULT


def _starts(toks, i):
    """True if a numeral token (or an article governing a multiplier) is at i."""
    if i >= len(toks):
        return False
    if _is_num(toks[i]):
        return True
    return toks[i] in ARTICLES and i + 1 < len(toks) and toks[i + 1] in MULT


def value(tokens):
    total, cur = 0, 0
    for i, t in enumerate(tokens):
        if t in UNITS:
            cur += UNITS[t]
        elif t in ARTICLES:
            cur += 1
        elif t == "hundred":
            cur = (cur or 1) * 100
        elif t == "thousand":
            if cur == 0 and i > 0 and tokens[i - 1] == "thousand":
                total *= 1000  # "a thousand thousand"
            else:
                total += (cur or 1) * 1000
            cur = 0
    return total + cur


def runs(text):
    toks = re.findall(r"[a-z]+", text.lower())
    out, i = [], 0
    while i < len(toks):
        if not _starts(toks, i):
            i += 1
            continue
        j = i
        run = []
        while j < len(toks):
            if _starts(toks, j):
                run.append(toks[j])
                j += 1
            elif toks[j] == "and" and _starts(toks, j + 1):
                run.append("and")
                j += 1
            else:
                break
        out.append((value([t for t in run if t != "and"]), " ".join(run)))
        i = j
    return out


if __name__ == "__main__":
    tests = {
        "two thousand an hundred seventy and two": 2172,
        "forty and two thousand three hundred and threescore": 42360,
        "six hundred thousand and three thousand and five hundred and fifty": 603550,
        "six hundred thousand and a thousand seven hundred and thirty": 601730,
        "an hundred thousand and fourscore thousand and six thousand and four hundred": 186400,
        "threescore and sixteen thousand and five hundred": 76500,
        "nine hundred sixty and nine": 969,
        "two and twenty": 22,
        "a thousand thousand and an hundred thousand": 1100000,
        "four hundred threescore and ten thousand": 470000,
    }
    for phrase, want in tests.items():
        got = runs(phrase)
        assert len(got) == 1 and got[0][0] == want, (phrase, got)
    print("numerals: ok")
