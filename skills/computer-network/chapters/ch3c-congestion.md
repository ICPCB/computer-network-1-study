# Chương 3 (tiếp): TCP congestion control

**Ý chính:** sender tự đoán mức nghẽn qua ACK và mất gói, rồi chỉnh **cwnd**.

## Nguyên lý

- Congestion: quá nhiều nguồn gửi quá nhanh so với sức của **mạng**. Flow control: một sender quá nhanh so với **receiver**. [3c-2](../nguon/ch3c.md#Trang%202)
- Hậu quả: delay lớn, phải gửi lại, gói trùng làm phí băng thông; gói bị bỏ ở cuối đường thì phí luôn phần đã truyền phía trước. [3c-5](../nguon/ch3c.md#Trang%205) [3c-6](../nguon/ch3c.md#Trang%206) [3c-7](../nguon/ch3c.md#Trang%207)
- **End-end:** không có phản hồi từ mạng, TCP dùng cách này. [3c-7](../nguon/ch3c.md#Trang%207) **Network-assisted:** router báo trực tiếp, như TCP ECN, ATM. [3c-8](../nguon/ch3c.md#Trang%208)

## Luật cwnd

`LastByteSent - LastByteAcked ≤ min(cwnd, rwnd)`; tốc độ gần bằng `cwnd/RTT`. [3c-9](../nguon/ch3c.md#Trang%209) (Phần rwnd là của flow control.)

| Sự kiện | Việc làm |
|---|---|
| Bắt đầu | cwnd = 1 MSS, slow start: gấp đôi mỗi RTT [3c-10](../nguon/ch3c.md#Trang%2010) |
| cwnd ≥ ssthresh | sang congestion avoidance: +1 MSS mỗi RTT [3c-11](../nguon/ch3c.md#Trang%2011) |
| Timeout | ssthresh = cwnd/2, cwnd = 1 MSS, về slow start [3c-12](../nguon/ch3c.md#Trang%2012) |
| 3 duplicate ACK (Reno) | ssthresh = cwnd/2, cwnd = ssthresh + 3, fast recovery [3c-12](../nguon/ch3c.md#Trang%2012) |

Tahoe †: cwnd về 1 cho cả hai loại mất gói.

## Homework trong slide [3c-13](../nguon/ch3c.md#Trang%2013)

**1. cwnd và rwnd:** cả hai giới hạn dữ liệu đang bay, lấy số nhỏ hơn. rwnd do receiver báo; cwnd do sender tự tính.

**2. Đồ thị TCP Reno** (số đọc từ hình):

- Slow start: round 1–6 và 23–26, vì cwnd gấp đôi.
- Congestion avoidance: round 6–16 và 17–22, vì cwnd tăng 1.
- Sau round 16: triple duplicate ACK, vì cwnd từ 42 xuống 24 (= 42/2 + 3).
- Sau round 22: timeout, vì cwnd về 1.

## Bẫy

- Slow start tăng theo **cấp số nhân**, không chậm.
- ssthresh mới bằng nửa **cwnd lúc mất gói**, không phải nửa ssthresh cũ.
