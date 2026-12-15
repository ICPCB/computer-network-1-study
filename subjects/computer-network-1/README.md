# Mạng máy tính 1

- [`docs/on-thi/`](docs/on-thi/): 10 PDF tự soạn để học và ôn thi. Bắt đầu với `CN1_HocTuDau_1-6.pdf`; dùng `CN1_TraNhanh_90p.pdf` để tra nhanh.
- [`docs/slides/`](docs/slides/): 8 PDF bài giảng. Đây là tài liệu của giảng viên, chỉ dùng để học riêng; không đăng công khai hoặc phát tán lại.
- [`docs/bai-tap/`](docs/bai-tap/): đề bài tập. [`web/`](web/) có trang ôn tập (`index.html`); [`scripts/`](scripts/) có công cụ đồng bộ định nghĩa.
- [`skills/computer-network/`](skills/computer-network/): mở [`SKILL.md`](skills/computer-network/SKILL.md) để chọn chủ đề cần học hoặc đưa tệp này cho trợ lý AI làm điểm bắt đầu. Đọc `chapters/` theo chương, xem `cheatsheet.md` để tra nhanh và dùng `exercises.md` để luyện tập. `nguon/` chứa ghi chú nguồn. [`skills/book-to-skill/`](skills/book-to-skill/) ghi lại phương pháp và công cụ dùng để tạo skill.

## Xuất lại PDF

Cài [Typst](https://typst.app/). Ví dụ từ thư mục gốc (giữ `style.typ` cạnh các tệp nguồn):

```sh
typst compile docs/on-thi/CN1_Chapter3_VI.typ docs/on-thi/CN1_Chapter3_VI.pdf
```

Hai bản `CN1_HocTuDau_1-6.pdf` và `CN1_TraNhanh_90p.pdf` có mã nguồn và hình trong `CN1_Nguon_HocVaTra.zip`. Giải nén vào thư mục riêng, rồi chạy `typst compile all.typ CN1_HocTuDau_1-6.pdf` và `typst compile quick.typ CN1_TraNhanh_90p.pdf` trong thư mục đó.
