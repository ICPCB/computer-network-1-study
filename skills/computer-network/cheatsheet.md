# Cách giải từng dạng bài

| Gặp dạng | Làm | Trang |
|---|---|---|
| TCP Seq/ACK | Seq mới = Seq + Len trước đó **cùng bên**. ACK = byte kế tiếp còn thiếu. Pure ACK không tăng Seq | [3-41](nguon/ch3.md#Trang%2041) |
| Có segment mất | ACK đứng yên ở byte thiếu; nhận đủ thì nhảy qua cả phần đã buffer | [3-44](nguon/ch3.md#Trang%2044) |
| 3 ACK trùng | Gửi lại ngay segment bắt đầu ở số ACK đó | [3-45](nguon/ch3.md#Trang%2045) |
| GBN mất gói n | Receiver lặp ACK n−1; timeout thì gửi lại n và mọi gói sau | [3-36](nguon/ch3.md#Trang%2036) |
| Đồ thị cwnd | Gấp đôi: slow start. +1: congestion avoidance. Về 1: timeout. Còn nửa + 3: 3 duplicate ACK | [3c-12](nguon/ch3c.md#Trang%2012) |
| Chia IP | Subnet lớn trước; h nhỏ nhất sao cho 2^h − 2 ≥ số host; prefix = 32 − h | [4b-28](nguon/ch4b.md#Trang%2028) |
| Tìm đường ra | Chọn prefix dài nhất khớp | [4b-30](nguon/ch4b.md#Trang%2030) |
| Fragmentation | Data tối đa = bội của 8 không quá MTU − 20; offset = byte trước đó / 8 | [4a-20](nguon/ch4a.md#Trang%2020) |
| Đường ngắn nhất | Bảng Dijkstra, mỗi bước thêm node có D nhỏ nhất | [5-13](nguon/ch5.md#Trang%2013) |
| CRC | Thêm r số 0, XOR với G, lấy r bit cuối | [6-8](nguon/ch6.md#Trang%208) |
| Delay | L/R + d/s cho mỗi link; đổi byte sang bit | [1-25](nguon/ch1.md#Trang%2025) |
| Thời gian HTTP | Non-persistent: 2RTT + thời gian truyền mỗi object | [2-12](nguon/ch2.md#Trang%2012) |
| Web cache | utilization = traffic / tốc độ access link | [2-22](nguon/ch2.md#Trang%2022) |
| Học bảng switch | Ghi MAC **nguồn** và cổng đến; đích chưa biết thì flood | [6-33](nguon/ch6.md#Trang%2033) |

Prefix và số host: /30 = 2, /29 = 6, /28 = 14, /27 = 30, /26 = 62, /25 = 126, /24 = 254, /23 = 510.
