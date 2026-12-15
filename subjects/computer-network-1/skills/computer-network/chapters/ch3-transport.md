# Chương 3: Transport layer

**Ý chính:** transport layer nối process với process; TCP thêm tin cậy, đúng thứ tự, flow control và congestion control.

## UDP và TCP

- UDP: không bắt tay, có thể mất hoặc sai thứ tự. TCP: tin cậy, đúng thứ tự, có connection setup. [3-5](../nguon/ch3.md#Trang%205)
- **Demultiplexing:** UDP chỉ dùng destination port. TCP dùng 4-tuple: source IP, source port, dest IP, dest port. [3-11](../nguon/ch3.md#Trang%2011) [3-12](../nguon/ch3.md#Trang%2012)
- UDP header: source port, dest port, length, checksum. [3-16](../nguon/ch3.md#Trang%2016)
- **Internet checksum:** cộng các từ 16 bit, carryout cộng ngược lại (wraparound), rồi đảo bit. [3-18](../nguon/ch3.md#Trang%2018)

## Reliable data transfer

| Bản | Kênh | Cơ chế mới |
|---|---|---|
| rdt1.0 | hoàn hảo | không |
| rdt2.0 | lỗi bit | checksum, ACK, NAK |
| rdt2.1 | ACK/NAK hỏng | sequence number 0, 1 |
| rdt2.2 | như trên | bỏ NAK, dùng duplicate ACK |
| rdt3.0 | lỗi và mất gói | timer |

Timer xử lý mất gói, sequence number xử lý trùng lặp.

**Utilization** của stop-and-wait: `U = (L/R)/(RTT + L/R)`. Ví dụ 1 Gbps, 15 ms, 8000 bit: U = 0.00027. [3-32](../nguon/ch3.md#Trang%2032) [3-33](../nguon/ch3.md#Trang%2033) Gửi 3 gói liền thì tăng 3 lần. [3-34](../nguon/ch3.md#Trang%2034)

## Go-Back-N và Selective Repeat

| | GBN | SR |
|---|---|---|
| ACK | cumulative | từng gói |
| Timer | một, cho gói cũ nhất | mỗi gói một |
| Timeout | gửi lại gói n và mọi gói sau | chỉ gửi lại gói n |
| Sai thứ tự | bỏ (hoặc buffer), ACK lại gói đúng thứ tự cuối | buffer |

GBN: [3-35](../nguon/ch3.md#Trang%2035) [3-36](../nguon/ch3.md#Trang%2036). SR: [3-37](../nguon/ch3.md#Trang%2037) [3-38](../nguon/ch3.md#Trang%2038). Với SR, window phải không quá nửa không gian sequence number. [3-39](../nguon/ch3.md#Trang%2039)

## TCP Seq và ACK

- **Seq** là số của byte đầu tiên trong segment. **ACK** là byte tiếp theo đang chờ, cumulative. [3-41](../nguon/ch3.md#Trang%2041)
- Receiver: đúng thứ tự thì delayed ACK, chờ tới 500ms; có gap thì gửi ngay duplicate ACK. [3-44](../nguon/ch3.md#Trang%2044)
- **Fast retransmit:** nhận 3 duplicate ACK thì gửi lại segment chưa ACK có Seq nhỏ nhất, không chờ timeout. [3-45](../nguon/ch3.md#Trang%2045)

## Timeout

- `EstimatedRTT = (1-α)·EstimatedRTT + α·SampleRTT`, α = 0.125. [3-42](../nguon/ch3.md#Trang%2042)
- `DevRTT = (1-β)·DevRTT + β·|SampleRTT-EstimatedRTT|`, β = 0.25. [3-43](../nguon/ch3.md#Trang%2043)
- `TimeoutInterval = EstimatedRTT + 4·DevRTT`. [3-43](../nguon/ch3.md#Trang%2043)

## Flow control và kết nối

- Receiver báo chỗ trống trong buffer qua **rwnd**; sender giữ dữ liệu chưa ACK không quá rwnd. [3-48](../nguon/ch3.md#Trang%2048)
- **3-way handshake:** SYN, SYN-ACK, ACK. 2-way có thể tạo half-open connection. [3-51](../nguon/ch3.md#Trang%2051) [3-52](../nguon/ch3.md#Trang%2052)
- Đóng: mỗi bên gửi FIN, bên kia ACK. [3-53](../nguon/ch3.md#Trang%2053)

## Bẫy

- ACK của TCP là byte **kế tiếp**; ACK(n) của GBN là gói n **đã nhận**.
- TCP đánh số byte, không đánh số segment.
- Fast retransmit cần 3 ACK **trùng**, tức 4 ACK giống nhau.
