# Chương 5: Control plane

**Ý chính:** link state biết toàn mạng và chạy Dijkstra; distance vector chỉ nói chuyện với hàng xóm.

## Link state: Dijkstra

`D(b) = min(D(b), D(a) + c(a,b))`, với a là node vừa thêm vào N'. [5-7](../nguon/ch5.md#Trang%207)

1. N' chỉ có nguồn. Hàng xóm ghi cost, còn lại ∞.
2. Thêm node có D nhỏ nhất.
3. Cập nhật hàng xóm của nó, ghi cả predecessor.
4. Lặp tới khi đủ node.

Kết quả hai ví dụ: từ u, đồ thị thứ nhất có D(v)=2, D(x)=1, D(y)=2, D(w)=3, D(z)=4. [5-13](../nguon/ch5.md#Trang%2013) Đồ thị thứ hai: D(w)=3, D(x)=5, D(v)=6, D(y)=10, D(z)=12, đường u–w–v–y–z. [5-14](../nguon/ch5.md#Trang%2014)

## Distance vector: Bellman-Ford

`D_x(y) = min_v { c(x,v) + D_v(y) }`. [5-16](../nguon/ch5.md#Trang%2016) Ví dụ: `D_u(z) = min{2+5, 1+3, 5+3} = 4`. [5-16](../nguon/ch5.md#Trang%2016)

- Vector đổi thì gửi cho hàng xóm; không đổi thì dừng.
- **Good news travels fast, bad news travels slow:** cost tăng thì hai node tăng dần theo nhau, gọi là count-to-infinity. [5-25](../nguon/ch5.md#Trang%2025)

## So sánh

| | Link state | Distance vector |
|---|---|---|
| Message | O(n²) | giữa hàng xóm, thay đổi |
| Tốc độ | O(n²), có thể oscillation | thay đổi, có thể routing loop, count-to-infinity |
| Router sai | báo sai **link** cost | báo sai **path** cost (black-holing) |

[5-26](../nguon/ch5.md#Trang%2026)

## OSPF và BGP

- Autonomous system (AS) là nhóm router chung quản trị. [5-27](../nguon/ch5.md#Trang%2027)
- **OSPF:** intra-AS, link state, gửi thẳng trên IP, có hai cấp area và backbone. [5-29](../nguon/ch5.md#Trang%2029) [5-30](../nguon/ch5.md#Trang%2030)
- **BGP:** inter-AS, "glue" giữ Internet. eBGP học từ AS khác, iBGP truyền trong AS. [5-31](../nguon/ch5.md#Trang%2031)
- Chọn route theo thứ tự: local preference, shortest AS-PATH, closest NEXT-HOP (hot potato), tiêu chí khác. [5-37](../nguon/ch5.md#Trang%2037)
- Tách intra và inter vì policy, scale, performance. [5-38](../nguon/ch5.md#Trang%2038)

## ICMP

Báo lỗi và echo, nằm trong IP datagram. Type 8 echo request, 0 echo reply, 11 TTL expired, 3/3 port unreachable. **Traceroute** tăng TTL dần và dừng khi nhận port unreachable. [5-39](../nguon/ch5.md#Trang%2039)

## Bẫy

- Local preference đứng **trước** AS-PATH.
- OSPF chạy trên IP, BGP trên TCP.
