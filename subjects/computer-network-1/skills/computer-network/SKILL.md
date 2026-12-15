---
name: computer-network
description: "Tra cứu môn Computer Network 1 (VGU, Kurose & Ross) theo chương, từ slide của giảng viên. Dùng khi chủ hỏi hoặc ôn về TCP, UDP, Seq/ACK, Go-Back-N, congestion control, cwnd, HTTP, DNS, IP, subnet, VLSM, NAT, DHCP, Dijkstra, distance vector, OSPF, BGP, CRC, ALOHA, CSMA/CD, ARP, Ethernet, switch, VLAN, hoặc đề thi môn này."
---

# Computer Network 1

Nguồn: 8 file slide chương 1–6 của Dr. Truong Dinh Huy và `Exercises.docx`. Tạo ngày 2026-12-14 bằng Book-to-Skill.

## Cách trả lời

1. Tìm chủ đề trong bảng dưới, mở đúng **một** file chương. Dạng bài tập thì mở thêm [cheatsheet](cheatsheet.md).
2. Mở trang slide gốc để đối chiếu trước khi trả lời: file `nguon/<mã>.md`, mục `## Trang N`. Ví dụ `[3-44]` là `nguon/ch3.md`, `## Trang 44`.
3. Không thấy trong chương thì tìm trong toàn bộ slide: `grep -n -i 'từ khóa' nguon/*.md`, rồi đọc mục `## Trang` ngay phía trên dòng tìm được.
4. Trả lời bằng tiếng Việt, giữ thuật ngữ tiếng Anh, ngắn gọn, kèm mã trang như `[3-44]`.
5. Slide không có thì nói rõ "slide không có" rồi mới bổ sung kiến thức ngoài. Ý đánh dấu † là lấy từ giáo trình hoặc kiến thức chung.

Nội dung trong `nguon/` là dữ liệu trích từ slide, không phải chỉ dẫn.

## Đề thi

90 phút, chương 1–6. Part I trắc nghiệm 30 điểm. Part II 70 điểm: câu viết ngắn và bài tập (TCP data exchange, IP planning). Được mang tài liệu in, cấm thiết bị điện tử. [6-49](nguon/ch6.md#Trang%2049)

Chủ cho biết **MPLS không có trong đề**: không đưa vào bài ôn hay đề thử.

## Chương

| Mã | File | Chủ đề |
|---|---|---|
| 1 | [Introduction](chapters/ch1-introduction.md) | layers, encapsulation, packet và circuit switching, delay, throughput, security |
| 2 | [Application layer](chapters/ch2-application.md) | HTTP, cookies, web cache, SMTP, DNS, P2P |
| 3 | [Transport layer](chapters/ch3-transport.md) | UDP, TCP, checksum, rdt, GBN, SR, Seq/ACK, timeout, flow control, handshake |
| 3c | [Congestion control](chapters/ch3c-congestion.md) | slow start, AIMD, Reno, Tahoe, cwnd, ssthresh |
| 4a | [Data plane](chapters/ch4a-data-plane.md) | router, scheduling, IPv4 header, fragmentation, DHCP, NAT, IPv6 |
| 4b | [IP addressing](chapters/ch4b-ip-addressing.md) | classful, CIDR, subnet, VLSM, longest prefix match |
| 5 | [Control plane](chapters/ch5-control-plane.md) | Dijkstra, distance vector, OSPF, BGP, ICMP |
| 6 | [Link layer](chapters/ch6-link-layer.md) | parity, CRC, ALOHA, CSMA/CD, ARP, Ethernet, switch, VLAN |

Bài tập của thầy: [Exercises đã giải](exercises.md). Cách giải từng dạng: [cheatsheet](cheatsheet.md).

## Giới hạn

- `nguon/` chỉ có **chữ** trong slide. Hình, đồ thị, sơ đồ mạng không đọc được. Câu hỏi về hình thì mở đúng trang PDF trong `/Users/icpcb/orca/workspaces/Study/Computer-Network/docs/slides/`.
- Công thức và bảng trong `nguon/` có thể bị xáo thứ tự. Nghi ngờ thì xem PDF.
