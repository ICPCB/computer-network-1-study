# Chương 4b: IP addressing

**Ý chính:** địa chỉ 32 bit gồm network prefix và host number; CIDR cho phép prefix dài bất kỳ.

## Classful

| Lớp | Octet đầu | Prefix |
|---|---|---|
| A | 0–127 | /8 |
| B | 128–191 | /16 |
| C | 192–223 | /24 |
| D | 224–239 | multicast |

Nhược điểm: ít mạng lớn, hai cấp, không linh hoạt, bảng định tuyến phình to. Giải pháp: subnetting và CIDR. [4b-10](../nguon/ch4b.md#Trang%2010)

## Tính subnet

1. Block = 256 − mask octet.
2. Network = bội lớn nhất của block không vượt octet đó.
3. Broadcast = network + block − 1.
4. Host dùng được: từ network + 1 tới broadcast − 1, có `2^h − 2` host.

| Đề | Network | Host | Broadcast |
|---|---|---|---|
| 172.16.2.160/26 [4b-22](../nguon/ch4b.md#Trang%2022) | 172.16.2.128 | .129–.190 | .191 |
| 172.16.20.45/28 [4b-31](../nguon/ch4b.md#Trang%2031) | 172.16.20.32 | .33–.46 | .47 |
| 192.168.20.121/29 [4b-22](../nguon/ch4b.md#Trang%2022) | 192.168.20.120 | .121–.126 | .127 |

## VLSM

Xếp từ subnet lớn nhất tới nhỏ nhất, cấp block liên tiếp, không chồng nhau. Link router–router cần 2 địa chỉ: /30.

Ví dụ 192.168.10.0/24 cho Perth 60, Kuala Lumpur 28, Sydney 12, Singapore 12 và 3 link WAN (đề nằm trong hình, [4b-28](../nguon/ch4b.md#Trang%2028)):

| Subnet | Network |
|---|---|
| Perth | 192.168.10.0/26 |
| Kuala Lumpur | 192.168.10.64/27 |
| Sydney | 192.168.10.96/28 |
| Singapore | 192.168.10.112/28 |
| 3 link WAN | .128/30, .132/30, .136/30 |

Homework 172.16.0.0/12, A 500, B 200, C 100, D 50 host, 4 link router [4b-31](../nguon/ch4b.md#Trang%2031). Slide không cho đáp án; một cách chia đúng: A 172.16.0.0/23, B 172.16.2.0/24, C 172.16.3.0/25, D 172.16.3.128/26, các link 172.16.3.192/30, .196/30, .200/30, .204/30.

## Longest prefix match

Nhiều dòng khớp thì chọn prefix **dài nhất**. 128.143.137.0 khớp 128.0.0.0/4, 128.128.0.0/9 và 128.143.128.0/17, nên đi theo dòng /17. [4b-30](../nguon/ch4b.md#Trang%2030)

## Bẫy

- **Slide [4b-30](../nguon/ch4b.md#Trang%2030) có vẻ sai:** ghi 128.143.0.0/16 và 128.144.0.0/16 gộp thành 128.142.0.0/15. Thực ra 128.142.0.0/15 gồm 128.142 và 128.143.
- Nhớ trừ 2 địa chỉ network và broadcast.
