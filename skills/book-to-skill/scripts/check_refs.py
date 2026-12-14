"""Check every [code-page] citation in a course skill: the page exists, and most terms beside it are on it.
Usage: check_refs.py SKILL_DIR    (reads SKILL_DIR/nguon/ch<code>.md). Flags need a human look, e.g. facts inside images."""
import glob, re, sys
d = sys.argv[1]
norm = lambda s: re.sub(r"\W+", " ", s.lower())
pages = {}
for f in glob.glob(d + "/nguon/ch*.md"):
    code = re.search(r"ch(\w+)\.md$", f).group(1)
    for n, body in re.findall(r"^## Trang (\d+)\n(.*?)(?=^## Trang |\Z)", open(f).read(), re.S | re.M):
        pages[f"{code}-{n}"] = norm(body)
refs = bad = 0
for f in sorted(glob.glob(d + "/chapters/*.md")) + [d + "/SKILL.md", d + "/cheatsheet.md"]:
    for ln, line in enumerate(open(f), 1):
        line = re.sub(r"\]\([^)]*\)", "]", line)
        for seg, group in re.findall(r"([^\[\]]*)((?:\[\d[a-z]?-\d+\]\s*)+)", line):
            ids = re.findall(r"\[(\w+-\d+)\]", group); refs += len(ids)
            gone = [i for i in ids if i not in pages]
            text = " ".join(pages.get(i, "") for i in ids)
            terms = [w for w in re.findall(r"[A-Za-z][A-Za-z-]{4,}|\d[\d.]*\d", seg) if w.isascii()]
            miss = [w for w in terms if norm(w).strip() not in text]
            if gone or (terms and len(miss) / len(terms) > 0.34):
                bad += 1; print(f"{f.split('/')[-1]}:{ln} {ids} no page: {gone} not on page: {miss} of {len(terms)}")
print(f"{refs} citations, {bad} to look at")
