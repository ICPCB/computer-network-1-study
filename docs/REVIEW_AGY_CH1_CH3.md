# Đánh giá và cải tiến bản soạn AGY — Chương 1–3

## Kết luận

Bản ban đầu hữu ích để **tra thuật ngữ sau khi đã học**, nhưng chưa đủ làm tài liệu tự học chính. Điểm mạnh là chia chương rõ, giữ thuật ngữ tiếng Anh, có công thức và web flashcard. Điểm yếu là ép hầu hết kiến thức vào định nghĩa 1–2 câu: người học biết tên nhưng khó giải thích vì sao cơ chế cần thiết hoặc làm bài tình huống.

Đánh giá này dựa trên ba tệp có sẵn trong repository: bảng Markdown, dữ liệu JSON và web. Không có slide/PDF gốc hay đề cương lớp. Vì vậy **chưa thể kết luận bản nào bám đủ bài giảng của giảng viên**; dòng giới thiệu cũ khẳng định dựa trên slide VGU chưa có bằng chứng đối chiếu trong thư mục.

## Những điểm phải sửa trước khi học thuộc

| Mức độ | Nội dung cũ | Vấn đề | Cách đã sửa |
| :--- | :--- | :--- | :--- |
| Cao | Cộng checksum rồi đảo mà kết quả vẫn phải toàn bit 1 | Đảo lẫn điều kiện kiểm tra | Tổng bù 1 gồm checksum là `0xFFFF`; đảo tổng đó là `0x0000`. Chỉ kết luận chưa phát hiện lỗi. [RFC 1071](https://www.rfc-editor.org/rfc/rfc1071.html) |
| Cao | ACK n xác nhận đến n, dùng chung cho GBN và TCP | Lẫn số gói với số byte, lệch một đơn vị | Tách quy ước: GBN ACK n xác nhận gói n; TCP ACK n chờ byte n. [TCP](https://www.rfc-editor.org/rfc/rfc9293.html#section-3.4) |
| Cao | HTTP/3 triệt tiêu hoàn toàn HOL, kết nối 0-RTT | Khẳng định vượt quá điều kiện | QUIC tách stream để giảm chặn giữa stream; trong stream vẫn giữ thứ tự, QPACK cũng có thể gây chờ. 0-RTT có điều kiện. [HTTP/3](https://www.rfc-editor.org/rfc/rfc9114.html) |
| Cao | Port định danh duy nhất tiến trình/socket | Không giải thích được nhiều kết nối cùng cổng server | TCP đã kết nối được phân biệt bằng bộ 4 thông số; port riêng lẻ chưa đủ. [TCP](https://www.rfc-editor.org/rfc/rfc9293.html) |
| Vừa | HTTP stateless nghĩa là server không lưu gì về client | Dễ nghĩ cookie/session mâu thuẫn HTTP | Mỗi yêu cầu có ngữ nghĩa độc lập; ứng dụng vẫn lưu trạng thái. [HTTP semantics](https://www.rfc-editor.org/rfc/rfc9110.html#section-3.3) |
| Vừa | TCP cho DNS chỉ để zone transfer | Thiếu trường hợp truy vấn thường | DNS cổ điển hỗ trợ cả UDP/TCP, có thể thử lại TCP khi UDP bị cắt ngắn. [DNS over TCP](https://www.rfc-editor.org/rfc/rfc7766.html) |
| Vừa | TIME_WAIT đảm bảo ACK cuối không mất | Sai ý nghĩa phục hồi | ACK có thể mất; giữ trạng thái cho phép trả ACK khi FIN được gửi lại. [TCP](https://www.rfc-editor.org/rfc/rfc9293.html#section-3.6) |
| Vừa | 2 RTT/object; throughput bằng min tốc độ tuyến | Thiếu giả thiết | Ghi rõ mở TCP mới hay tái sử dụng, bỏ qua gì, có chia sẻ liên kết không. |
| Vừa | TimeoutInterval được gọi là toàn bộ “công thức chuẩn” | Lẫn mô hình học với triển khai chuẩn | Giữ công thức giáo trình và ghi chú RFC còn xét đồng hồ, giới hạn RTO, backoff. [RTO](https://www.rfc-editor.org/rfc/rfc6298.html) |

Ngoài ra đã làm rõ: router gia đình/edge router, quang không phải vật dẫn điện, circuit switching có thể từ chối cuộc gọi mới, UDP không tự truyền lại nhưng ứng dụng có thể, FTP passive không mặc định dùng cổng 20.

## Độ bao phủ kiến thức

Bảng dưới dùng khung chương của tài liệu tác giả; “thiếu” là thiếu trong bản ban đầu so với khung tham chiếu, **không khẳng định chắc chắn có trong đề thi lớp**.

| Chương | Bản ban đầu đã có | Khoảng trống đáng chú ý | Đã bổ sung |
| :--- | :--- | :--- | :--- |
| 1 | Edge/core, switching, trễ, phân tầng, an toàn cơ bản | Thiếu bài tính, tổng trễ qua nhiều liên kết, giả thiết throughput, traceroute | Định nghĩa bổ sung và ví dụ đổi đơn vị, trễ đầu cuối, phân biệt bốn loại trễ |
| 2 | HTTP, mail, DNS, thuật ngữ BitTorrent | Thiếu cận dưới thời gian phân phối file, video/CDN, socket programming, nhu cầu dịch vụ ứng dụng | Công thức có biến và điều kiện, DASH/CDN, luồng gọi TCP/UDP socket |
| 3 | UDP, rdt, GBN/SR, TCP handshake/flow control | Thiếu gần trọn phần congestion control; thiếu giới hạn không gian số thứ tự | cwnd/rwnd, slow start, avoidance, ssthresh, Tahoe/Reno, fast recovery; ví dụ mất gói và cửa sổ |

Tham chiếu khung: [chương 1](https://gaia.cs.umass.edu/kurose_ross/videos/1/), [chương 2](https://gaia.cs.umass.edu/kurose_ross/videos/2/), [chương 3](https://gaia.cs.umass.edu/kurose_ross/videos/3/). Trang tác giả cho biết các video dựa trên bản 8 và đang cập nhật lên bản 9; vì vậy không dùng trang này để suy ra số slide của lớp. [Thông tin phiên bản](https://gaia.cs.umass.edu/kurose_ross/lectures.php).

## Cách tổ chức để dễ hiểu và nhớ

1. Đọc mỗi chủ đề bằng một câu hỏi: “Vấn đề gì xảy ra nếu thiếu cơ chế này?” Ví dụ timer giải quyết im lặng do mất data/ACK, còn sequence number ngăn giao dữ liệu trùng.
2. Học các cặp dễ nhầm cạnh nhau: transmission/propagation, routing/forwarding, TCP/UDP, GBN/SR, flow/congestion control. Mỗi cặp cần một ví dụ phân biệt.
3. Mọi công thức có tên biến, đơn vị, điều kiện và một bài tính mẫu. Luôn đổi byte sang bit trước khi chia cho bps.
4. Flashcard hỏi cả cơ chế và tình huống, không chỉ hỏi tên thuật ngữ. Tự trả lời trước khi lật; ghi lại bước suy luận bị sai.
5. Ôn lại bằng câu hỏi sau buổi học, ngày hôm sau, vài ngày sau và một tuần sau; điều chỉnh theo mức nhớ thực tế. Đây là lịch gợi ý học tập, không phải quy định của môn.

## Những việc còn cần slide gốc

- Xác nhận chương 3 học đến đâu; có Reno/Tahoe, CUBIC, ECN, fairness hay không.
- Xác nhận HTTP/2–3, POP3, P2P, socket programming có thuộc phạm vi kiểm tra không.
- Đối chiếu ký hiệu ACK, quy ước cập nhật RTT, giả thiết cửa sổ ban đầu và biểu đồ TCP của giảng viên.
- Gắn từng nhóm kiến thức với tên bài/số slide, ví dụ và bài tập được giao. Hiện chưa có cơ sở để điền các số này.

Các mục mới được đánh dấu bổ sung theo khung giáo trình; đây là bản mở rộng có chọn lọc, chưa phải bản chép đầy đủ mọi mục của ba chương.
