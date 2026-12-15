# Sổ tay định nghĩa Mạng máy tính — Chương 1–3

> Phạm vi tham chiếu: chương 1–3 của Kurose & Ross. Chưa có slide gốc của lớp để xác nhận độ khớp từng bài.
> Đọc [hướng dẫn học và bài tập](STUDY_GUIDE_CH1_CH3.md) trước, dùng bảng này để tra cứu và ôn lại.
> Xem [đánh giá bản soạn ban đầu](REVIEW_AGY_CH1_CH3.md) để biết lỗi đã sửa, phần bổ sung và giới hạn đối chiếu.

Dữ liệu gốc: `docs/definitions.json`. Chạy `python3 scripts/sync_definitions.py` sau khi sửa dữ liệu.

## CHƯƠNG 1: TỔNG QUAN MẠNG & MÔ HÌNH PHÂN TẦNG

### 1.1 Biên mạng & Môi trường truyền dẫn (Network Edge & Physical Media)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Host / End System | Thiết bị đầu cuối | Thiết bị tính toán kết nối vào mạng để chạy các ứng dụng mạng của người dùng. | Máy tính, điện thoại, máy chủ, camera IoT, smart TV. |
| Client | Máy khách | Tiến trình khởi tạo yêu cầu dịch vụ trong một lần giao tiếp; thiết bị chạy tiến trình đó thường được gọi là máy khách. | Ví dụ: trình duyệt gửi HTTP request. Client/server mô tả vai trò; một host có thể chạy cả hai. |
| Server | Máy chủ | Tiến trình chờ và phục vụ yêu cầu từ client; thiết bị chạy dịch vụ đó thường được gọi là máy chủ. | Ví dụ: web server nhận HTTP request và trả response. |
| Network Edge | Biên mạng | Vùng biên của mạng Internet chứa các thiết bị đầu cuối (hosts) và các ứng dụng mạng. | Nơi phát sinh và tiếp nhận dữ liệu cuối cùng. |
| Access Network | Mạng truy cập | Hạ tầng mạng vật lý kết nối trực tiếp thiết bị đầu cuối tới bộ định tuyến biên (edge router) đầu tiên. | DSL cáp đồng, Cable mạng truyền hình cáp, FTTH cáp quang, Wi-Fi, 4G/5G. |
| Edge Router | Bộ định tuyến biên | Bộ định tuyến ở ranh giới của một mạng; trong mô hình mạng truy cập, đó là router đầu tiên trên đường từ host vào mạng lõi. | Phân biệt router gia đình với router biên ISP; không mặc định chúng là cùng một thiết bị. |
| Guided Media | Môi trường có định hướng | Môi trường truyền dẫn trong đó tín hiệu được dẫn dọc theo đường vật lý như dây đồng hoặc sợi quang. | Dây đồng truyền tín hiệu điện; sợi quang truyền ánh sáng. Không phải môi trường có định hướng nào cũng dẫn điện. |
| Unguided Media | Môi trường không định hướng | Tín hiệu điện từ lan truyền tự do trong không gian hoặc khí quyển. | Sóng vô tuyến (Radio): Wi-Fi, 4G/5G, vệ tinh, Bluetooth. |
| Transmission Rate (R) / Bandwidth | Tốc độ truyền / Băng thông | Số lượng bit dữ liệu có thể đẩy vào đường truyền vật lý trong một đơn vị thời gian (bit/giây). | Đơn vị: bps, Mbps, Gbps (1  Gbps = 10^9  bps). |

### 1.2 Lõi mạng & Cơ chế chuyển mạch (Network Core & Switching)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Network Core | Lõi mạng | Mạng lưới các thiết bị chuyển mạch (routers, switches) và đường truyền liên kết đan xen nhau để truyền dữ liệu giữa các biên mạng. | Hoạt động chủ yếu theo cơ chế chuyển mạch gói (Packet Switching). |
| Packet | Gói tin | Khối dữ liệu nhị phân đã được cắt nhỏ từ thông điệp gốc, kèm theo thông tin điều khiển (header) để định tuyến trên mạng. | Chứa địa chỉ IP nguồn và địa chỉ IP đích. |
| Packet Switching | Chuyển mạch gói | Cơ chế chia dữ liệu thành các gói tin rời rạc và chia sẻ động tài nguyên đường truyền; mỗi router chuyển tiếp từng gói độc lập. | Chia sẻ thống kê phù hợp lưu lượng ngắt quãng; khi tải cao có thể xuất hiện hàng đợi và mất gói. Không luôn nhanh hơn chuyển mạch kênh. |
| Store-and-Forward | Lưu và chuyển tiếp | Cơ chế router phải nhận toàn bộ các bit của gói tin vào bộ nhớ đệm trước khi bắt đầu phát bit đầu tiên lên liên kết kế tiếp. | Trễ truyền tại 1 nút: d_trans = L/R. |
| Circuit Switching | Chuyển mạch kênh | Cơ chế cấp phát tài nguyên đường truyền riêng biệt (dedicated circuit) dành riêng cố định cho một phiên liên lạc từ đầu đến cuối. | Tài nguyên đã dành riêng cho phiên được chấp nhận; khi hết tài nguyên, yêu cầu thiết lập mới có thể bị từ chối. Kênh nhàn rỗi vẫn chiếm phần tài nguyên đó. |
| FDM (Frequency-Division Multiplexing) | Ghép kênh phân chia theo tần số | Kênh truyền được chia thành nhiều dải tần số cố định riêng biệt cho từng người dùng. | Mỗi cuộc gọi dùng một dải tần số riêng suốt cuộc gọi (như đài radio). |
| TDM (Time-Division Multiplexing) | Ghép kênh phân chia theo thời gian | Kênh truyền chia thời gian thành các khung tuần hoàn, mỗi khung chia thành các khe thời gian (time slot) cấp riêng cho một phiên. | Mỗi phiên chỉ được phát trong đúng khe thời gian được chỉ định. |
| Routing | Định tuyến | Quá trình mang tính toàn cục (Global) nhằm xác định lộ trình tốt nhất mà gói tin đi từ nguồn đến đích thông qua các thuật toán định tuyến. | Routing algorithm tạo ra bảng chuyển tiếp (Forwarding Table). |
| Forwarding | Chuyển tiếp | Hành động mang tính cục bộ (Local) tại một router: chuyển gói tin từ cổng vào (input link) sang cổng ra phù hợp (output link). | Tra cứu địa chỉ đích trong bảng chuyển tiếp (Forwarding table lookup). |
| ISP (Internet Service Provider) | Nhà cung cấp dịch vụ Internet | Tổ chức/doanh nghiệp cung cấp đường truyền và dịch vụ truy cập mạng cho khách hàng. | Viettel, VNPT, FPT, Comcast. |
| Tier-1 ISP | ISP Cấp 1 | Mạng có thể tiếp cận toàn Internet qua khách hàng và các thỏa thuận peering, không phải mua IP transit từ nhà cung cấp khác. | Không nên định nghĩa chỉ bằng quy mô hay học thuộc danh sách doanh nghiệp. |
| IXP (Internet Exchange Point) | Điểm trao đổi Internet | Điểm vật lý nơi nhiều ISP và mạng nội dung (CDN) kết nối trực tiếp để trao đổi lưu lượng miễn phí hoặc giá rẻ (Peering). | IXP tạo hạ tầng kết nối; điều kiện trao đổi lưu lượng và chi phí phụ thuộc thỏa thuận giữa các mạng. |

### 1.3 Hiệu năng: Độ trễ, Mất gói & Thông lượng (Performance Metrics)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Total Nodal Delay (d_nodal) | Tổng trễ tại nút | Toàn bộ thời gian một gói tin phải trải qua tại một nút mạng (router). | d_nodal = d_proc + d_queue + d_trans + d_prop. |
| Processing Delay (d_proc) | Trễ xử lý | Thời gian router kiểm tra lỗi bit (checksum) và tra bảng định tuyến để tìm cổng ra. | Thường rất nhỏ (cỡ micro-giây, μ s). |
| Queueing Delay (d_queue) | Trễ hàng đợi | Thời gian gói tin phải nằm chờ trong bộ đệm (buffer) trước khi được đưa lên đường truyền. | Phụ thuộc vào mật độ tải: Tỉ số cường độ giao thông I = (L × a)/(R) (I → 1: trễ tăng vọt). |
| Transmission Delay (d_trans) | Trễ truyền | Thời gian cần thiết để đẩy tất cả các bit của gói tin có độ dài L lên đường truyền có tốc độ R. | **d_trans = (L)/(R)** (L: kích thước gói theo bit, R: tốc độ truyền bps). |
| ↳ Tự kiểm tra | | Gói 1500 byte qua đường 10 Mbps mất bao lâu để đẩy hết bit? Tăng khoảng cách có đổi giá trị này không? | 1500 byte = 12.000 bit; L/R = 12.000/10⁷ s = 1,2 ms. Tăng khoảng cách không đổi L/R nếu L và R giữ nguyên. |
| Propagation Delay (d_prop) | Trễ lan truyền | Thời gian một bit tín hiệu điện từ di chuyển trên đường truyền vật lý có độ dài d với vận tốc ánh sáng/vật lý s. | **d_prop = (d)/(s)** (s ≈ 2 × 10^8  m/s trong cáp). |
| ↳ Tự kiểm tra | | Cáp dài 1000 km, tốc độ tín hiệu 2×10⁸ m/s: một bit mất bao lâu để đi hết cáp? | 1000 km = 10⁶ m; d/s = 10⁶/(2×10⁸) = 0,005 s = 5 ms. |
| Packet Loss | Mất gói tin | Gói không đến đích; trong mô hình hàng đợi chương 1, nguyên nhân điển hình là bộ đệm router đầy nên gói mới bị loại. | TCP có cơ chế phục hồi mất dữ liệu; UDP tự nó không truyền lại, nhưng ứng dụng trên UDP có thể làm việc đó. |
| Throughput | Thông lượng | Tốc độ truyền tải dữ liệu thực tế thành công giữa bên gửi và bên nhận trên một đơn vị thời gian (bps). | Thông lượng tức thời (Instantaneous) & Thông lượng trung bình (Average). |
| Bottleneck Link | Liên kết thắt cổ chai | Liên kết mạng trên lộ trình từ nguồn đến đích có tốc độ truyền dẫn R nhỏ nhất, quyết định thông lượng tối đa của toàn tuyến. | Với một luồng, bỏ qua overhead và lưu lượng cạnh tranh: throughput ≈ min(R₁, …, Rₙ). Nếu liên kết dùng chung, phải xét phần tốc độ luồng thực nhận. |
| Traffic Intensity | Cường độ lưu lượng | Tỷ số I = La/R, với a là tốc độ gói đến trung bình (gói/s), L là số bit/gói, R là bit/s. | I không có đơn vị. I gần 1 dễ gây trễ lớn; I < 1 vẫn có thể mất gói do lưu lượng dồn cục và bộ đệm hữu hạn. |
| End-to-End Delay | Trễ đầu cuối | Tổng trễ xử lý, hàng đợi, truyền và lan truyền dọc toàn bộ tuyến. | Một gói qua N liên kết cùng tốc độ R: d = N×L/R + tổng d_prop nếu bỏ qua xử lý/hàng đợi. N liên kết tương ứng N−1 router trung gian. |
| Traceroute | Theo dõi tuyến | Công cụ dùng các probe với TTL/hop limit tăng dần để suy ra các chặng router và đo RTT tới từng chặng. | RTT của traceroute là khứ hồi tới chặng đó; không được coi là độ trễ một chiều của riêng liên kết vừa đi qua. |

### 1.4 Kiến trúc phân tầng & Đóng gói (Layering & Encapsulation)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Protocol | Giao thức | Tập hợp các quy tắc chuẩn xác định dạng, cú pháp, ý nghĩa và thứ tự trao đổi thông điệp giữa các thực thể mạng, cùng hành vi khi gửi/nhận. | Ví dụ: HTTP, TCP, IP, Ethernet. |
| Protocol Stack | Chồng giao thức | Cấu trúc phân cấp nhiều tầng chức năng độc lập; mỗi tầng cung cấp dịch vụ cho tầng bên trên và dựa vào dịch vụ tầng dưới. | Dễ bảo trì, mở rộng và chuẩn hóa module. |
| Internet Protocol Stack | Chồng giao thức Internet | Mô hình Internet 5 tầng dùng trong giáo trình: Application, Transport, Network, Link, Physical. | Một số tài liệu gộp Link và Physical thành một tầng truy cập mạng, tạo mô hình TCP/IP 4 tầng. |
| Application Layer | Tầng ứng dụng | Tầng trên cùng, nơi chạy các ứng dụng mạng và giao thức hỗ trợ người dùng trao đổi dữ liệu. | Giao thức: HTTP, SMTP, DNS, FTP. Đơn vị dữ liệu: **Message**. |
| Transport Layer | Tầng giao vận | Cung cấp dịch vụ truyền thông logic trực tiếp giữa các tiến trình (process-to-process) chạy trên các host khác nhau. | Giao thức: TCP, UDP. Đơn vị dữ liệu: **Segment**. |
| Network Layer | Tầng mạng | Cung cấp truyền thông logic host-to-host và chuyển tiếp datagram qua các router theo mô hình best-effort của IP. | IP không đảm bảo giao đến, đúng thứ tự hay độ trễ. Đơn vị dữ liệu trong giáo trình: Datagram. |
| Link Layer | Tầng liên kết dữ liệu | Chuyển giao dữ liệu giữa hai nút mạng kế cận nhau được nối trực tiếp bởi một liên kết vật lý (node-to-node). | Giao thức: Ethernet, 802.11 (Wi-Fi), PPP. Đơn vị dữ liệu: **Frame**. |
| Physical Layer | Tầng vật lý | Chịu trách nhiệm di chuyển từng bit nhị phân cụ thể (0 hoặc 1) qua môi trường truyền dẫn vật lý dưới dạng tín hiệu điện, quang hoặc sóng. | Điện áp, đầu nối, bước sóng, cáp mạng. Đơn vị dữ liệu: **Bit**. |
| OSI Reference Model | Mô hình tham chiếu OSI | Mô hình 7 tầng chuẩn lý thuyết của ISO, có thêm tầng **Presentation** (Biểu diễn: nén, mã hóa) và **Session** (Phiên: đồng bộ, kiểm soát phiên). | Internet gộp 2 tầng này vào tầng Application. |
| Encapsulation | Sự đóng gói | Quá trình đi từ trên xuống dưới ở bên gửi: mỗi tầng thêm tiêu đề thông tin điều khiển (Header) của mình vào dữ liệu nhận từ tầng trên. | Message → TCP segment / UDP datagram → IP datagram → frame → bit. Tầng liên kết có thể thêm cả trailer; không phải tầng nào cũng chỉ thêm header. |
| Decapsulation | Sự mở gói | Quá trình đi từ dưới lên trên ở bên nhận: mỗi tầng bóc tách và xử lý Header của mình, rồi chuyển phần Payload lên tầng trên. | Xảy ra tại host nhận hoặc router (đến tầng Network). |

### 1.5 An toàn mạng cơ bản (Basic Network Security)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Malware | Mã độc | Phần mềm độc hại được kẻ tấn công cài vào thiết bị người dùng để phá hoại, đánh cắp thông tin hoặc chiếm quyền điều khiển. | Virus (cần người dùng kích hoạt), Worm (tự lây lan qua mạng). |
| Botnet | Mạng máy tính ma | Mạng lưới các thiết bị bị lây nhiễm mã độc và bị kẻ tấn công (Botmaster) điều khiển từ xa đồng loạt. | Dùng để phát tán thư rác hoặc tấn công DDoS. |
| DoS (Denial of Service) | Tấn công từ chối dịch vụ | Hành vi làm tê liệt một máy chủ hoặc mạng bằng cách làm cạn kiệt tài nguyên (băng thông, CPU, RAM) để người dùng hợp lệ không thể truy cập. | Làm ngập lụt băng thông (bandwidth flooding) hoặc kết nối. |
| DDoS (Distributed DoS) | Tấn công từ chối dịch vụ phân tán | Tấn công DoS được thực hiện đồng thời từ hàng nghìn, hàng triệu thiết bị phân tán (thường từ Botnet) nhắm vào một mục tiêu. | Rất khó ngăn chặn vì lưu lượng đến từ vô số địa chỉ IP khác nhau. |
| Packet Sniffing | Bắt trộm gói tin | Kẻ tấn công đặt giao diện mạng ở chế độ nhận toàn bộ (promiscuous mode) trên môi trường truyền chia sẻ để đọc lén nội dung gói tin. | Công cụ phổ biến: Wireshark; phòng chống bằng mã hóa (HTTPS, TLS). |
| IP Spoofing | Giả mạo địa chỉ IP | Kẻ tấn công tạo và gửi gói tin với địa chỉ IP nguồn giả mạo nhằm mạo danh một thiết bị hoặc người dùng đáng tin cậy. | Phòng chống bằng xác thực nguồn (Authentication) và tường lửa. |

## CHƯƠNG 2: TẦNG ỨNG DỤNG (APPLICATION LAYER)

### 2.1 Nguyên lý Tầng Ứng dụng & Socket

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Client-Server Architecture | Kiến trúc Khách - Chủ | Mô hình trong đó máy chủ (Server) luôn bật với địa chỉ IP cố định để phục vụ các yêu cầu từ nhiều máy khách (Client) kết nối ngắt quãng. | Web (HTTP), Email (SMTP/IMAP), DNS. Không có giao tiếp trực tiếp giữa các client. |
| P2P Architecture (Peer-to-Peer) | Kiến trúc Ngang hàng | Mô hình không cần máy chủ trung tâm cố định; các thiết bị đầu cuối (Peers) giao tiếp và chia sẻ tài nguyên trực tiếp với nhau. | BitTorrent, Skype thế hệ đầu, mạng Blockchain. Có tính tự mở rộng (Self-scalability). |
| Process | Tiến trình | Một chương trình đang thực thi bên trong một hệ điều hành trên một máy tính. | Các tiến trình trên 2 host khác nhau giao tiếp bằng cách trao đổi thông điệp qua mạng. |
| Socket | Socket (Cửa sổ giao tiếp) | Giao diện phần mềm (API) giữa tiến trình ứng dụng ở tầng Application và chồng giao thức mạng ở tầng Transport bên dưới. | Ví như cánh cửa: tiến trình đẩy thông điệp ra cửa và đón nhận thông điệp từ cửa vào. |
| Port Number | Số hiệu cổng | Số nguyên 16-bit dùng cùng địa chỉ IP và giao thức giao vận để phân phối dữ liệu tới socket/dịch vụ trên host. | Không định danh duy nhất một tiến trình: nhiều kết nối TCP có thể dùng chung cổng server 80, phân biệt bằng bộ 4 thông số. |
| Process Addressing | Định danh tiến trình | Cặp thông tin gồm **Địa chỉ IP** (xác định host) + **Số hiệu cổng** (xác định socket của tiến trình trên host đó). | Ví dụ: `192.168.1.10:80`. |
| Data Loss Tolerance | Độ chấp nhận mất dữ liệu | Mức độ ứng dụng có thể chịu đựng được việc mất mát gói tin trong quá trình truyền. | Ứng dụng truyền file, văn bản: Không chấp nhận (Loss-intolerant); Âm thanh/video: Chấp nhận mất một phần (Loss-tolerant). |
| Application Service Requirements | Yêu cầu dịch vụ của ứng dụng | Ứng dụng lựa chọn dịch vụ giao vận dựa trên độ tin cậy, throughput, thời gian và bảo mật. | Truyền file cần đủ dữ liệu; thoại tương tác nhạy độ trễ. TCP/UDP cơ bản không bảo đảm deadline; TLS bổ sung bảo mật cho ứng dụng dùng TCP. |

### 2.2 Web & Giao thức HTTP

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| HTTP (HyperText Transfer Protocol) | Giao thức truyền siêu văn bản | Giao thức tầng ứng dụng của Web theo mô hình request/response. HTTP/1.1 và HTTP/2 dùng TCP; HTTP/3 dùng QUIC trên UDP. | HTTP phi trạng thái ở mức ngữ nghĩa yêu cầu; ứng dụng vẫn có thể duy trì phiên bằng cookie và dữ liệu phía server. |
| Stateless Protocol | Giao thức phi trạng thái | Giao thức cho phép hiểu một yêu cầu độc lập mà không phải dựa vào lịch sử các yêu cầu trước. | HTTP stateless không cấm server ghi log, lưu giỏ hàng hoặc quản lý session của ứng dụng. |
| Non-persistent HTTP (HTTP 1.0) | HTTP không duy trì | Mỗi kết nối TCP chỉ được mở để gửi đúng một đối tượng Web (file HTML, ảnh...) rồi lập tức đóng lại. | Mô hình bài tập: 2 RTT + L/R cho mỗi đối tượng, nếu mở TCP mới, bỏ qua DNS, TLS, xử lý và hàng đợi. HTTP/1.0 thường không duy trì mặc định. |
| ↳ Tự kiểm tra | | Một HTML và 3 ảnh, tải tuần tự, TCP mới cho mỗi object, bỏ qua transmission/DNS/TLS: cần bao nhiêu RTT? | 4 object × 2 RTT/object = 8 RTT. Mỗi object dùng 1 RTT thiết lập TCP và 1 RTT request/response, theo giả thiết đề bỏ qua thời gian truyền, DNS, TLS và tải song song. |
| Persistent HTTP (HTTP 1.1) | HTTP duy trì | Một kết nối TCP duy nhất sau khi mở sẽ được giữ mở để gửi/nhận nhiều đối tượng Web liên tiếp giữa client và server. | Sau thiết lập, một yêu cầu tuần tự thường cần khoảng RTT + thời gian truyền đối tượng. Pipelining giúp gửi nhiều request trước khi chờ; không làm RTT vật lý ngắn lại. |
| RTT (Round-Trip Time) | Thời gian khứ hồi | Khoảng thời gian cần thiết để một gói tin nhỏ di chuyển từ client đến server rồi quay ngược trở lại client. | 2  RTT cho 1 đối tượng Non-persistent: 1 RTT để bắt tay TCP + 1 RTT gửi yêu cầu HTTP và nhận dữ liệu. |
| HTTP Request Message | Thông điệp yêu cầu HTTP | Trong HTTP/1.x, request có request line, các header, dòng trống và body tùy trường hợp. | Ví dụ: GET /index.html HTTP/1.1; header Host xác định máy chủ. HTTP/2 và HTTP/3 dùng định dạng khung nhị phân. |
| HTTP Response Message | Thông điệp phản hồi HTTP | Trong HTTP/1.x, response có status line, các header, dòng trống và body tùy loại phản hồi. | Ví dụ: HTTP/1.1 200 OK. Phản hồi 304 không có body chứa đối tượng. |
| HTTP Methods | Phương thức HTTP | Động từ chỉ định hành động mà client muốn thực hiện trên tài nguyên máy chủ. | **GET** (lấy dữ liệu), **POST** (gửi dữ liệu form), **HEAD** (chỉ lấy header), **PUT** (tải lên thay thế), **DELETE** (xóa). |
| HTTP Status Codes | Mã trạng thái HTTP | Mã số 3 chữ số do server trả về trong phản hồi để chỉ định kết quả xử lý yêu cầu. | **200 OK** (thành công), **301 Moved Permanently** (chuyển hướng), **304 Not Modified** (dùng cache), **404 Not Found** (không thấy trang). |
| Cookie | Cookie | Chuỗi dữ liệu nhỏ do máy chủ tạo ra, gửi cho client lưu trong trình duyệt và được client tự động gửi lại kèm theo các yêu cầu sau. | Dùng để duy trì trạng thái phiên (session): Giỏ hàng, Đăng nhập, Gợi ý quảng cáo. |
| Web Cache (Proxy Server) | Máy chủ đệm Web | Máy chủ trung gian lưu giữ bản sao của các đối tượng web được yêu cầu gần đây để phục vụ trực tiếp cho client mà không cần gọi đến máy chủ gốc. | Giảm độ trễ cho người dùng, giảm lưu lượng trên đường truyền kết nối Internet. |
| Conditional GET | Lệnh GET có điều kiện | Cơ chế client thêm header `If-Modified-Since: <date>` vào yêu cầu GET để kiểm tra đối tượng trong bộ đệm có thay đổi hay chưa. | Nếu chưa sửa, server trả lời `304 Not Modified` (body rỗng) → tiết kiệm băng thông. |
| Head-of-Line (HOL) Blocking | Hiện tượng nghẽn đầu dòng | Hiện tượng phần tử đang chờ ở đầu hàng làm các phần tử sau phải chờ theo. | HTTP/1.1 pipelining buộc response theo thứ tự. HTTP/2 xen kẽ stream nhưng mất segment TCP vẫn có thể chặn mọi stream trên kết nối. |
| HTTP/2 | HTTP thế hệ 2 | Phiên bản HTTP chia thông điệp thành các khung nhị phân (Binary Frames) độc lập và ghép kênh (Multiplexing) trên cùng một kết nối TCP duy nhất. | Ghép kênh stream giảm chờ do thứ tự response của HTTP/1.1, nhưng vẫn chịu HOL do TCP khi mất dữ liệu. |
| HTTP/3 | HTTP thế hệ 3 | Phiên bản HTTP chạy trên nền giao thức **QUIC** (dựa trên UDP) thay vì TCP truyền thống. | Các stream QUIC độc lập giảm HOL giữa stream khi mất gói; trong cùng stream vẫn phải đảm bảo thứ tự. 0-RTT chỉ có điều kiện khi nối lại, không phải mọi kết nối. |
| ↳ Tự kiểm tra | | Mất dữ liệu của stream A có bắt mọi stream QUIC khác chờ không? Tại sao không được nói hết mọi HOL? | Mất dữ liệu stream A không buộc các stream QUIC độc lập phải chờ khôi phục byte của A như TCP. Nhưng A vẫn cần dữ liệu đúng thứ tự; QPACK và các phụ thuộc ứng dụng còn có thể gây chờ. |

### 2.3 Thư điện tử (Electronic Mail)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| User Agent (UA) | Tác tử người dùng (Mail client) | Phần mềm cho phép người dùng đọc, soạn thảo, gửi và quản lý thư điện tử. | Outlook, Apple Mail, Thunderbird, Gmail web interface. |
| Mail Server | Máy chủ thư | Hệ thống máy chủ quản lý hộp thư người dùng (Mailbox) và hàng đợi thông điệp (Message Queue) cần gửi đi. | Chuyển phát thư giữa các mail server qua giao thức SMTP. |
| SMTP (Simple Mail Transfer Protocol) | Giao thức truyền thư đơn giản | Giao thức tầng ứng dụng dùng kết nối TCP tin cậy (cổng 25) để đẩy thư từ client lên server hoặc giữa các mail server với nhau. | SMTP đẩy thư; mô hình cơ bản trong giáo trình dùng ASCII 7-bit, MIME biểu diễn nội dung khác. Port 25 chủ yếu giữa mail server; submission thường dùng 587. |
| Mail Access Protocol | Giao thức truy xuất thư | Giao thức dùng để kéo/lấy thư từ hộp thư trên mail server về thiết bị của người dùng (giao thức **Pull**). | Gồm POP3, IMAP và Webmail (HTTP). |
| POP3 (Post Office Protocol 3) | Giao thức bưu điện phiên bản 3 | Giao thức truy xuất thư đơn giản; tải thư về máy client rồi thường xóa trên server, không đồng bộ trạng thái giữa nhiều thiết bị. | Đơn giản, dùng cổng TCP 110. |
| IMAP (Internet Message Access Protocol) | Giao thức truy cập thông điệp Internet | Giao thức truy xuất thư nâng cao; lưu trữ toàn bộ thư và thư mục trên máy chủ, đồng bộ hóa trạng thái (đã đọc, thư mục) trên mọi thiết bị. | Cho phép quản lý thư từ xa trên server, dùng cổng TCP 143. |

### 2.4 Hệ thống tên miền (DNS)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| DNS (Domain Name System) | Hệ thống tên miền | Cơ sở dữ liệu phân tán và phân cấp dùng để biên dịch (phân giải) tên máy chủ dễ nhớ (hostname) thành địa chỉ IP mà máy tính sử dụng. | DNS cổ điển dùng UDP và TCP cổng 53; TCP còn phục vụ truy vấn thường, ví dụ thử lại khi phản hồi UDP bị cắt ngắn, không chỉ zone transfer. |
| Root DNS Server | Máy chủ tên miền gốc | Tầng cao nhất của cây phân cấp DNS (gồm 13 cụm địa chỉ logic trên toàn cầu), cung cấp địa chỉ IP của các máy chủ TLD tương ứng. | Điểm tựa phân giải đầu tiên khi không có cache. |
| TLD (Top-Level Domain) Server | Máy chủ tên miền cấp cao | Máy chủ quản lý các phần mở rộng tên miền như `.com`, `.org`, `.net`, `.edu` hoặc mã quốc gia `.vn`, `.de`, `.uk`. | Cung cấp địa chỉ của Authoritative DNS Server cho từng miền. |
| Authoritative DNS Server | Máy chủ tên miền có thẩm quyền | Máy chủ có thẩm quyền trả lời các bản ghi của một DNS zone do nó phục vụ. | Có thể do tổ chức tự vận hành hoặc thuê nhà cung cấp DNS; không bắt buộc đặt trong chính tổ chức. |
| Local DNS Server (Default Name Server) | Máy chủ DNS nội bộ | Máy chủ DNS của mạng nội bộ (ISP hoặc trường học/công ty), là nơi tiếp nhận truy vấn DNS đầu tiên từ máy tính của người dùng. | Hoạt động như proxy chuyển tiếp truy vấn và lưu đệm kết quả. |
| Iterated Query | Truy vấn lặp | Kiểu truy vấn mà nếu máy chủ DNS không biết kết quả, nó sẽ trả về địa chỉ IP của máy chủ kế tiếp để client tự kết nối hỏi tiếp. | "Tôi không biết IP này, nhưng bạn hãy đi hỏi server kia đi." |
| Recursive Query | Truy vấn đệ quy | Yêu cầu máy chủ DNS phân giải thay cho bên hỏi và trả kết quả cuối cùng hoặc lỗi. | Mô hình phổ biến: host hỏi đệ quy local resolver; resolver hỏi lặp root → TLD → authoritative. Root/TLD thường trả referral, không làm đệ quy cho host. |
| ↳ Tự kiểm tra | | Khi DNS cache rỗng, ai hỏi root/TLD/authoritative: host hay local resolver trong mô hình phổ biến? | Trong mô hình phổ biến, host hỏi đệ quy local resolver; resolver hỏi lặp root, TLD rồi authoritative và cache kết quả. Cache hit có thể bỏ qua một số hoặc toàn bộ bước hỏi phía trên. |
| DNS Caching | Lưu đệm DNS | Cơ chế máy chủ DNS lưu tạm thời bản ghi ánh xạ vừa phân giải được vào bộ nhớ trong khoảng thời gian xác định (TTL) để phục vụ nhanh các yêu cầu sau. | Giảm thiểu lưu lượng truy vấn lên các máy chủ cấp trên. |
| TTL (Time to Live) - DNS | Thời gian sống của bản ghi | Khoảng thời gian (tính bằng giây) mà một bản ghi DNS được phép lưu giữ trong bộ nhớ đệm trước khi bị coi là hết hạn và phải truy vấn lại. | Giúp kiểm soát độ trễ cập nhật khi đổi địa chỉ IP của máy chủ. |
| RR (Resource Record) | Bản ghi tài nguyên DNS | Cấu trúc dữ liệu 4 phần cơ bản lưu trong cơ sở dữ liệu DNS theo định dạng: `(Name, Value, Type, TTL)`. | Đơn vị lưu trữ thông tin của hệ thống DNS. |
| Type A Record | Bản ghi loại A | Ánh xạ từ Tên máy chủ (Hostname) sang Địa chỉ IPv4 chuẩn. | Name = hostname, Value = IPv4. Ví dụ minh họa: www.example.com → 192.0.2.10; đây không phải kết quả DNS thực tế. |
| Type NS Record | Bản ghi loại NS | Định danh máy chủ DNS có thẩm quyền (Authoritative Server) quản lý tên miền đó. | `Name = Domain`, `Value = Hostname của DNS server có thẩm quyền`. |
| Type CNAME Record | Bản ghi tên định danh chính thức | Ánh xạ từ một tên bí danh (Alias name) sang tên máy chủ chuẩn thức (Canonical name). | Bí danh trỏ tới tên canonical, không trực tiếp chứa địa chỉ IP. Ví dụ: www.example.com → web.example.com. |
| Type MX Record | Bản ghi loại MX | Xác định tên máy chủ nhận thư điện tử (Mail Server) của tên miền tương ứng. | Name = miền nhận mail, Value = hostname mail exchanger; có thêm độ ưu tiên. Cùng một tên miền có thể có bản ghi A cho web và MX cho thư. |
| Type AAAA Record | Bản ghi IPv6 | Bản ghi ánh xạ hostname sang địa chỉ IPv6. | A → IPv4; AAAA → IPv6. Đây là phần bổ sung để tránh hiểu mọi địa chỉ DNS đều là IPv4. |

### 2.5 Phân phối tệp ngang hàng (P2P File Distribution)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Self-scalability | Tính tự mở rộng quy mô | Đặc tính của mạng P2P: mỗi máy tham gia (Peer) vừa tiêu thụ tài nguyên (download) vừa đóng góp năng lực tải lên (upload) cho toàn mạng. | Càng nhiều máy tham gia, tổng dung lượng cung cấp của hệ thống càng tăng. |
| BitTorrent | Giao thức BitTorrent | Giao thức chia sẻ tệp P2P phổ biến chia tệp thành các mảnh nhỏ (chunks, cỡ 256 KB) để các peer trao đổi chéo lẫn nhau. | Tải nhiều mảnh cùng lúc từ nhiều máy khác nhau. |
| Torrent | Torrent | Tập hợp tất cả các peer đang tham gia vào việc cùng tải và chia sẻ một tệp tin cụ thể. | Quần thể các máy cùng tham gia tải một file. |
| Tracker | Nút theo dõi | Máy chủ trung tâm trong mạng BitTorrent lưu giữ danh sách các peer đang hoạt động trong torrent để kết nối các peer mới vào mạng. | Chỉ điều phối kết nối, không lưu hay truyền nội dung file. |
| Churn | Sự biến động thành viên | Hiện tượng các peer trong mạng P2P có thể tham gia vào hoặc rời khỏi mạng bất cứ lúc nào một cách ngẫu nhiên. | Hệ thống P2P phải thiết kế để chịu lỗi khi các nút ngắt kết nối đột ngột. |
| Rarest First | Chiến lược Mảnh hiếm nhất | Thuật toán trong BitTorrent: peer ưu tiên yêu cầu tải các mảnh tệp có ít bản sao nhất trong cộng đồng trước. | Giúp nhân bản nhanh các mảnh hiếm, tránh nguy cơ mất hẳn mảnh đó. |
| Tit-for-Tat | Chiến lược "Ăn miếng trả miếng" | Cơ chế khuyến khích chia sẻ: peer chỉ ưu tiên tải dữ liệu lên cho 4 peer nào đang cung cấp dữ liệu cho nó với tốc độ nhanh nhất. | Mô hình minh họa trong giáo trình ưu tiên 4 peer có tốc độ gửi cho mình cao nhất và đánh giá lại định kỳ; khuyến khích đóng góp, không loại bỏ hoàn toàn tải chùa. |
| Optimistic Unchoking | Mở khóa lạc quan | Định kỳ (mỗi 30s), peer chọn ngẫu nhiên thêm một peer mới để gửi dữ liệu với hy vọng tìm được đối tác có tốc độ trao đổi tốt hơn. | Giúp các peer mới vào mạng có được những mảnh đầu tiên. |
| File Distribution Time | Thời gian phân phối tệp | Thời gian tối thiểu để N peer nhận đủ file F bit, xét các giới hạn tải lên và tải xuống trong mô hình lý tưởng. | Client-server: D_CS ≥ max(NF/u_s, F/d_min). P2P: D_P2P ≥ max(F/u_s, F/d_min, NF/(u_s+Σu_i)). Đây là cận dưới, không phải thời gian thực luôn đạt được. |
| ↳ Tự kiểm tra | | Vì sao client-server có giới hạn NF/u_s còn P2P có giới hạn NF/(u_s+Σu_i)? | Client-server phải phát tổng NF bit qua upload u_s của server. P2P có thể dùng cả upload của server và peer, tổng u_s+Σu_i. Vẫn phải xét server đưa ít nhất một bản sao vào mạng và peer chậm nhất tải đủ F bit. |

### 2.6 Video, CDN & Lập trình socket (bổ sung theo khung giáo trình)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| DASH (Dynamic Adaptive Streaming over HTTP) | Truyền video thích ứng | Video được chia thành các đoạn có nhiều mức bitrate; client chọn phiên bản đoạn kế tiếp theo điều kiện mạng và buffer. | Ví dụ: khi throughput giảm, client chọn bitrate thấp hơn để hạn chế đứng hình. Streaming không mặc định đồng nghĩa dùng UDP. |
| CDN (Content Delivery Network) | Mạng phân phối nội dung | Hệ thống máy chủ phân tán lưu và phục vụ nội dung gần người dùng về mặt mạng. | Giảm tải origin và độ trễ; lựa chọn cụm có thể dựa vào DNS hoặc điều hướng yêu cầu. Gần về địa lý chưa chắc gần về đường mạng. |
| TCP Socket Programming | Lập trình socket TCP | Server bind/listen rồi accept để tạo socket cho kết nối; client connect; hai bên send/recv trên dòng byte. | Socket lắng nghe tiếp tục nhận kết nối mới. recv không bảo đảm mỗi lần trả đúng một thông điệp ứng dụng; cần framing. |
| UDP Socket Programming | Lập trình socket UDP | Server bind; các bên gửi/nhận datagram bằng sendto/recvfrom mà không cần bắt tay TCP. | Mỗi datagram có ranh giới riêng; ứng dụng phải tự xử lý mất gói, đảo thứ tự hoặc tin cậy nếu cần. |

## CHƯƠNG 3: TẦNG GIAO VẬN (TRANSPORT LAYER)

### 3.1 Dịch vụ & Ghép kênh / Phân kênh (Multiplexing / Demultiplexing)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Transport Layer | Tầng giao vận | Tầng cung cấp kênh truyền thông logic trực tiếp giữa các tiến trình ứng dụng (process-to-process) chạy trên các host khác nhau. | Chỉ chạy trên thiết bị đầu cuối (End systems), không chạy trên router mạng lõi. |
| Multiplexing | Ghép kênh (tại bên gửi) | Hành động thu gom dữ liệu từ nhiều socket của các tiến trình khác nhau, gắn thêm tiêu đề tầng giao vận (header) để tạo thành segment và chuyển xuống tầng mạng. | Diễn ra ở đầu gửi của mọi giao thức giao vận. |
| Demultiplexing | Phân kênh (tại bên nhận) | Hành động phân tích thông tin tiêu đề trong segment để chuyển giao chính xác dữ liệu đến socket của tiến trình tương ứng. | Diễn ra ở đầu nhận dựa trên thông tin cổng và địa chỉ. |
| Port (Transport Port) | Cổng giao vận | Số nguyên 16-bit (0–65535) thuộc không gian cổng của một giao thức giao vận, hỗ trợ phân kênh tới socket. | TCP và UDP có không gian cổng riêng. Một số cổng không đủ xác định duy nhất một socket TCP đã kết nối. |
| Connectionless Demux | Phân kênh phi kết nối (UDP) | Cơ chế xác định socket đích chỉ dựa vào **Cặp 2 thông số**: [Địa chỉ IP đích, Số hiệu Port đích]. | Trong mô hình UDP không kết nối của giáo trình, gói cùng IP/cổng đích tới cùng socket dù nguồn khác nhau. UDP socket đã connect và quy tắc hệ điều hành có thể xét thêm nguồn. |
| Connection-oriented Demux | Phân kênh hướng kết nối (TCP) | Cơ chế xác định socket đích dựa vào **Bộ 4 thông số (4-tuple)**: [Source IP, Source Port, Dest IP, Dest Port]. | Mỗi kết nối TCP với một client riêng biệt sẽ được hệ điều hành định tuyến về một socket riêng độc lập. |

### 3.2 Giao thức phi kết nối: UDP & Internet Checksum

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| UDP (User Datagram Protocol) | Giao thức dữ liệu người dùng | Giao thức giao vận tối giản, phi kết nối (Connectionless), không đảm bảo độ tin cậy, chuyển giao dữ liệu theo cơ chế nỗ lực tối đa (Best-effort). | Không bắt tay thiết lập, header siêu nhẹ (chỉ **8 bytes**), không kiểm soát tắc nghẽn. Phù hợp: DNS, Streaming, VoIP. |
| UDP Header | Tiêu đề UDP | Phần đầu gói UDP gồm đúng 4 trường (mỗi trường 2 bytes, tổng 8 bytes): Source Port, Dest Port, Length, Checksum. | `Length`: độ dài toàn bộ segment UDP (tính cả header). |
| Internet Checksum | Mã kiểm tra lỗi Internet | Giá trị 16-bit dùng để phát hiện lỗi bit bị đảo (flip) trong quá trình truyền tải segment. | Gửi: cộng bù 1 các từ 16-bit rồi đảo bit để tạo checksum. Nhận: cộng cả checksum; tổng 0xFFFF nghĩa là chưa phát hiện lỗi, không chứng minh tuyệt đối không có lỗi. |
| ↳ Tự kiểm tra | | Bên nhận cộng bù 1 cả dữ liệu và checksum được 0xFFFF. Kết luận được điều gì, và chưa kết luận được điều gì? | Kiểm tra đạt: chưa phát hiện lỗi. Không kết luận tuyệt đối dữ liệu không lỗi, vì các lỗi bit có thể bù nhau. Nếu đảo tổng 0xFFFF thì được 0x0000. |
| 1's Complement Sum | Phép cộng bù 1 | Phép cộng nhị phân trong đó bit nhớ (carry bit) tràn ra ngoài hàng cao nhất sẽ được cộng ngược lại vào hàng đơn vị thấp nhất. | Cộng cả dữ liệu và checksum ở bên nhận phải ra 0xFFFF; nếu đảo tổng kiểm tra thì kết quả phải là 0x0000. Không đảo rồi đòi kết quả vẫn toàn bit 1. |

### 3.3 Nguyên lý truyền dữ liệu tin cậy (Reliable Data Transfer - rdt)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| rdt (Reliable Data Transfer) | Mô hình truyền dữ liệu tin cậy | Khung giao thức logic được thiết kế để đảm bảo dữ liệu truyền qua một kênh truyền vật lý không tin cậy được đưa đến đích nguyên vẹn, đúng thứ tự và không thất lạc. | Nền tảng lý thuyết xây dựng nên giao thức TCP. |
| rdt 1.0 | rdt phiên bản 1.0 | Phiên bản truyền dữ liệu trên kênh truyền hoàn toàn tin cậy: không lỗi bit, không mất gói. | Bên gửi chỉ việc gửi, bên nhận chỉ việc nhận; không cần cơ chế kiểm soát nào. |
| rdt 2.0 | rdt phiên bản 2.0 | Phiên bản xử lý kênh truyền có lỗi bit: sử dụng mã kiểm tra (Checksum) cùng phản hồi **ACK** (xác nhận đúng) và **NAK** (báo lỗi để gửi lại). | Cơ chế dừng và chờ (Stop-and-wait). Dựa trên nguyên lý ARQ (Automatic Repeat reQuest). |
| ACK (Positive Acknowledgment) | Báo nhận thành công | Thông điệp phản hồi từ receiver báo cho sender biết gói tin vừa rồi đã đến nơi an toàn và không bị lỗi bit. | Cho phép sender gửi gói tiếp theo. |
| NAK (Negative Acknowledgment) | Báo nhận thất bại | Thông điệp phản hồi từ receiver báo cho sender biết gói tin bị lỗi bit và yêu cầu sender gửi lại gói đó. | Kích hoạt bên gửi retransmit ngay lập tức. |
| Fatal Flaw of rdt 2.0 | Lỗi chí mạng của rdt 2.0 | Trường hợp chính thông điệp ACK hoặc NAK gửi về bị lỗi bit trên đường truyền: sender không thể biết receiver đã nhận được hay chưa. | Nếu gửi lại bừa bãi sẽ dẫn đến trùng lặp gói (Duplicate packet). |
| rdt 2.1 | rdt phiên bản 2.1 | Phiên bản khắc phục lỗi của rdt 2.0 bằng cách thêm **Số thứ tự (Sequence Number: 0 hoặc 1)** vào mỗi gói tin. | Giúp receiver phát hiện gói tin gửi lại bị trùng lặp và loại bỏ nó. |
| rdt 2.2 | rdt phiên bản 2.2 | Phiên bản loại bỏ hoàn toàn thông điệp NAK (NAK-free): receiver chỉ gửi ACK kèm theo số thứ tự của gói nhận đúng cuối cùng. | Khi chờ ACK cho gói 1 mà nhận ACK 0 hoặc ACK lỗi, sender gửi lại gói 1. Không áp dụng ngưỡng 3 duplicate ACK của TCP cho rdt 2.2. |
| rdt 3.0 | rdt phiên bản 3.0 | Phiên bản hoàn chỉnh xử lý kênh truyền vừa có lỗi bit, vừa bị mất gói (packet loss): bổ sung thêm **Đồng hồ đếm ngược (Countdown Timer)**. | Sender đặt Timer: nếu hết giờ (Timeout) mà chưa nhận được ACK thì tự động truyền lại gói tin. |
| ↳ Tự kiểm tra | | Nếu data đến đúng nhưng ACK mất, timer và sequence number phối hợp thế nào để không giao dữ liệu trùng? | ACK mất → sender hết timer và truyền lại. Receiver nhận ra sequence number trùng, không giao lại dữ liệu cho ứng dụng, rồi gửi lại ACK. |
| Stop-and-Wait Operation | Cơ chế Dừng và Chờ | Sender chỉ gửi đúng 1 gói tin rồi dừng lại chờ ACK từ receiver trước khi được phép gửi gói tiếp theo. | Hiệu năng đường truyền cực kỳ thấp vì thời gian nhàn rỗi chờ RTT quá lớn: Hiệu suất U_sender = (L/R)/(RTT + L/R). |
| Pipelining | Cơ chế Đường ống | Kỹ thuật cho phép sender gửi liên tiếp nhiều gói tin cùng lúc mà không cần đợi ACK của từng gói, miễn là chưa vượt quá giới hạn cửa sổ. | Tăng vọt hiệu năng sử dụng đường truyền; yêu cầu tăng dải số thứ tự và bộ đệm ở hai đầu. |
| Go-Back-N (GBN) | Giao thức Quay lui N | Giao thức đường ống dùng cửa sổ trượt kích thước N: receiver chỉ nhận gói đúng thứ tự (loại bỏ mọi gói sai thứ tự), dùng **Cumulative ACK**; sender chỉ duy trì 1 Timer duy nhất cho gói chưa nhận ACK cũ nhất. | Khi Timeout: Sender truyền lại **toàn bộ** các gói chưa có ACK trong cửa sổ tính từ gói bị lỗi trở đi (lãng phí băng thông). |
| ↳ Tự kiểm tra | | Gửi gói 0,1,2,3; gói 1 mất, các ACK còn lại không mất. Receiver làm gì với 2,3; sender gửi lại gì khi timeout? | Sau khi nhận 0, receiver chờ 1; loại 2,3 đến sai thứ tự và tiếp tục ACK 0. Khi timer của gói 1 hết, sender truyền lại 1,2,3 (các gói đã gửi nhưng chưa được ACK). |
| Cumulative ACK | Báo nhận lũy tích | Báo nhận lũy tích xác nhận toàn bộ dữ liệu liên tục trước một mốc; ý nghĩa con số ACK phụ thuộc giao thức. | GBN trong giáo trình: ACK n xác nhận đến gói n. TCP: ACK n xác nhận đến byte n−1 và đang chờ byte n. |
| ↳ Tự kiểm tra | | GBN ACK 5 và TCP ACK 5 khác nhau thế nào về đơn vị đánh số và phần dữ liệu đã xác nhận? | GBN ACK 5: đã nhận liên tục đến gói số 5 theo quy ước giáo trình. TCP ACK 5: đã nhận liên tục đến byte số 4 và chờ byte 5. GBN đánh số gói; TCP đánh số byte. |
| Selective Repeat (SR) | Giao thức Truyền lại chọn lọc | Giao thức đường ống nâng cao: receiver có bộ đệm để lưu các gói đến đúng nhưng sai thứ tự và gửi ACK riêng lẻ (Individual ACK) cho từng gói; sender duy trì Timer riêng cho mỗi gói. | Khi Timeout gói nào, sender **chỉ truyền lại đúng duy nhất** gói bị mất đó → tối ưu băng thông. |
| ↳ Tự kiểm tra | | Trong cùng tình huống gói 1 mất, SR xử lý gói 2,3 và timeout khác GBN thế nào? | Receiver buffer 2,3 nếu còn trong cửa sổ và ACK riêng từng gói. Khi gói 1 timeout, sender chỉ gửi lại 1. Khi 1 đến, receiver giao liên tục 1,2,3 cho ứng dụng. |
| Window Size (N) | Kích thước cửa sổ | Số lượng tối đa các gói tin được phép gửi đi mà chưa cần nhận phản hồi ACK tại một thời điểm. | Trong GBN/SR thường tính theo gói; rwnd/cwnd của TCP thường tính theo byte. Cửa sổ pipelining không tự nó đồng nghĩa kiểm soát tắc nghẽn. |
| Sequence Number Space | Không gian số thứ tự | Với k bit, số thứ tự quay vòng theo modulo 2^k; cửa sổ phải đủ nhỏ để tránh nhầm gói cũ và mới. | GBN cơ bản: N ≤ 2^k−1. SR với hai cửa sổ cùng cỡ N: N ≤ 2^(k−1). Ví dụ k=3: GBN tối đa 7, SR tối đa 4. |
| ↳ Tự kiểm tra | | Số thứ tự dài 3 bit thì cửa sổ SR tối đa bao nhiêu? Vì sao không dùng cả 8 giá trị cho cửa sổ? | 3 bit có 8 số thứ tự; SR với hai cửa sổ bằng nhau dùng tối đa 4. Cần tách vùng số của gói cũ và gói mới khi quay vòng để tránh nhận nhầm bản truyền lại. |

### 3.4 Giao thức TCP: Đánh số, Bắt tay, Kiểm soát luồng & Đóng kết nối

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| TCP (Transmission Control Protocol) | Giao thức điều khiển truyền vận | Giao thức hướng kết nối (Connection-oriented), cung cấp kênh truyền tin cậy, song công toàn phần (Full-duplex) và coi dữ liệu là một dòng byte liên tục (Stream of bytes). | Đảm bảo đúng thứ tự, không mất mát, có kiểm soát luồng và tắc nghẽn. |
| TCP Sequence Number (Seq #) | Số thứ tự byte TCP | Số thứ tự của **byte đầu tiên** trong dòng dữ liệu mà segment đó đang chuyên chở. | Đánh số theo byte dữ liệu, không phải theo số thứ tự của packet. |
| TCP Acknowledgment Number (Ack #) | Số báo nhận TCP | Số thứ tự của **byte tiếp theo** mà bên nhận đang trông đợi được nhận từ bên gửi (mang tính lũy tích Cumulative). | Báo `Ack = 535` nghĩa là đã nhận tốt đến byte 534, đang đợi byte 535. |
| ↳ Tự kiểm tra | | Đang chờ byte 1000, nhận đúng segment Seq=1000 dài 500 byte thì ACK bao nhiêu? Nếu nhận Seq=2000 trước thì sao? | Nếu đã nhận liên tục trước đó: Seq=1000 dài 500 mang byte 1000…1499 → ACK 1500. Nếu Seq=2000 đến trước khi nhận vùng bắt đầu ở 1000, cumulative ACK vẫn là 1000. |
| Piggybacking | Cõng dữ liệu | Kỹ thuật ghép thông tin điều khiển (như ACK) vào trong chính segment mang dữ liệu gửi ngược lại thay vì tạo một segment rỗng riêng. | Tối ưu hóa số lượng gói tin trao đổi trên mạng. |
| SampleRTT | RTT đo mẫu | Thời gian thực tế đo được từ lúc phát một segment đi cho đến khi nhận được ACK của chính segment đó về. | Trong mô hình cơ bản, không lấy mẫu từ segment truyền lại vì ACK gây nhập nhằng; TCP timestamp là một ngoại lệ. Không cần mô tả là đo ngẫu nhiên. |
| EstimatedRTT | RTT ước lượng trung bình | Giá trị RTT trung bình trơn được tính bằng công thức trung bình động có trọng số nhân (EWMA) qua các lần đo SampleRTT. | EstimatedRTT = (1 - α)EstimatedRTT + α × SampleRTT (thường chọn α = 0.125). |
| DevRTT | Độ lệch RTT | Ước lượng mức độ biến động (dao động) của SampleRTT so với EstimatedRTT. | DevRTT = (1−β)×DevRTT + β×&#124;SampleRTT−EstimatedRTT&#124;, β=0,25. Quy ước dùng EstimatedRTT cũ/mới phải theo đề; RFC 6298 cập nhật độ lệch bằng RTT ước lượng cũ trước. |
| TimeoutInterval | Khoảng thời gian quá hạn TCP | Thời gian đếm ngược mà nếu chưa nhận được ACK thì TCP sẽ coi là mất gói và kích hoạt truyền lại. | Mô hình giáo trình: TimeoutInterval = EstimatedRTT + 4 × DevRTT. RFC 6298 còn xét độ phân giải đồng hồ, giới hạn RTO và exponential backoff; không coi công thức đơn giản là toàn bộ chuẩn. |
| Fast Retransmit | Truyền lại nhanh | Cơ chế kích hoạt truyền lại ngay lập tức segment bị mất khi sender nhận được **3 Duplicate ACKs** liên tiếp mà không cần chờ hết hạn Timer. | Giảm độ trễ phục hồi gói tin đáng kể so với việc ngồi đợi Timeout. |
| Flow Control | Kiểm soát luồng | Cơ chế điều tiết tốc độ gửi của sender để tốc độ này không vượt quá khả năng xử lý và dung lượng bộ đệm (buffer) của receiver. | Bảo vệ bộ đệm bên nhận không bị tràn lụt dữ liệu. |
| ↳ Tự kiểm tra | | Receiver chậm và router nghẽn là hai vấn đề khác nhau thế nào? rwnd và cwnd bảo vệ bên nào? | Receiver chậm có thể làm đầy buffer nhận: rwnd giới hạn theo chỗ trống của receiver. Router nghẽn là vấn đề tài nguyên trong mạng: sender điều chỉnh cwnd. Dữ liệu chưa ACK chịu giới hạn min(rwnd,cwnd). |
| Receive Window (`rwnd`) | Cửa sổ bên nhận | Trường 16-bit trong TCP header thông báo số lượng byte còn trống trong bộ đệm nhận để bên gửi tự giới hạn lượng dữ liệu chưa ACK. | rwnd = RcvBuffer − (LastByteRcvd − LastByteRead) trong mô hình đơn giản. Bytes chưa ACK ≤ min(rwnd, cwnd). Header có trường window 16-bit; window scaling có thể mở rộng giá trị hiệu dụng. |
| 3-Way Handshake | Bắt tay 3 bước | Quy trình 3 bước trao đổi thông điệp điều khiển giữa client và server để thống nhất các tham số khởi tạo trước khi truyền dữ liệu. | Bước 1: Client gửi `SYN (Seq=x)`.  <br>Bước 2: Server trả lời `SYN-ACK (Seq=y, Ack=x+1)`.  <br>Bước 3: Client gửi lại `ACK (Seq=x+1, Ack=y+1)`. |
| ↳ Tự kiểm tra | | Client bắt đầu Seq=100, server Seq=500. Viết Seq/Ack của SYN-ACK và ACK bước 3. | Bước 2: SYN-ACK Seq=500, Ack=101. Bước 3: ACK Seq=101, Ack=501. SYN của mỗi bên tiêu thụ một số thứ tự. |
| SYN Flood Attack | Tấn công tràn ngập SYN | Cuộc tấn công DoS trong đó kẻ tấn công gửi ồ ạt các gói `SYN` nhưng không bao giờ gửi lại gói `ACK` bước 3, làm cạn kiệt bảng quản lý kết nối nửa mở của server. | Phòng chống bằng kỹ thuật **SYN Cookies**. |
| TCP Teardown (Connection Teardown) | Đóng kết nối TCP | Mỗi chiều TCP đóng độc lập bằng FIN và ACK; sơ đồ điển hình có bốn segment nhưng ACK và FIN có thể được gộp. | FIN tiêu thụ một số thứ tự. Bên chủ động đóng thường vào TIME_WAIT; có cả trường hợp hai bên đóng đồng thời. |
| TIME_WAIT State | Trạng thái TIME_WAIT | Trạng thái giữ thông tin kết nối đã đóng trong 2 × MSL để xử lý segment cũ và FIN truyền lại. | ACK cuối vẫn có thể mất; TIME_WAIT cho phép nhận FIN truyền lại và gửi lại ACK, không bảo đảm ACK cuối không bao giờ mất. |
| MSS (Maximum Segment Size) | Kích thước dữ liệu TCP tối đa | Số byte dữ liệu ứng dụng tối đa trong một TCP segment; không bao gồm TCP/IP header. | Khác MTU là kích thước gói IP tối đa mà liên kết mang được. Ví dụ IPv4 không option, MTU 1500 → MSS thường 1460 byte. |
| TCP Header | Tiêu đề TCP | Header cơ bản dài 20 byte, gồm cổng, seq/ack, độ dài header, cờ điều khiển, receive window, checksum và urgent pointer. | Options làm header dài hơn. SYN/FIN tiêu thụ số thứ tự; ACK thuần không tiêu thụ số thứ tự. |

### 3.5 Nguyên lý & Kiểm soát tắc nghẽn TCP (bổ sung theo khung giáo trình)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| Congestion Control | Kiểm soát tắc nghẽn | Điều chỉnh lượng gửi để hạn chế quá tải các liên kết và hàng đợi trong mạng. | Flow control bảo vệ receiver bằng rwnd; congestion control bảo vệ mạng bằng cwnd. Hai giới hạn cùng có hiệu lực. |
| Congestion Window (cwnd) | Cửa sổ tắc nghẽn | Giới hạn phía sender đối với số byte chưa ACK dựa trên tình trạng mạng. | FlightSize ≤ min(cwnd, rwnd); tốc độ xấp xỉ cwnd/RTT khi cwnd là giới hạn chính và có đủ dữ liệu gửi. |
| ↳ Tự kiểm tra | | rwnd=12000 byte, cwnd=8000 byte, đang có 3000 byte chưa ACK: còn được gửi thêm tối đa bao nhiêu? | Giới hạn dữ liệu chưa ACK = min(12000,8000)=8000 byte. Đã có 3000 byte đang bay → còn gửi tối đa 5000 byte theo hai cửa sổ. |
| Slow Start | Khởi đầu chậm | Pha tăng cwnd nhanh: với mô hình ACK từng segment, mỗi ACK mới tăng khoảng 1 MSS nên cwnd xấp xỉ gấp đôi sau một RTT. | Ví dụ bài tập bắt đầu 1 MSS: 1 → 2 → 4 → 8 MSS; đây là giả thiết bài tập, không phải initial window cố định của mọi TCP. |
| Congestion Avoidance / AIMD | Tránh tắc nghẽn / Tăng cộng giảm nhân | Trong mô hình Reno, cwnd tăng khoảng 1 MSS mỗi RTT ở pha tránh tắc nghẽn và giảm khi phát hiện mất gói. | Cần phân biệt timeout với 3 duplicate ACK; không học quy tắc mọi sự kiện mất gói đều chỉ chia đôi cwnd. |
| ssthresh | Ngưỡng khởi đầu chậm | Ngưỡng dùng để chuyển giữa slow start và congestion avoidance trong mô hình TCP cổ điển. | Khi xử lý mất gói theo RFC 5681: ssthresh dựa trên FlightSize/2, tối thiểu 2 MSS. Bài tập thường xấp xỉ FlightSize bằng cwnd. |
| TCP Reno vs Tahoe | Phân biệt Reno và Tahoe | Hai mô hình TCP cổ điển khác nhau chủ yếu ở cách phản ứng với 3 duplicate ACK. | Tahoe về 1 MSS và slow start; Reno vào fast recovery. Timeout đưa cả hai về slow start trong mô hình cổ điển; kết quả phụ thuộc biến thể đề cho. |
| Fast Recovery (Reno) | Phục hồi nhanh Reno | Sau 3 duplicate ACK, Reno truyền lại segment nghi mất và vào fast recovery thay vì khởi đầu lại ngay từ 1 MSS. | Mô hình cơ bản: ssthresh ≈ cwnd/2; tạm đặt cwnd = ssthresh + 3 MSS; khi ACK mới xác nhận dữ liệu phục hồi, về ssthresh và congestion avoidance. |

## Bảng tra cứu số hiệu cổng chuẩn

### Các cổng chuẩn (Well-known Ports)

| Thuật ngữ (EN) | Tiếng Việt | Định nghĩa | Đặc điểm / Ví dụ / Điều kiện |
| :--- | :--- | :--- | :--- |
| 20, 21 | **FTP** (File Transfer Protocol) | TCP | FTP: TCP 21 cho điều khiển; TCP 20 là cổng dữ liệu phía server trong active mode. Passive mode dùng cổng dữ liệu do server thông báo. |
| 22 | **SSH** (Secure Shell) | TCP | Truy cập dòng lệnh từ xa an toàn có mã hóa |
| 23 | **Telnet** | TCP | Truy cập dòng lệnh từ xa không mã hóa (kém an toàn) |
| 25 | **SMTP** (Simple Mail Transfer) | TCP | Đẩy thư điện tử giữa các máy chủ mail |
| 53 | **DNS** (Domain Name System) | UDP / TCP | DNS cổ điển: cả truy vấn thông thường và chuyển vùng; phản hồi UDP bị cắt ngắn có thể dẫn tới thử lại qua TCP. |
| 67, 68 | **DHCP** (Dynamic Host Config) | UDP | Cấp phát cấu hình IP động (67: Server, 68: Client) |
| 80 | **HTTP** (Hypertext Transfer) | TCP | Truyền tải trang web thông thường (không mã hóa) |
| 110 | **POP3** (Post Office Protocol v3) | TCP | Kéo thư điện tử từ mail server về máy cá nhân |
| 143 | **IMAP** (Internet Message Access) | TCP | Đồng bộ và quản lý thư điện tử trực tiếp trên mail server |
| 443 | **HTTPS** (HTTP Secure) | TCP + TLS / QUIC trên UDP | HTTPS: HTTP/1.1 và HTTP/2 thường qua TLS/TCP; HTTP/3 qua QUIC/UDP với TLS 1.3. |
