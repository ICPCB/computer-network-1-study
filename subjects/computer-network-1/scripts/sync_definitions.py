"""Regenerate the cheatsheet and offline web data from docs/definitions.json."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
data = json.loads((ROOT / 'docs/definitions.json').read_text())
for item in data:
    assert all(isinstance(item.get(key), str) and item[key] for key in
               ('chapter', 'section', 'term_en', 'term_vi', 'def', 'extra'))

lines = [
    '# Sổ tay định nghĩa Mạng máy tính — Chương 1–3',
    '',
    '> Phạm vi tham chiếu: chương 1–3 của Kurose & Ross. Chưa có slide gốc của lớp để xác nhận độ khớp từng bài.',
    '> Đọc [hướng dẫn học và bài tập](STUDY_GUIDE_CH1_CH3.md) trước, dùng bảng này để tra cứu và ôn lại.',
    '> Xem [đánh giá bản soạn ban đầu](REVIEW_AGY_CH1_CH3.md) để biết lỗi đã sửa, phần bổ sung và giới hạn đối chiếu.',
    '',
    'Dữ liệu gốc: `docs/definitions.json`. Chạy `python3 scripts/sync_definitions.py` sau khi sửa dữ liệu.',
    '',
]
chapter = section = None
for index, item in enumerate(data):
    if item['chapter'] != chapter:
        chapter = item['chapter']
        lines += ['## ' + chapter, '']
        section = None
    if item['section'] != section:
        section = item['section']
        lines += ['### ' + section, '',
                  '| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |',
                  '| :--- | :--- | :--- | :--- |']
    # Markdown pipes within formulas must not create additional table columns.
    cells = [item[k].replace('|', '&#124;').replace('\n', '<br>')
             for k in ('term_en', 'term_vi', 'def', 'extra')]
    lines.append('| ' + ' | '.join(cells) + ' |')
    if item.get('question'):
        lines.append('| ↳ Tự kiểm tra | | ' + item['question'].replace('|', '&#124;') + ' | ' + item['answer'].replace('|', '&#124;') + ' |')
    # A blank line ends a table; only insert it at the next section boundary.
    if index == len(data)-1 or data[index+1]['section'] != section:
        lines.append('')
(ROOT / 'docs/CORE_DEFINITIONS_CH1_CH3.md').write_text('\n'.join(lines).rstrip() + '\n')
web = ROOT / 'web/index.html'
html = web.read_text()
payload = json.dumps(data, ensure_ascii=False).replace('</', '<\\/')
html, count = re.subn(r'    const RAW_DATA = .*?;\n',
                       lambda _: '    const RAW_DATA = ' + payload + ';\n',
                       html, count=1)
assert count == 1, 'Missing embedded RAW_DATA marker'
web.write_text(html)
print(f'Synced {len(data)} entries to Markdown and offline web.')
