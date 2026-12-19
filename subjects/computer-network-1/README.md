# Mạng máy tính 1

[Ôn tập trên Study Hub](https://study-hub-opal-mu.vercel.app/subjects/computer-network-1/) · [Mục lục các môn](../../README.md)

## Chọn tài liệu

| Mục đích | PDF | Dùng thế nào |
| --- | --- | --- |
| **Bản chính để in thi** | [Exam Guide · 36 trang](docs/on-thi/CN1_ExamGuide.pdf) | Bản tiếng Anh. Mục lục trang 1 dẫn tới phần lý thuyết và bài tập của từng chương; bảng đổi byte, bit và tốc độ ở trang 2. In hai mặt: 18 tờ. |
| **Tra nhanh bổ trợ** | [90-Minute Quick Reference · 6 trang](docs/on-thi/CN1_TraNhanh_90p.pdf) | Tiếng Anh. Mỗi dòng đi từ dấu hiệu trong đề → cách giải → ví dụ → trang tương ứng trong Exam Guide. Trang 1 có bảng đổi byte, bit và tốc độ (SI/IEC). In thêm 3 tờ hai mặt nếu cần. |
| **Học ở nhà** | [Học từ đầu chương 1–6 · 105 trang](docs/on-thi/CN1_HocTuDau_1-6.pdf) | Đọc kỹ khái niệm và ví dụ. Không cần in cả cuốn để đi thi. |

Nếu quy chế kỳ thi cho phép mang tài liệu, chỉ in **Exam Guide** khi muốn một bản; **Tra nhanh** là tùy chọn. Chọn giấy **A4 dọc**, tỷ lệ **100%** (kích thước thực), **1 trang mỗi mặt**, lật theo **cạnh dài**. Cả hai bản cần **21 tờ** khi in hai mặt.

## Nguồn bài và hình

- **Course**: diễn đạt lại bài có dữ kiện đã đối chiếu; **Adapted**: bài phỏng theo có thay dữ kiện hoặc câu hỏi; **Practice**: bài tự luyện. Không có đề thi thật đã được xác minh trong hai bản in.
- Hình công khai được cắt từ [slide chính thức Kurose & Ross 8e](https://gaia.cs.umass.edu/kurose_ross/ppt.php) theo điều kiện ghi nguồn và bản quyền của tác giả: Go-Back-N (slide 3-74, Exam Guide tr. 15), Selective Repeat (3-78, tr. 16), count-to-infinity (5-51, tr. 31). © 1996–2025 J. F. Kurose và K. W. Ross. Không đưa slide nội bộ hoặc hình từ sách in lên kho.
- Đồ thị Reno và sơ đồ VLSM/Dijkstra được vẽ lại theo dữ kiện, có ghi nguồn và trang đối chiếu. Không cần hình từ tài liệu riêng để làm các bài trong bản công khai.

## Tài liệu khác

- [`docs/slides/`](docs/slides/): 8 PDF bài giảng. Đây là tài liệu của giảng viên, chỉ dùng để học riêng; không phát tán lại.
- [`docs/bai-tap/`](docs/bai-tap/): đề bài tập. [`web/`](web/) có trang ôn tập (`index.html`); [`scripts/`](scripts/) có công cụ đồng bộ định nghĩa.
- [`skills/computer-network/`](skills/computer-network/): mở [`SKILL.md`](skills/computer-network/SKILL.md) để chọn chủ đề cần học hoặc đưa tệp này cho trợ lý AI làm điểm bắt đầu. Đọc `chapters/` theo chương, xem `cheatsheet.md` để tra nhanh và dùng `exercises.md` để luyện tập. `nguon/` chứa ghi chú nguồn. [`skills/book-to-skill/`](skills/book-to-skill/) ghi lại phương pháp và công cụ dùng để tạo skill.

## Xuất lại PDF

Cài [Typst](https://typst.app/). Từ thư mục gốc của kho:

```sh
cd subjects/computer-network-1/docs/on-thi
typst compile CN1_ExamGuide.typ CN1_ExamGuide.pdf
typst compile CN1_TraNhanh_90p.typ CN1_TraNhanh_90p.pdf
```

Hai bản tiếng Anh dùng chung [`exam.typ`](docs/on-thi/exam.typ) (kiểu trình bày và bản đồ trang). Nếu một trang hoặc bài tập bị dời chỗ, lệnh biên dịch sẽ báo lỗi để sửa lại số trang. Dùng [`CN1_TraNhanh_90p.typ`](docs/on-thi/CN1_TraNhanh_90p.typ) để xuất bản tra nhanh hiện tại; `quick.typ` trong ZIP là nguồn của bản cũ.

Mã nguồn và hình của các chương 1, 2, 4, 5, 6 của **Học từ đầu** nằm trong [`CN1_Nguon_HocVaTra.zip`](docs/on-thi/CN1_Nguon_HocVaTra.zip) (giải nén vào thư mục riêng rồi biên dịch `all.typ`). Chương 3 (trang 22–58) được biên dịch từ [`CN1_Chapter3_HocTuDau.typ`](docs/on-thi/CN1_Chapter3_HocTuDau.typ) cùng `style.typ`, rồi ghép vào sau trang 21 của bản xuất từ `all.typ`.
