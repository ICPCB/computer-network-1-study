# Study Hub

Trang ôn tập VGU CSE: [study-hub-opal-mu.vercel.app](https://study-hub-opal-mu.vercel.app/).

## Môn học

- [Computer Network 1](subjects/computer-network-1/README.md): tài liệu, slide, flashcard, trắc nghiệm và tự luận.
- [Statistics](subjects/statistics/README.md): 12 lectures, an original revision PDF, 96 flashcards, 120 questions and 24 worked problems.

## Cấu trúc

- `site/`: trang chủ, CSS và JavaScript dùng chung.
- `subjects/<ma-mon>/`: trang môn học (`index.html`), dữ liệu ôn tập (`study.json`) và tài liệu. Thư mục `docs/on-thi/` chứa PDF để tải trên web; các tệp Typst, slide và công cụ vẫn có trong kho.
- `build.mjs`: tạo trang tĩnh trong `dist/`. Vercel triển khai từ nhánh `main`.

## Thêm môn học

1. Tạo `subjects/<ma-mon>/` theo cấu trúc của `computer-network-1`. Đặt các PDF cần công khai trong `docs/on-thi/` và dùng đường dẫn `/subjects/<ma-mon>/pdf/<ten-tep>.pdf` trong trang môn học.
2. Thêm thẻ môn học vào `site/index.html` và mục tương ứng vào README này.
3. Chạy `node build.mjs` (Node.js 22+) và phục vụ thư mục `dist/` bằng máy chủ HTTP tĩnh, ví dụ `python3 -m http.server 8000 --directory dist`.
