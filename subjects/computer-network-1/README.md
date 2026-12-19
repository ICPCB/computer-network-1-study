# Mạng máy tính 1

[Ôn tập trên Study Hub](https://study-hub-opal-mu.vercel.app/subjects/computer-network-1/) · [Mục lục các môn](../../README.md)

## Chọn tài liệu

| Mục đích | PDF | Dùng thế nào |
| --- | --- | --- |
| **Bản chính để in thi** | [Exam Guide · 32 trang](docs/on-thi/CN1_ExamGuide.pdf) | Lý thuyết và bài mẫu theo chương. In hai mặt: 16 tờ. Mở trang 1 để chọn dạng bài; xem trang 3 và 32 khi cần đổi đơn vị. |
| **Tra nhanh bổ trợ** | [Tra nhanh 90 phút · 6 trang](docs/on-thi/CN1_TraNhanh_90p.pdf) | Mỗi trang một nhóm: TCP, IP, Reno, HTTP, định tuyến và LAN. Nếu cần tra lật nhanh, in thêm 3 tờ hai mặt. Trang 4 nhắc quy đổi cơ bản, không có bảng đổi byte đầy đủ. |
| **Học ở nhà** | [Học từ đầu chương 1–6 · 105 trang](docs/on-thi/CN1_HocTuDau_1-6.pdf) | Đọc kỹ khái niệm và ví dụ. Các số sau chữ “Đọc” trong bản tra nhanh chỉ trang trong bản này. Không cần in cả cuốn để đi thi. |

Nếu quy chế kỳ thi cho phép mang tài liệu, chỉ in **Exam Guide** khi muốn một bản. In thêm **Tra nhanh** là tùy chọn (tổng 19 tờ hai mặt). Không cần in PDF trong [kho lưu trữ](docs/on-thi/archive/): bốn bản chỉ về chương 3 và ba bản ôn nhiều chương theo bố cục cũ, kèm mã nguồn tương ứng.

## Tài liệu khác

- [`docs/slides/`](docs/slides/): 8 PDF bài giảng. Đây là tài liệu của giảng viên, chỉ dùng để học riêng; không phát tán lại.
- [`docs/bai-tap/`](docs/bai-tap/): đề bài tập. [`web/`](web/) có trang ôn tập (`index.html`); [`scripts/`](scripts/) có công cụ đồng bộ định nghĩa.
- [`skills/computer-network/`](skills/computer-network/): mở [`SKILL.md`](skills/computer-network/SKILL.md) để chọn chủ đề cần học hoặc đưa tệp này cho trợ lý AI làm điểm bắt đầu. Đọc `chapters/` theo chương, xem `cheatsheet.md` để tra nhanh và dùng `exercises.md` để luyện tập. `nguon/` chứa ghi chú nguồn. [`skills/book-to-skill/`](skills/book-to-skill/) ghi lại phương pháp và công cụ dùng để tạo skill.

## Xuất lại PDF

Cài [Typst](https://typst.app/). Từ thư mục gốc của kho:

```sh
cd subjects/computer-network-1/docs/on-thi
typst compile CN1_ExamGuide.typ CN1_ExamGuide.pdf
```

Mã nguồn và hình của **Học từ đầu** và **Tra nhanh** nằm trong [`CN1_Nguon_HocVaTra.zip`](docs/on-thi/CN1_Nguon_HocVaTra.zip). Giải nén vào thư mục riêng, rồi chạy `typst compile all.typ CN1_HocTuDau_1-6.pdf` và `typst compile quick.typ CN1_TraNhanh_90p.pdf` trong thư mục đó. Tệp Typst cũ trong [`archive/`](docs/on-thi/archive/) dùng `style.typ` ngay trong thư mục đó.
