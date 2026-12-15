# Chương 4a: Data plane

**Ý chính:** data plane chuyển datagram trong từng router; control plane quyết định đường đi toàn mạng.

## Router

- Data plane: cục bộ, từng router. Control plane: toàn mạng, làm theo kiểu truyền thống hoặc SDN. [4a-3](../nguon/ch4a.md#Trang%203)
- Internet chỉ cho dịch vụ **best effort**: không bảo đảm giao được, đúng giờ, đúng thứ tự hay băng thông. [4a-5](../nguon/ch4a.md#Trang%205)
- Switching fabric: memory, bus, interconnection network. [4a-10](../nguon/ch4a.md#Trang%2010) [4a-11](../nguon/ch4a.md#Trang%2011)
- **HOL blocking:** datagram đầu hàng chặn các datagram sau ở input port. [4a-13](../nguon/ch4a.md#Trang%2013)
- Buffer: `RTT·C`, hoặc `RTT·C/√N` với N flow. [4a-14](../nguon/ch4a.md#Trang%2014)
- Scheduling: FCFS, priority, round robin, WFQ. WFQ cho lớp i phần `w_i/Σw_j`. [4a-15](../nguon/ch4a.md#Trang%2015) [4a-17](../nguon/ch4a.md#Trang%2017)

## IPv4 và fragmentation

- Header 20 bytes nếu không có options. TTL giảm 1 ở mỗi router. [4a-19](../nguon/ch4a.md#Trang%2019)
- Ví dụ: datagram 4000 bytes, MTU 1500 bytes thành 3 fragment, length 1500, 1500, 1040; offset 0, 185, 370; flag 1, 1, 0. [4a-20](../nguon/ch4a.md#Trang%2020)
- Offset tính theo đơn vị 8 bytes; chỉ ráp lại ở đích cuối. [4a-20](../nguon/ch4a.md#Trang%2020)

## DHCP

DORA: Discover, Offer, Request, ACK, broadcast, port 67 (server) và 68 (client). [4a-22](../nguon/ch4a.md#Trang%2022) Ngoài IP còn cấp first-hop router, DNS server, network mask. [4a-23](../nguon/ch4a.md#Trang%2023)

## NAT

Cả mạng nội bộ dùng chung một IPv4 public. Router đổi (source IP, port) và lưu vào NAT table. [4a-25](../nguon/ch4a.md#Trang%2025) [4a-26](../nguon/ch4a.md#Trang%2026) Ví dụ: 10.0.0.1, 3345 thành 138.76.29.7, 5001. [4a-26](../nguon/ch4a.md#Trang%2026) Bị chê vì router đụng tới port và vi phạm end-to-end argument. [4a-27](../nguon/ch4a.md#Trang%2027)

## IPv6

Địa chỉ 128 bit, header cố định 40 byte; không checksum, không fragmentation ở router. [4a-27](../nguon/ch4a.md#Trang%2027) [4a-28](../nguon/ch4a.md#Trang%2028) **Tunneling:** IPv6 datagram làm payload của IPv4 datagram giữa hai router. [4a-29](../nguon/ch4a.md#Trang%2029)

## Bẫy

- TTL giảm ở router, không giảm ở switch.
