# Chương 6: Link layer và LANs

**Ý chính:** link layer đưa frame giữa hai node cạnh nhau, dùng MAC address và chia sẻ kênh truyền.

MPLS có trong slide nhưng chủ cho biết không thi, nên không ghi ở đây.

## Error detection

- **Parity:** một chiều phát hiện lỗi; hai chiều phát hiện **và sửa** được lỗi 1 bit. [6-7](../nguon/ch6.md#Trang%207)
- **CRC:** G có r+1 bit. Thêm r số 0 vào D, chia modulo 2 (XOR) cho G, phần dư là R. [6-8](../nguon/ch6.md#Trang%208)
- Ví dụ D = 101110, G = 1001: R = 011 (đề nằm trong hình). [6-8](../nguon/ch6.md#Trang%208)
- D = 1010101, G = 10111: R = 0110 (tự tính). [6-9](../nguon/ch6.md#Trang%209)

## Multiple access

- Ba nhóm: channel partitioning (TDMA, FDMA), random access (ALOHA, CSMA), taking turns (polling, token passing). [6-11](../nguon/ch6.md#Trang%2011) [6-18](../nguon/ch6.md#Trang%2018) [6-19](../nguon/ch6.md#Trang%2019)
- Slotted ALOHA tối đa 0.37; pure ALOHA 0.18. [6-14](../nguon/ch6.md#Trang%2014) [6-15](../nguon/ch6.md#Trang%2015)
- CSMA: nghe trước khi gửi; vẫn va chạm do propagation delay. [6-15](../nguon/ch6.md#Trang%2015) [6-16](../nguon/ch6.md#Trang%2016)
- **CSMA/CD:** va chạm thì abort, gửi jam signal, backoff: sau va chạm thứ m chọn K trong {0, …, 2^m−1}, chờ K·512 bit times. [6-17](../nguon/ch6.md#Trang%2017)

Ví dụ: va chạm thứ 3, K = 4, 100 Mbps: chờ 4 × 5.12 µs = 20.48 µs.

## MAC và ARP

- MAC 48 bit, phẳng, mang đi đâu cũng được. IP phân cấp, phụ thuộc subnet. [6-21](../nguon/ch6.md#Trang%2021)
- **ARP:** biết IP, hỏi broadcast để tìm MAC; máy đích trả lời. [6-22](../nguon/ch6.md#Trang%2022) [6-23](../nguon/ch6.md#Trang%2023)
- Qua router: IP nguồn và đích giữ nguyên, MAC đổi ở từng link. [6-24](../nguon/ch6.md#Trang%2024) [6-25](../nguon/ch6.md#Trang%2025)

## Ethernet, switch, VLAN

- Ethernet: connectionless, unreliable; dùng CSMA/CD với binary backoff. [6-29](../nguon/ch6.md#Trang%2029)
- **Switch self-learning:** lưu MAC nguồn và cổng đến. Đích cùng cổng thì bỏ, cổng khác thì chuyển, chưa biết thì flood. [6-31](../nguon/ch6.md#Trang%2031) [6-33](../nguon/ch6.md#Trang%2033)
- Switch dùng MAC (layer 2), tự học. Router dùng IP (layer 3), dùng routing algorithm. [6-35](../nguon/ch6.md#Trang%2035)
- **VLAN:** một switch vật lý chia thành nhiều switch ảo; liên lạc giữa các VLAN cần routing. Trunk port dùng 802.1Q. [6-37](../nguon/ch6.md#Trang%2037) [6-38](../nguon/ch6.md#Trang%2038)

## Bẫy

- ARP query là broadcast, ARP reply là unicast.
- CRC chỉ phát hiện, không sửa.
