"""pdf_pages.json (from extract.py --pdf-page-sidecar) -> one Markdown per PDF, one "## Trang N" per page.
Usage: pages_to_md.py PDF_PAGES_JSON OUT_DIR code="start of file name" ..."""
import json, os, sys
src, out, *pairs = sys.argv[1:]
codes = [p.split("=", 1) for p in pairs]
os.makedirs(out, exist_ok=True)
for s in json.load(open(src))["sources"]:
    name = os.path.basename(s["source_file"])
    code = next((c for c, start in codes if name.startswith(start)), None)
    if code is None or s["status"] != "ok":
        sys.exit(f"no code or not readable: {name} ({s['status']})")
    md = [f"# {name}", f"\nChữ trích từ PDF, không có hình. PDF: `{s['source_file']}`\n"]
    for p in s["pages"]:
        text = "\n".join(l.rstrip() for l in p["text"].split("\n") if l.strip()).replace("```", "'''")
        md.append(f"## Trang {p['physical_page']}\n\n```text\n{text}\n```\n")
    open(f"{out}/{code}.md", "w").write("\n".join(md))
