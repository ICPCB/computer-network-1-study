# Chương 2: Application layer

**Ý chính:** ứng dụng trao đổi message qua socket, và chọn TCP hoặc UDP theo nhu cầu.

## Khái niệm

- **Client–server:** server luôn bật, IP cố định. **P2P:** không có server luôn bật, các peer phục vụ lẫn nhau, tự mở rộng (self scalability). [2-4](../nguon/ch2.md#Trang%204)
- Process được xác định bằng IP address và port number. [2-5](../nguon/ch2.md#Trang%205)
- TCP không hứa timing, minimum throughput hay security. UDP cũng không. [2-7](../nguon/ch2.md#Trang%207)

## HTTP

- Dùng TCP port 80, **stateless**. [2-10](../nguon/ch2.md#Trang%2010)
- **Non-persistent:** mỗi object một kết nối, tốn `2RTT + file transmission time`. [2-12](../nguon/ch2.md#Trang%2012)
- **Persistent (HTTP/1.1):** giữ kết nối mở, có thể chỉ còn một RTT cho tất cả object được tham chiếu. [2-13](../nguon/ch2.md#Trang%2013)
- Method: GET, POST, HEAD, PUT. [2-14](../nguon/ch2.md#Trang%2014)
- Status: 200 OK, 301 Moved Permanently, 400 Bad Request, 404 Not Found, 505 HTTP Version Not Supported. [2-15](../nguon/ch2.md#Trang%2015)
- **Cookie** có 4 phần: header trong response, header trong request sau, file ở browser, database ở website. [2-17](../nguon/ch2.md#Trang%2017)
- **Conditional GET:** `If-modified-since`; không đổi thì trả 304 Not Modified, không gửi object. [2-24](../nguon/ch2.md#Trang%2024)
- **HTTP/2:** chia object thành frame và xen kẽ để giảm HOL blocking. [2-26](../nguon/ch2.md#Trang%2026)
- **HTTP/3:** chạy trên UDP, thêm security, error và congestion control cho từng object. [2-27](../nguon/ch2.md#Trang%2027)

## Web cache

Ví dụ: access link 1.54 Mbps, object 100K bits, 15 requests/giây, traffic 1.50 Mbps. Utilization 0.97 nên delay rất lớn. [2-22](../nguon/ch2.md#Trang%2022) Cache hit 0.4 thì utilization còn 0.58, delay trung bình khoảng 1.2 giây. [2-24](../nguon/ch2.md#Trang%2024)

## E-mail

SMTP dùng TCP port 25, gửi trực tiếp giữa mail server; client **push**. HTTP là client **pull**. [2-29](../nguon/ch2.md#Trang%2029) [2-30](../nguon/ch2.md#Trang%2030) Đọc mail dùng IMAP hoặc HTTP. [2-32](../nguon/ch2.md#Trang%2032)

## DNS

- Cơ sở dữ liệu phân tán, phân cấp: root, TLD, authoritative. [2-34](../nguon/ch2.md#Trang%2034)
- **Iterated:** server được hỏi chỉ sang server khác. **Recursive:** server được hỏi phải tự tìm, tải dồn lên cấp trên. [2-37](../nguon/ch2.md#Trang%2037)
- Record: A (hostname sang IP), NS (domain sang authoritative server), CNAME (alias sang tên thật), MX (mail server). [2-38](../nguon/ch2.md#Trang%2038)
- Không tập trung vì single point of failure, traffic volume, khoảng cách, maintenance. [2-33](../nguon/ch2.md#Trang%2033)

## P2P

- Client–server: `D ≥ max{NF/u_s, F/d_min}`. [2-44](../nguon/ch2.md#Trang%2044)
- P2P: `D ≥ max{F/u_s, F/d_min, NF/(u_s + Σu_i)}`. [2-45](../nguon/ch2.md#Trang%2045)
- BitTorrent: xin chunk hiếm nhất trước (rarest first); tit-for-tat gửi cho 4 peer gửi nhanh nhất; mỗi 30 giây optimistically unchoke một peer ngẫu nhiên. [2-46](../nguon/ch2.md#Trang%2046) [2-47](../nguon/ch2.md#Trang%2047)

## Bẫy

- Giá trị của MX là **tên**, không phải IP.
- Local DNS server không hẳn thuộc hệ phân cấp. [2-36](../nguon/ch2.md#Trang%2036)
