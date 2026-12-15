# Chương 1: Introduction

**Ý chính:** Internet gồm host ở rìa và router, switch ở lõi; phần mềm mạng chia thành 5 lớp.

## Khái niệm

- **Protocol:** quy định định dạng, thứ tự message và hành động khi gửi, nhận. [1-6](../nguon/ch1.md#Trang%206)
- **Forwarding:** việc cục bộ, chuyển packet từ input link sang output link. **Routing:** việc toàn mạng, chọn cả đường đi. [1-15](../nguon/ch1.md#Trang%2015)
- **Store-and-forward:** router phải nhận đủ cả packet rồi mới gửi tiếp. [1-16](../nguon/ch1.md#Trang%2016)
- **Packet loss:** packet tới khi buffer đầy thì bị bỏ. [1-17](../nguon/ch1.md#Trang%2017)

## Packet switching và circuit switching

Circuit switching giữ riêng tài nguyên cho mỗi cuộc gọi, ổn định nhưng lãng phí khi rảnh. [1-18](../nguon/ch1.md#Trang%2018) Packet switching dùng chung tài nguyên, hợp với dữ liệu bursty, đổi lại có thể nghẽn. [1-19](../nguon/ch1.md#Trang%2019)

Ví dụ: link 1 Gb/s, mỗi user cần 100 Mb/s và active 10% thời gian. Circuit: 10 users. Packet: 35 users, xác suất hơn 10 người cùng active dưới 0.0004. [1-19](../nguon/ch1.md#Trang%2019)

## Bốn loại delay

`d_nodal = d_proc + d_queue + d_trans + d_prop` [1-25](../nguon/ch1.md#Trang%2025)

- `d_trans = L/R`: đẩy hết bit ra link, phụ thuộc độ dài packet và tốc độ link.
- `d_prop = d/s`: bit chạy trên link, phụ thuộc khoảng cách.
- Traffic intensity `La/R`: gần 0 thì ít chờ, tới 1 thì chờ lâu, trên 1 thì delay tăng vô hạn. [1-27](../nguon/ch1.md#Trang%2027)
- Throughput của cả đường là tốc độ link chậm nhất (bottleneck). [1-30](../nguon/ch1.md#Trang%2030)

## Layers

| Layer | Đơn vị | Việc | Ví dụ |
|---|---|---|---|
| Application | message | hỗ trợ ứng dụng | HTTP, SMTP, DNS |
| Transport | segment | process tới process | TCP, UDP |
| Network | datagram | host tới host | IP, routing protocols |
| Link | frame | giữa hai node cạnh nhau | Ethernet, WiFi, PPP |
| Physical | bit | bit trên dây | |

Vì sao chia lớp: cấu trúc rõ, đổi bên trong một lớp không ảnh hưởng lớp khác. [1-36](../nguon/ch1.md#Trang%2036) Switch làm tới link layer, router tới network layer. [1-40](../nguon/ch1.md#Trang%2040) OSI có thêm presentation và session. [1-44](../nguon/ch1.md#Trang%2044)

## Security

Packet sniffing: đọc trộm packet. IP spoofing: giả địa chỉ nguồn. DoS: làm quá tải bằng traffic giả. [1-32](../nguon/ch1.md#Trang%2032) [1-33](../nguon/ch1.md#Trang%2033)

## Bẫy

- Đổi byte sang bit trước khi tính `L/R`.
- Tăng R chỉ giảm transmission delay, không giảm propagation delay.
