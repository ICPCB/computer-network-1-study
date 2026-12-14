# Học hiểu và ôn nhớ Mạng máy tính — Chương 1–3

> Dùng cùng [bảng thuật ngữ](CORE_DEFINITIONS_CH1_CH3.md). Phạm vi tham chiếu là Kurose & Ross; cần slide gốc để xác nhận nội dung kiểm tra của lớp. Các ví dụ số dưới đây được tự xây dựng để luyện suy luận.

## 1. Nhìn toàn bộ môn qua một lần mở trang web

Bạn nhập `http://www.example.com/index.html` và trình duyệt cần tải trang:

1. **Application:** DNS tìm địa chỉ của tên máy chủ nếu chưa có kết quả phù hợp trong cache; HTTP mô tả yêu cầu tài nguyên và phản hồi.
2. **Transport:** với HTTP/1.1 trong ví dụ này, TCP thiết lập kết nối rồi vận chuyển dòng byte giữa hai tiến trình. Port giúp đưa dữ liệu đến đúng socket.
3. **Network:** IP đưa datagram qua các router; routing xác định đường, forwarding chọn cổng ra cho từng datagram.
4. **Link:** mỗi liên kết mang frame giữa hai nút kế cận; frame có thể thay đổi ở mỗi chặng.
5. **Physical:** bit được biểu diễn bằng tín hiệu điện, quang hoặc vô tuyến.

```text
Ứng dụng:           message
TCP:               [TCP header | message]
IP:                [IP header | TCP segment]
Liên kết:          [link header | IP datagram | trailer nếu có]
Vật lý:            bit → tín hiệu
```

Trong mô hình cơ bản, router xử lý đến tầng mạng để chuyển tiếp; host xử lý toàn bộ chồng giao thức. Tên đơn vị cần nhớ: **message → segment/datagram giao vận → IP datagram → frame → bit**. IP không tự hứa giao tin cậy; TCP bổ sung cơ chế tin cậy tại hai đầu.

**Tự kiểm tra:** HTTP quyết định nội dung yêu cầu; TCP quyết định truyền dòng byte tin cậy; IP quyết định chuyển gói qua mạng. Đừng giao cả ba nhiệm vụ cho một giao thức.

## 2. Chương 1 — Gói đi qua mạng và tốn thời gian ở đâu?

### 2.1 Ba vùng và hai hành động

Host/ứng dụng ở **edge**; **access network** đưa host đến router đầu tiên; **core** nối các router để đi xa hơn. Internet là mạng của các mạng, kết nối qua quan hệ transit/peering và IXP; không phải mọi gói đều đi qua một trung tâm duy nhất.

| Cặp khái niệm | Phân biệt bằng câu hỏi | Ví dụ |
| :--- | :--- | :--- |
| Routing / Forwarding | Toàn tuyến đi đâu? / Tại router này ra cổng nào? | Lập lộ trình / tra bảng để chọn cổng ra |
| Packet / Circuit switching | Chia sẻ tài nguyên động? / Dành tài nguyên cho phiên? | Gói có thể xếp hàng / phiên mới có thể bị chặn khi hết kênh |
| FDM / TDM | Chia theo tần số? / Chia theo khe thời gian? | Dải tần riêng / lượt phát lặp lại theo khung |

Packet switching phù hợp lưu lượng ngắt quãng nhờ chia sẻ thống kê. Nó vẫn có thể nghẽn khi nhiều nguồn gửi cùng lúc. “Chia sẻ tốt” không có nghĩa “không có trễ hoặc mất gói”.

### 2.2 Bốn loại trễ: xử lý → chờ → đẩy bit → bit đi

| Loại | Câu hỏi để nhớ | Phụ thuộc chính |
| :--- | :--- | :--- |
| Processing | Router cần xử lý gì trước khi chuyển? | Kiểm tra header, tìm cổng ra |
| Queueing | Phải chờ bao lâu mới được phát? | Tải đến, lịch phục vụ, buffer |
| Transmission | Bao lâu để **đẩy hết** bit của gói lên liên kết? | `L/R`: L bit, R bit/s |
| Propagation | Một bit đã phát cần bao lâu để **đi hết** liên kết? | `d/s`: d mét, s mét/s |

`d_nodal = d_proc + d_queue + d_trans + d_prop`.

**Ví dụ:** L = 1500 byte = 12.000 bit, R = 10 Mbps = 10⁷ bit/s, d = 1000 km = 10⁶ m, s = 2×10⁸ m/s.

- Transmission = 12.000 / 10⁷ = **1,2 ms**.
- Propagation = 10⁶ / (2×10⁸) = **5 ms**.
- Bỏ qua xử lý và hàng đợi: bit cuối đến hết liên kết sau **6,2 ms** tính từ lúc phát bit đầu.

Tăng R chỉ giảm phần đẩy bit; tăng khoảng cách chỉ tăng phần lan truyền nếu các thông số khác giữ nguyên. Hãy liên tưởng “cho cả đoàn xe qua cổng” với “một xe chạy hết đường”, nhưng khi làm bài phải dùng công thức và đơn vị.

**Store-and-forward:** router cần nhận đủ gói trước khi phát sang liên kết sau. Một gói qua N liên kết cùng tốc độ R có tổng thời gian `N×L/R + Σd_prop`, nếu bỏ qua xử lý/hàng đợi. Ví dụ 3 liên kết, mỗi liên kết có thông số trên: `3×1,2 + 3×5 = 18,6 ms`. Đây là thời gian cho **một gói**, không nhân nguyên thời gian này cho mọi gói khi có pipelining.

### 2.3 Tải, mất gói và throughput

`I = La/R`, với a gói/s, L bit/gói, R bit/s. I không có đơn vị; nó mô tả mức tải trung bình. Gần 1, hàng đợi dễ tăng mạnh. Dù I < 1, lưu lượng dồn cục vẫn có thể làm đầy buffer hữu hạn và gây drop.

Một luồng đi qua các tốc độ 100, 10, 50 Mbps có throughput tối đa lý tưởng khoảng **10 Mbps**. Nếu liên kết 10 Mbps đang được chia đều cho 5 luồng tương tự, mỗi luồng có thể chỉ được khoảng **2 Mbps**. Cần xét cả đường truy cập của từng luồng, overhead và các giới hạn khác.

**Bẫy:** bandwidth là khả năng liên kết; throughput là tốc độ thực đạt; goodput chỉ tính dữ liệu ứng dụng hữu ích. RTT là thời gian khứ hồi, không mặc định bằng trễ một chiều và không chỉ gồm propagation.

### 2.4 An toàn cơ bản cần phân biệt

DoS làm cạn tài nguyên; DDoS thực hiện từ nhiều nguồn. Botnet là tập thiết bị bị điều khiển, có thể được dùng để DDoS. Sniffing là quan sát gói; spoofing là giả nguồn. Mã hóa giúp bảo vệ nội dung khỏi đọc lén, nhưng không tự loại bỏ tấn công làm cạn băng thông. Công cụ bắt gói cũng phục vụ quản trị và học tập hợp lệ.

## 3. Chương 2 — Ứng dụng trao đổi thông điệp như thế nào?

### 3.1 Chọn dịch vụ giao vận theo nhu cầu

Client/server mô tả vai trò tiến trình. Client khởi tạo yêu cầu; server chờ phục vụ. Với P2P, peer có thể vừa nhận vừa cung cấp dữ liệu, dù hệ thống vẫn có thể dùng thành phần hỗ trợ tập trung.

Trước khi chọn TCP/UDP, hỏi: có chấp nhận mất dữ liệu không, cần throughput tối thiểu không, nhạy độ trễ đến đâu, cần bảo mật gì? File cần đủ byte; thoại trực tiếp nhạy độ trễ và có thể chịu một phần mất dữ liệu. **TCP/UDP cơ bản không cam kết deadline**. UDP tự nó không đảm bảo tin cậy; ứng dụng vẫn có thể bổ sung, như QUIC xây trên UDP.

Socket là giao diện ứng dụng dùng để gửi/nhận. IP chỉ giúp tìm địa chỉ mạng; port giúp giao dữ liệu đến dịch vụ/socket. Server TCP có thể có nhiều kết nối cùng cổng 80 nhờ khác bộ 4 `(src IP, src port, dst IP, dst port)`.

### 3.2 HTTP: đếm kết nối trước, đếm RTT sau

Với bài tập HTTP không mã hóa: bỏ qua DNS, xử lý và hàng đợi; request nhỏ; các đối tượng tải tuần tự; RTT không đổi.

| Cách tải | Chi phí RTT trong mô hình đơn giản |
| :--- | :--- |
| Non-persistent, TCP mới mỗi object | Mỗi object: 1 RTT bắt tay + 1 RTT request/bit đầu response, rồi thời gian truyền |
| Persistent, không pipelining | 1 RTT bắt tay một lần; sau đó khoảng 1 RTT/object, rồi thời gian truyền |
| Persistent có pipelining | Nhiều request có thể cùng đang chờ; phải xét khi nào biết URL và khi nào gửi được request |

**Ví dụ:** một HTML tham chiếu 3 ảnh, mỗi object rất nhỏ so với RTT.

- Non-persistent tuần tự: `4×2 RTT = 8 RTT`.
- Persistent không pipelining: `1 RTT bắt tay + 4 RTT request = 5 RTT`.
- Persistent có pipelining: `1 RTT bắt tay + 1 RTT lấy HTML + 1 RTT cho nhóm ảnh = 3 RTT`, trong giả thiết truyền các object là không đáng kể.

Trình duyệt chỉ biết các URL ảnh sau khi nhận/phân tích HTML. HTTPS còn có chi phí thiết lập bảo mật tùy giao thức; tải song song cũng thay đổi bài toán. Không áp dụng 8/5/3 RTT ngoài những giả thiết trên.

HTTP/1.x request gồm request line, header, dòng trống và body nếu có. Ví dụ `GET /index.html HTTP/1.1` cùng header `Host: www.example.com`. Response có status line như `HTTP/1.1 200 OK`. Nhớ nhóm mã: 2xx thành công, 3xx chuyển hướng/điều kiện cache, 4xx lỗi phía yêu cầu, 5xx lỗi phía server.

**Cookie và cache giải quyết hai vấn đề khác nhau:** cookie hỗ trợ nhận diện/trạng thái ứng dụng; cache tái sử dụng nội dung. Cache fresh có thể phục vụ ngay; khi cần xác thực lại, conditional GET có thể nhận 304 với body rỗng hoặc 200 kèm nội dung mới. HTTP stateless vẫn cho phép ứng dụng có session. [Ngữ nghĩa HTTP](https://www.rfc-editor.org/rfc/rfc9110.html).

HTTP/2 ghép kênh nhiều stream trên TCP, nhưng mất byte TCP vẫn có thể chặn mọi stream. HTTP/3 dùng QUIC để giảm phụ thuộc giữa stream khi mất dữ liệu; trong một stream vẫn phải giữ thứ tự, và không phải mọi lần kết nối đều có 0-RTT. [HTTP/3](https://www.rfc-editor.org/rfc/rfc9114.html).

### 3.3 Mail: gửi và đọc là hai đường việc

```text
Người gửi → mail server gửi → mail server nhận → người nhận đọc
            SMTP giữa các server              IMAP/POP3 hoặc webmail
```

SMTP là push; IMAP/POP3 truy xuất hộp thư. Webmail dùng HTTP giữa trình duyệt và ứng dụng webmail; server mail vẫn có thể dùng SMTP để chuyển thư. Nhớ cổng cơ bản: SMTP server-to-server 25, POP3 110, IMAP 143; submission từ ứng dụng thường dùng 587. MIME biểu diễn tệp đính kèm và nội dung không thuần ASCII trong thư.

### 3.4 DNS: hỏi đúng người, lưu kết quả có hạn

Mô hình khi không có cache thích hợp:

```text
Host --hỏi đệ quy--> Local resolver
                       |--hỏi lặp--> Root: giới thiệu TLD
                       |--hỏi lặp--> TLD: giới thiệu authoritative
                       |--hỏi------> Authoritative: trả bản ghi cần tìm
Host <--kết quả------ Local resolver lưu cache theo TTL
```

Không phải truy vấn nào cũng đi đủ các bước; cache có thể chứa kết quả cuối hoặc thông tin giới thiệu. TTL là thời gian được cache bản ghi, không phải số router tối đa của gói IP. A chứa IPv4, AAAA chứa IPv6, CNAME chứa tên canonical, NS chỉ máy chủ có thẩm quyền, MX chỉ mail exchanger. DNS cổ điển dùng cả UDP/TCP cổng 53. [DNS over TCP](https://www.rfc-editor.org/rfc/rfc7766.html).

### 3.5 P2P: vì sao thêm người có thể thêm năng lực?

Giả sử N peer tải cùng file F bit, server upload u_s bit/s, peer i upload u_i bit/s, tốc độ download nhỏ nhất là d_min bit/s. Mô hình bỏ qua overhead và các giới hạn mạng khác.

```text
D_CS  ≥ max(NF/u_s, F/d_min)
D_P2P ≥ max(F/u_s, F/d_min, NF/(u_s + Σu_i))
```

Server của client-server phải phát N bản sao. Trong P2P, server ít nhất phải đưa một bản sao vào hệ thống, mỗi peer vẫn phải tải đủ một file, và tổng upload của tất cả nguồn phải đủ phát NF bit. Đây là **các cận dưới**; thời gian thực có thể lớn hơn.

**Ví dụ:** N=10, F=100 Mbit, u_s=10 Mbps, d_min=10 Mbps, mỗi peer upload 1 Mbps. Client-server có cận dưới `max(100,10)=100 s`; P2P có cận dưới `max(10,10,1000/20)=50 s`. Churn và phân bố chunk có thể làm kết quả thực chậm hơn.

BitTorrent chia file thành chunk. Rarest-first chọn mảnh hiếm để tăng tính sẵn có; tit-for-tat ưu tiên người đang đóng góp; optimistic unchoking giúp thử đối tác mới. Không nhầm chọn **mảnh nào tải** với chọn **peer nào gửi cho**.

### 3.6 Bổ sung: video/CDN và socket programming

DASH cho client chọn mức bitrate của từng đoạn video; buffer hấp thụ dao động mạng. CDN phân phối bản sao nội dung qua nhiều cụm, giảm tải origin và có thể giảm độ trễ. Video theo yêu cầu có thể dùng HTTP/TCP; “streaming” không tự xác định giao thức giao vận.

TCP server: `socket → bind → listen → accept → recv/send → close`; client: `socket → connect → send/recv → close`. `accept` trả socket kết nối, socket lắng nghe vẫn phục vụ client mới. TCP không giữ ranh giới thông điệp: gửi hai lần không bảo đảm nhận hai lần tương ứng; ứng dụng cần độ dài, dấu phân cách hoặc framing.

UDP thường dùng `socket → bind` ở server và `sendto/recvfrom` để trao đổi datagram. Không có bắt tay TCP; ranh giới datagram được giữ, nhưng delivery và thứ tự không được UDP đảm bảo.

## 4. Chương 3 — Xây truyền tin tin cậy từ kênh không tin cậy

### 4.1 Nhớ rdt bằng vấn đề mới và cơ chế mới

| Phiên bản | Kênh/vấn đề đang xét | Cơ chế và giới hạn |
| :--- | :--- | :--- |
| rdt 1.0 | Không lỗi, không mất | Gửi và giao dữ liệu, chưa cần phục hồi |
| rdt 2.0 | Data có thể lỗi bit | Checksum + ACK/NAK; chưa giải quyết ACK/NAK lỗi |
| rdt 2.1 | ACK/NAK cũng có thể lỗi | Sequence 0/1 nhận diện bản truyền lại, tránh giao trùng |
| rdt 2.2 | Muốn bỏ NAK | ACK mang số gói nhận đúng cuối cùng; ACK sai mong đợi làm sender gửi lại |
| rdt 3.0 | Có thể mất data hoặc ACK | Timer + retransmission; vẫn cần sequence number để xử lý trùng |

**Ví dụ mất ACK:** receiver nhận gói 0 và giao dữ liệu một lần; ACK 0 mất. Sender timeout rồi gửi lại 0. Receiver đang chờ 1 nên nhận ra 0 trùng, không giao lại cho ứng dụng và gửi lại ACK 0. **Timer giải quyết không có phản hồi; sequence number giải quyết nhận trùng**.

### 4.2 Checksum: phát hiện lỗi, không sửa lỗi

Ví dụ hai từ 16-bit `0x1234` và `0xEDCB`: tổng bù 1 là `0xFFFF`; checksum bên gửi là `0x0000`. Bên nhận cộng cả ba từ được `0xFFFF`, tức kiểm tra đạt. Với `0xFFFF + 0x0001`, tổng thô `0x10000` phải cuộn carry thành `0x0001`, không bỏ carry để lấy `0x0000`.

Kết quả đạt chỉ có nghĩa **chưa phát hiện lỗi**: một số thay đổi bit có thể bù nhau. Trong tính checksum UDP/TCP thực, phạm vi tính còn có pseudo-header; bài rút gọn có thể chỉ cho các từ cần cộng. [Checksum](https://www.rfc-editor.org/rfc/rfc1071.html).

### 4.3 Stop-and-wait và pipelining

Stop-and-wait chỉ có một gói chưa ACK. Bỏ qua thời gian phát ACK và lỗi: `U = (L/R)/(RTT + L/R)`. Với L/R = 1 ms, RTT = 99 ms: **U = 1%**. Đường truyền nhanh nhưng phần lớn thời gian chờ.

Pipelining cho phép nhiều gói chưa ACK: `U ≈ min(1, N×(L/R)/(RTT+L/R))` trong cùng mô hình, cùng kích thước gói. N=10 cho khoảng 10%. Công thức này chưa xét mất gói, congestion hay receiver chậm.

| Đặc điểm | GBN cơ bản | SR cơ bản |
| :--- | :--- | :--- |
| ACK | Lũy tích theo số gói | Riêng từng gói |
| Gói đến sai thứ tự | Loại bỏ | Buffer nếu trong cửa sổ nhận |
| Timer | Một cho gói chưa ACK cũ nhất | Mỗi gói chưa ACK có timer logic riêng |
| Timeout | Gửi lại từ base đến hết các gói đã gửi chưa ACK | Gửi lại gói bị timeout |
| k bit sequence, hai phía dùng cửa sổ chuẩn | N ≤ 2^k−1 | N ≤ 2^(k−1) khi hai cửa sổ bằng nhau |

**Ví dụ:** đã gửi gói 0,1,2,3; 1 mất, 0 đến đúng và ACK không mất. GBN bỏ 2,3 và tiếp tục ACK 0; timeout gói 1 thì sender gửi lại 1,2,3. SR giữ 2,3, ACK riêng từng gói; timeout chỉ gửi lại 1, sau đó giao chuỗi liên tục cho ứng dụng. Không gán quy tắc “3 duplicate ACK” của TCP cho GBN/SR cơ bản.

### 4.4 TCP: đánh số byte, ACK byte đang chờ

Giả sử receiver đang chờ 1000, nhận segment `Seq=1000`, payload 500 byte: dữ liệu gồm byte 1000…1499; ACK tiếp theo là **1500**. Nếu segment `Seq=2000` đến trong khi còn thiếu 1500…1999, cumulative ACK vẫn là **1500**. Nếu giữ dữ liệu sai thứ tự và sau đó lấp đủ khoảng trống, ACK có thể nhảy qua cả phần đã buffer.

SYN và FIN mỗi cờ tiêu thụ một số thứ tự; ACK thuần không tiêu thụ. TCP là byte stream, không giữ “mỗi lần send = một lần recv”. MSS chỉ đếm payload TCP, khác MTU; header TCP tối thiểu 20 byte, UDP 8 byte.

**Bắt tay với x=100, y=500:**

```text
Client → Server: SYN      Seq=100
Server → Client: SYN, ACK Seq=500, Ack=101
Client → Server: ACK      Seq=101, Ack=501
```

Đóng kết nối là đóng từng chiều; thường vẽ FIN/ACK/FIN/ACK nhưng có thể gộp ACK+FIN. TIME_WAIT giữ trạng thái để xử lý FIN truyền lại và hạn chế segment cũ lẫn kết nối mới. [Đặc tả TCP](https://www.rfc-editor.org/rfc/rfc9293.html).

### 4.5 Timeout và truyền lại nhanh

Mô hình giáo trình: RTT trung bình trơn dùng α=0,125; độ lệch trơn dùng β=0,25; `TimeoutInterval = EstimatedRTT + 4×DevRTT`. Segment truyền lại gây nhập nhằng mẫu RTT nên thường không dùng để lấy mẫu trong mô hình không timestamp.

**Bài tính theo quy tắc RFC 6298:** EstimatedRTT cũ=100 ms, DevRTT cũ=10 ms, SampleRTT mới=120 ms. Tính DevRTT bằng RTT ước lượng **cũ**: `0,75×10 + 0,25×|120−100| = 12,5 ms`; RTT mới=`0,875×100 + 0,125×120 = 102,5 ms`. Công thức đơn giản cho `152,5 ms`, nhưng đây chưa phải RTO cuối theo đầy đủ giới hạn của RFC. Nếu slide dùng quy ước tính DevRTT sau khi cập nhật EstimatedRTT, phải theo đúng quy ước đề bài, không trộn hai cách. [RTO, mục 2](https://www.rfc-editor.org/rfc/rfc6298.html#section-2).

Trong mô hình TCP cổ điển, 3 duplicate ACK gợi ý dữ liệu phía sau đã đến nhưng còn lỗ hổng, kích hoạt fast retransmit. Đó là **ba ACK lặp thêm**, không phải tổng cộng ba ACK kể cả ACK đầu tiên.

### 4.6 Flow control và congestion control: hai giới hạn cùng tồn tại

| | Flow control | Congestion control |
| :--- | :--- | :--- |
| Bảo vệ | Buffer của receiver | Mạng và hàng đợi router |
| Đại lượng | rwnd do receiver quảng bá | cwnd do sender điều chỉnh |
| Dấu hiệu | Ứng dụng đọc chậm, buffer gần đầy | Mất gói, ACK/RTT hoặc tín hiệu tắc nghẽn tùy thuật toán |

Mô hình cơ bản: `FlightSize ≤ min(rwnd,cwnd)`. Nếu rwnd=12.000 byte, cwnd=8.000 byte, đang có 3.000 byte chưa ACK: còn gửi thêm tối đa **5.000 byte** theo hai giới hạn này. Đây không phải tốc độ 5.000 byte/s.

**TCP cổ điển, phục vụ bài tập đường cong cwnd:**

- Slow start: tăng xấp xỉ gấp đôi mỗi RTT nếu mỗi segment được ACK riêng và có đủ dữ liệu; ví dụ đề cho bắt đầu 1 MSS: 1→2→4→8. Không mặc định mọi triển khai bắt đầu 1 MSS.
- Congestion avoidance: tăng khoảng 1 MSS/RTT, tạo đoạn tăng tuyến tính.
- Timeout: trong mô hình Tahoe/Reno cổ điển, giảm về 1 MSS và slow start; đặt lại ssthresh dựa trên lượng dữ liệu đang bay.
- Ba duplicate ACK: Tahoe về slow start; Reno dùng fast retransmit/fast recovery. Với mô hình cơ bản, Reno tạm tăng cửa sổ trong recovery rồi về ssthresh khi ACK mới xác nhận dữ liệu phục hồi.

Khi làm bài, ghi biến thể TCP, cwnd ban đầu, ssthresh và sự kiện mất trước khi vẽ. RFC 5681 dùng `max(FlightSize/2, 2 MSS)` cho ngưỡng khi xử lý mất; bài giảng thường xấp xỉ FlightSize bằng cwnd. [Congestion control](https://www.rfc-editor.org/rfc/rfc5681.html). CUBIC, ECN và fairness cần bổ sung riêng nếu có trong slide; không suy ra hành vi mọi TCP từ Reno.

## 5. Tự kiểm tra trước khi xem đáp án

Đáp án của 16 câu tình huống trên web nằm trong các mục tương ứng ở trên. Tự làm thêm các câu sau để kiểm tra khả năng chuyển tình huống:

| Câu hỏi | Đáp án ngắn để đối chiếu sau khi làm |
| :--- | :--- |
| Gói 1000 byte, R=2 Mbps: transmission? | 8000/(2×10⁶) = 4 ms |
| Tuyến dài gấp đôi, L/R không đổi: trễ nào tăng? | Propagation, nếu tốc độ tín hiệu không đổi |
| k=3 bit: cửa sổ tối đa GBN và SR bằng bao nhiêu? | GBN 7; SR 4 trong mô hình chuẩn nêu trên |
| TCP ACK 535 xác nhận đến byte nào? | Byte 534, đang chờ 535 trong dòng liên tục |
| rwnd=4000, cwnd=10000, FlightSize=3000: gửi thêm? | Tối đa 1000 byte theo hai cửa sổ |
| ACK của data mất: vì sao receiver không giao bản truyền lại lần hai? | Sequence number phát hiện trùng |
| HTTP 304 có gửi lại toàn bộ ảnh không? | Không có body đối tượng; dùng bản đã cache |
| DNS cache hit có phải luôn hỏi root không? | Không; có thể trả từ cache hợp lệ |
| HTTP/3 dùng UDP thì có nghĩa dữ liệu không tin cậy? | Không; QUIC bổ sung truyền tin cậy và kiểm soát cần thiết |
| Reno thấy ba duplicate ACK có luôn về 1 MSS không? | Không trong mô hình Reno có fast recovery; phân biệt timeout |

Khi trả lời sai, ghi **điều kiện mình bỏ sót** hoặc **bước suy luận sai**, rồi tự làm lại với số khác. Mục tiêu là giải thích được cơ chế và áp dụng được, không chỉ nhận ra câu chữ quen thuộc.
