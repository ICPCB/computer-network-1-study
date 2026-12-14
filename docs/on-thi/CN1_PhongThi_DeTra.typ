#import "style.typ": blue
#set document(title:"Computer Network 1 · Tra theo câu hỏi",author:"Friday")
#set text(font:"Arial",size:11.6pt,fill:rgb("#192b3b"))
#set par(leading:.61em,spacing:8pt)
#show math.equation: set text(font:"New Computer Modern Math",size:12.7pt)
#show math.equation.where(block:true):set block(above:7pt,below:7pt)
#let groups=((2,"Chương 1   ·   Nền tảng mạng"),(4,"Chương 2   ·   Ứng dụng"),(8,"Chương 3   ·   TCP và UDP"),(15,"Chương 4   ·   IP và router"),(22,"Chương 5   ·   Định tuyến"),(25,"Chương 6   ·   Mạng LAN"),(30,"Tra từ khóa"))
#let titles=("Tính thời gian một gói đi qua nhiều đường truyền thế nào?", "Tìm nút thắt và tính throughput thế nào?", "HTTP, cookie và email hoạt động thế nào?", "Tải trang web mất bao nhiêu RTT? Cache giúp gì?", "DNS tìm địa chỉ IP thế nào? Chọn loại record nào?", "Phát file bằng P2P có nhanh hơn client–server không?", "Tính Seq và ACK từ số byte thế nào?", "Mất gói TCP: khi nào gửi lại và gửi gói nào?", "Gói đến sai thứ tự: ACK đứng yên hay nhảy lên?", "GBN và SR: cửa sổ trượt khi nào?", "Tính timeout, rwnd và lượng dữ liệu được gửi thêm", "Đọc đồ thị cwnd của Reno và Tahoe thế nào?", "RDT xử lý lỗi ra sao? Tính checksum và chọn socket", "Cần bao nhiêu host? Chọn prefix và subnet mask", "Tìm network, broadcast và dải IP dùng được", "Chia đều subnet, gộp mạng và chọn longest prefix", "Chia VLSM cho nhiều LAN và đường nối router", "Chia mảnh IPv4: tính length, offset và MF", "DHCP cấp gì? NAT đổi gì? IPv6 đi qua IPv4 thế nào?", "Router chọn cổng và xử lý hàng đợi thế nào?", "Dijkstra: lập bảng và tìm next hop", "Distance Vector: cập nhật chi phí qua hàng xóm", "Phân biệt OSPF, BGP và ICMP. BGP chọn đường nào?", "Một máy mới vào mạng mở trang web thế nào?", "Tìm lỗi bằng parity và tính CRC bằng XOR", "Tính xác suất ALOHA và thời gian chờ CSMA/CD", "Qua router, địa chỉ IP và MAC nào thay đổi?", "Switch học địa chỉ nào? Khi nào flood? VLAN tách gì?", "Điền từ tiếng Anh, số port và câu trả lời ngắn")
#let group(p)=groups.filter(g=>g.first()<=p).last().last()
#set page(paper:"a4",margin:(x:45pt,top:42pt,bottom:46pt),footer:context {let p=counter(page).get().first();if p>1 {align(center,text(9pt,fill:luma(95))[#link(<muc>)[Mục lục ở trang 1]     ·     #group(p)])}})
#let head(p)=[#pagebreak()#block(width:100%,below:12pt,inset:(bottom:9pt),stroke:(bottom:.8pt+blue))[#grid(columns:(1fr,auto),gutter:13pt,align:horizon,[#text(10pt,weight:"bold",fill:blue,group(p))#v(4pt)#text(16pt,weight:"bold",titles.at(p - 2))],text(25pt,weight:"bold",fill:blue,str(p)))]#label("p"+str(p))]
#let sub(t)=block(width:100%,above:13pt,below:7pt,fill:rgb("#edf4fb"),inset:(x:8pt,y:6pt),text(12pt,weight:"bold",t))
#let tip(x)=block(above:7pt,below:8pt,text(11pt,fill:blue,x))
#let vn=tip
#let warn(x)=block(above:7pt,below:9pt,inset:(left:8pt),stroke:(left:1.5pt+rgb("#b77528")),text(10.8pt)[*Dễ nhầm:* #x])
#let tab(n,..cells)=table(columns:n,stroke:(bottom:.45pt+luma(190)),inset:(x:5pt,y:5.5pt),fill:(_,y)=>if y==0{rgb("#e8edf1")},..cells)
#let tb=tab
#let lesson(ref,t,k,v,b,r)={sub(t.split("   ").last());k;tip(v);b;warn(r)}
#text(10pt,fill:blue,weight:"bold")[COMPUTER NETWORK 1] <muc>
#v(4pt)
#text(20pt,weight:"bold")[Đề hỏi gì?] #h(1fr) #text(13pt,weight:"bold",fill:blue)[Mở trang]
#v(4pt)
#text(10.7pt)[Ví dụ: đề cho A3 đến trước A2 → tìm “Gói đến sai thứ tự” → mở *trang 10*.]
#for p in range(2,31) {
 if p < 30 and groups.any(g=>g.first()==p){block(above:7pt,below:3pt,width:100%,inset:(x:6pt,y:3pt),fill:rgb("#e9f1fb"),text(size:11pt,weight:"bold",fill:blue,group(p)))}
 if p==30 {v(6pt)}
 block(width:100%,above:0pt,below:0pt,inset:(x:6pt,y:4pt),stroke:(bottom:.3pt+luma(222)),fill:if p==30{rgb("#e9f1fb")},link(label("p"+str(p)),[#text(11.9pt,titles.at(p - 2))#h(1fr)#text(11.5pt,weight:"bold",fill:blue,str(p))]))
}
#let extra(n)={
 if n==13 [#sub[† Same subnet? Hai mask khác nhau]
 A = 10.0.0.5/24 sees .0–.255, so B = 10.0.0.250 appears local. B uses /25 and sees .128–.255, so A appears remote. Their configured network prefixes differ.
 #tip[Cùng ba octet đầu không đủ. Hãy ghi kết quả AND ở cả hai đầu.]]
 if n==14 [#tip[† Thử gộp 192.168.4.0/24 và 192.168.5.0/24 → 192.168.4.0/23. Hai mạng .5 và .6 không cùng một biên /23.]]
 if n==15 [#tip[† Kiểm tra: 512 + 256 + 128 + 64 + 4 × 4 = 976 địa chỉ. Khối trống đầu tiên bắt đầu ở 172.16.3.208.]]
 if n==16 [#sub[† MTU không chia tròn · 3000 B, H = 20, MTU = 1000]
 $8 floor(980/8) = 976$. Data: 976, 976, 976, 52. Length: 996, 996, 996, 72. Offset: 0, 122, 244, 366. MF: 1, 1, 1, 0. Kiểm tra 976 × 3 + 52 = 2980.]
 if n==17 [#sub[IPv6 vs IPv4 · tunneling]
 IPv6 uses 128-bit addresses, a 40-byte base header, Hop Limit and Next Header. No base-header checksum or fragmentation by routers. A tunnel carries the complete IPv6 packet inside IPv4; the tunnel exit removes the outer header.
 #tip[† IPv6 payload 1200 B → inner 1240 B → IPv4 outer 1260 B nếu không có options.]]
 if n==18 [#sub[† Two unequal links · khi nào link 2 bận?]
 Two 1000 B packets, R1 = 8 Mb/s and R2 = 4 Mb/s. Ignore other delays. Link 1 sends at 0–1 and 1–2 ms. Link 2 sends at 1–3 and 3–5 ms. Packet 2 waits from 2 to 3 ms.
 #tip[Start time = max(lúc nhận đủ gói, lúc link ra rảnh). Không nhân thời gian gói đầu với tổng số gói.]]
 if n==19 [#sub[Circuit vs packet switching]
 FDM reserves frequency bands; TDM reserves recurring time slots. On a 1 Gb/s link with 100 Mb/s peak per user, circuit switching supports ten simultaneous reserved users. Packet switching exploits idle periods but may queue or drop packets when demand exceeds capacity.]
 if n==20 [#tip[† h = 0,4 nghĩa là 60% yêu cầu đi ra ngoài. Nếu đề cho tốc độ traffic sau cache rồi thì không nhân thêm 0,6. HTTP/2 xen kẽ frame nhưng TCP vẫn có HOL; HTTP/3 dùng QUIC trên UDP.]]
 if n==21 [#tip[† HTTP GET là pull. SMTP dùng TCP 25 để push giữa mail server; IMAP đọc mailbox. Cookie liên kết request với state phía server, dù HTTP là stateless.]]
 if n==22 [#sub[† If only server capacity doubles]
 With server upload 20 Mb/s in the example above, CS needs at least max(20, 20) = 20 s. P2P needs at least max(5, 20, 400/30) = 20 s. The slowest download is now decisive.]
 if n==23 [#sub[† Bảng hoàn chỉnh cho đồ thị]
 Undirected edges: u–x 1, u–v 2, u–w 5, x–v 2, x–w 3, x–y 1, v–w 3, y–w 1, y–z 2, w–z 5.
 #tab((1.2fr,1fr,1fr,1fr,1fr,1fr),[N′],[v],[w],[x],[y],[z],[u],[2,u],[5,u],[1,u],[∞],[∞],[ux],[2,u],[4,x],[—],[2,x],[∞],[uxy],[2,u],[3,y],[—],[—],[4,y],[uxyv],[—],[3,y],[—],[—],[4,y],[uxyvw],[—],[—],[—],[—],[4,y],[uxyvwz],[—],[—],[—],[—],[—])
 #tip[Hàng ux: cập nhật w và y. Hàng uxy: cập nhật w lần nữa và tìm thấy z. Dấu — là node đã chốt, không phải không tới được.]
 #sub[Forwarding table at u]
 #tab((1fr,1fr,1fr),[Destination],[Path cost],[First hop],[v],[2],[v],[x, y],[1, 2],[x],[w, z],[3, 4],[x])
 *Model answer.* The predecessor of z is y. Tracing predecessors back to u yields u → x → y → z. Therefore the first hop is x, not y.]
 if n==24 [#tip[† Nếu x nối a, b, c với cost 3, 1, 6 và nhận báo giá 4, 8, 2, chọn a vì min(7, 9, 8) = 7. Khi a báo 12, chuyển sang c vì min(15, 9, 8) = 8.]]
 if n==25 [#sub[OSPF vs ICMP [5-29–30, 5-39]]
 OSPF floods link states directly over IP inside an AS. Area border routers connect areas to the backbone. ICMP reports errors; UDP traceroute with three routers gets type 11 at TTL 1–3, then type 3 code 3 at TTL 4 if the destination port is closed.]
 if n==26 [#tip[† Kiểm tra nhanh D = 1101, G = 1011: 1101000 → 0110000 → 0011100 → 0001010 → 0000001. R = 001, gửi 1101001. Bài G = 10111 ở ngay bên dưới.]]
 if n==27 [#tip[TDMA chia thời gian, FDMA chia tần số. Polling có coordinator; token passing luân chuyển quyền gửi. Trạm rảnh có thể lãng phí phần dành riêng, còn random access có rủi ro va chạm.]]
 if n==28 [#sub[Ethernet frame]
 Destination MAC 6 B + source MAC 6 B + type 2 B + data and padding 46–1500 B + CRC 4 B = 64–1518 B untagged, excluding preamble. † A 40 B datagram needs 6 B padding. IP total length remains 40 B.]
 if n==29 [#tip[† Cold start trên LAN: DHCP lấy cấu hình → ARP tìm gateway nếu DNS ở xa → DNS lấy IP → TCP handshake → HTTP GET. Nếu có cache hoặc lease còn hạn, có thể bỏ bước tương ứng.]]
}

#head(2)
#lesson("1-15a","1.3   Forwarding, routing and packets",[*Forwarding* moves a packet from a router’s input to the appropriate output. *Routing* determines the path from source to destination.],[Routing giống chọn cả tuyến đường. Forwarding là đến một giao lộ rồi nhìn bảng để chọn lối ra.],[*Store-and-forward*. The source splits a message into packets. A router must receive the entire packet before it begins transmitting that packet on the next link.

*† A → router → B.* A packet has 8,000 bits. Each link carries 2 Mb/s. Ignore propagation, processing and queues.
$ t_1 = 8000/(2 times 10^6) "s" = 4 "ms" $
$ t_"arrival" = 4 + 4 = 8 "ms" $
#vn[Gói thứ hai có thể đi trên link đầu trong khi gói thứ nhất đang đi trên link sau. Nó đến B lúc 12 ms, không phải 16 ms.]], [Count links, not routers. One intermediate router gives two transmission delays.])
#lesson("1-26a","1.5   Four sources of delay",[$d_"nodal" = d_"proc" + d_"queue" + d_"trans" + d_"prop"$],[Processing: kiểm tra và chọn cổng. Queueing: đợi đến lượt. Transmission: đẩy hết các bit lên link. Propagation: một bit chạy hết chiều dài link.],[*† Example.* A 1,500-byte packet crosses 200 km of fiber at 10 Mb/s. Signal speed is $2 times 10^8$ m/s. Processing takes 0.1 ms; the packet waits 2 ms.
$ d_"trans" = L/R = (1500 times 8)/10^7 "s" = 1.2 "ms" $
$ d_"prop" = d/s = 200000/(2 times 10^8) "s" = 1 "ms" $
$ d_"nodal" = 0.1 + 2 + 1.2 + 1 = 4.3 "ms" $
#vn[Tăng R lên gấp đôi chỉ làm 1,2 ms còn 0,6 ms nếu các phần khác giữ nguyên.]], [Use bits and seconds. A longer packet changes transmission, not propagation.])

#extra(18)

#tip[† 1 byte = 8 bits. 1 Mb/s = 10⁶ bits/s. 1 ms = 10⁻³ s. Với P gói bằng nhau qua K link cùng tốc độ, bỏ mọi trễ khác: $T=(K+P-1)L/R$.]
#head(3)
#lesson("1-27b","1.6   Queueing, loss and measured delay",[*Traffic intensity* compares incoming bits per second with outgoing capacity. Packets arriving at a full buffer may be dropped.],[Mức tải là tỉ số giữa tốc độ đến và sức chứa đường ra. Càng sát 1, một đợt gói đến dồn dập càng khó được giải phóng trước đợt tiếp theo.],[*† Example.* Average length L = 10,000 bits; a = 90 packets/s; R = 1 Mb/s.
$ rho = (L a)/R = (10000 times 90)/10^6 = 0.9 $
At 110 packets/s, offered traffic exceeds output capacity by 100,000 bits/s. An infinite queue grows without bound. A finite buffer eventually drops packets.

*Traceroute* reports round-trip measurements to successive hops. Different probes can encounter different queues and return paths.
#vn[Đừng lấy hai RTT liên tiếp trừ nhau rồi khẳng định đó là độ trễ chính xác của một link.]], [Even below full load, bursty arrivals can make an individual packet wait.])
#lesson("1-30b","1.7   Throughput and the bottleneck",[*Throughput*: rate (bits/time unit) at which bits are being sent from sender to receiver. The *bottleneck link* constrains the end-to-end rate.],[Một file phải qua tất cả các chặng. Chặng chậm nhất quyết định tốc độ ổn định; nếu dùng chung thì xét phần mỗi người được hưởng.],[*† Trace one flow.* Server access is 20 Mb/s, client access 12 Mb/s. Ten flows share a 60 Mb/s backbone equally. Ignore overhead.
$ R_"share" = 60/10 = 6 "Mb/s" $
$ R_"flow" = min(20,12,6) = 6 "Mb/s" $
$ t = (15 "MB" times 8)/(6 "Mb/s") = 20 "s" $
*Instantaneous* throughput is measured at a moment. *Average* throughput is total delivered bits divided by elapsed time.
#vn[Tăng đường vào server lên 100 Mb/s vẫn không cải thiện ví dụ này.]], [Add per-hop delays. Do not add the capacities of links in series.])

#extra(19)

#head(4)
#tip[Nhìn động từ trong đề: trình duyệt xin dữ liệu, server trả lời, cookie giúp nhận ra lần truy cập sau. Gửi thư lại là một giao thức khác.]
#sub[HTTP: yêu cầu và phản hồi]
*HTTP is stateless.* The protocol does not require a server to remember earlier requests from the same client. A persistent TCP connection can carry several requests without making HTTP stateful.
#tab((1fr,2.8fr),[Method],[Ý nghĩa],[GET],[Lấy nội dung tài nguyên.],[HEAD],[Lấy header như GET, không lấy phần thân.],[POST],[Gửi dữ liệu để server xử lý.],[PUT],[Đặt hoặc thay nội dung tại địa chỉ đích.])
#sub[Đọc status code trong câu trắc nghiệm]
#tab((1fr,1.7fr,2fr),[Code],[Keyword],[Dấu hiệu],[200],[OK],[Trả nội dung thành công.],[301],[Moved Permanently],[Tài nguyên đã chuyển địa chỉ.],[304],[Not Modified],[Bản cache còn dùng được.],[400],[Bad Request],[Yêu cầu không hợp lệ.],[404],[Not Found],[Không tìm thấy tài nguyên.],[505],[Version Not Supported],[Không hỗ trợ phiên bản HTTP.])
#sub[Why can a stateless website remember a cart?]
The server stores the cart in a database and sends an identifier in a *Set-Cookie* response header. The browser stores it and returns it in a *Cookie* request header. The server uses the identifier to retrieve the cart.
#tip[Bốn thành phần: header phản hồi, nơi lưu ở browser, header yêu cầu sau và database của website.]
#sub[Email: phân biệt gửi với đọc]
*SMTP* pushes mail between mail servers over TCP port 25. *IMAP* lets a user read and manage a mailbox. Webmail uses HTTP between the browser and the web service.
#warn[Bob không cần mở laptop để server của Bob nhận thư. Muốn tính thời gian tải trang, xem trang 5.]
#head(5)
#lesson("2-12b","2.2   HTTP timing: count the exchanges",[*Non-persistent HTTP*: at most one object per TCP connection. *Persistent HTTP*: multiple objects can use the same connection.],[RTT là thời gian đi rồi về. Mở kết nối mới tốn một RTT, gửi yêu cầu và chờ phần đầu phản hồi thêm một RTT. Sau đó mới cộng thời gian truyền file.],[*† HTML + 3 images.* Same server, RTT 40 ms. Ignore DNS, TLS and file transmission. Image names become known only after the HTML arrives.
$ T_"sequential, new TCP" = 4 times 2 times 40 = 320 "ms" $
$ T_"persistent, sequential" = (2+3) times 40 = 200 "ms" $
$ T_"persistent, pipelined" = (2+1) times 40 = 120 "ms" $
#vn[Ba ảnh lấy song song bằng ba kết nối mới sau HTML thì mất thêm 2 RTT, tổng 4 RTT. Chỉ dùng khi đề cho phép song song.]], [Count the base HTML. A page with three referenced images has four objects.])
#lesson("2-24b","2.4   Web cache and Conditional GET",[A *web cache* acts as server to the browser and client to the origin. A *Conditional GET* checks whether a stored copy is still current.],[Cache hit tại chỗ giúp tránh truyền object qua đường ra. Khi cần xác thực, browser vẫn gửi yêu cầu nhưng có thể không cần tải lại dữ liệu.],[*Access link.* 15 requests/s, 100,000 bits/object, 1.54 Mb/s link. A fraction 0.4 are served locally without external traffic.
$ rho_0 = (15 times 100000)/(1.54 times 10^6) approx 0.974 $
$ rho_1 = (1-0.4) rho_0 approx 0.584 $
$ "† mean delay" = 0.4 times 0.01 + 0.6 times 2.01 = 1.21 "s" $
#vn[Ví dụ cuối giả sử hit mất 0,01 s và miss mất 2,01 s. Với If-Modified-Since, nếu file chưa đổi thì trả 304, không gửi thân object.]], [A 304 response saves object transmission, not the request round trip.])

#extra(20)

#sub[HTTP · n object phụ sau một HTML, cùng server, chưa có TCP]
#tb((1.7fr,1fr,1.25fr),[*Không TLS, bỏ truyền file*],[*Số RTT*],[*n = 3, RTT 40 ms*],[Non-persistent tuần tự],[2(1+n)],[320 ms],[Persistent tuần tự],[2+n],[200 ms],[Persistent pipelined, n > 0],[2+1],[120 ms],[Non-persistent k kết nối song song],[2 + 2⌈n/k⌉],[k = 3 → 160 ms])
#head(6)
#lesson("2-37a","2.7   DNS resolution: who asks next?",[*DNS* is a distributed, hierarchical database and an application-layer protocol. It translates hostnames into addresses.],[Xác định bên nào phải hỏi tiếp. Với iterated query, máy hỏi phải tự hỏi tiếp. Với recursive query, máy được hỏi tìm tiếp thay cho bên hỏi.],[*Cold lookup.* Host asks its local resolver. Root refers it to a TLD server. The TLD server refers it to the domain’s authoritative server. That server supplies the requested record. The resolver returns the result.

*Why distribute?* A central database would be a single point of failure, receive all requests, be distant from many clients and be difficult to maintain.
$ "† serial lookup" = 2 + 18 + 25 + 15 = 60 "ms" $
#vn[Bốn RTT lần lượt là máy ↔ local, local ↔ root, TLD và authoritative. Nếu local đã có đáp án còn hạn, ví dụ này chỉ mất 2 ms.]], [The local resolver is not another mandatory level below authoritative DNS.])
#lesson("2-38b","2.8   Resource records, aliases and TTL",[Resource record: *(name, value, type, TTL)*. Type determines how to interpret name and value.],[Đừng mặc định cột value là địa chỉ IP. Hãy đọc type trước rồi mới quyết định cần tra tiếp hay không.],[#tab((.55fr,1fr,1.55fr),[Type],[Name],[Value],[A],[Hostname],[IPv4 address],[NS],[Domain],[Authoritative server name],[CNAME],[Alias],[Canonical name],[MX],[Domain],[Mail server name])
*† Example.* www.example points by CNAME to edge.example. Its A record is 192.0.2.7. Follow the alias before using the address. Cached records expire after their TTL; a change may not be visible immediately.

*Messages.* Match response and query by identifier. Read flags, questions, answers, authority and additional information. Delegation uses NS records; accompanying address records can avoid another lookup.
#vn[DNS TTL tính thời gian lưu. IPv4 TTL giới hạn số chặng.]], [An MX record gives a mail server name, not its IP address.])

#extra(21)

#head(7)
#lesson("2-44b","2.9   File distribution: lower bounds",[One server holds F bits. N peers each need a copy. The completion time must satisfy *every* capacity constraint.],[Mỗi giới hạn cho một thời gian tối thiểu. Các việc diễn ra đồng thời nên lấy số lớn nhất, không cộng chúng.],[Let $u_s$ be server upload, $d_"min"$ the slowest download, and $u_i$ each peer upload. In client–server, the server uploads all copies. In P2P it must inject at least one copy, and peers can help.
$ D_"CS" >= max((N F)/u_s,F/d_"min") $
$ D_"P2P" >= max(F/u_s,F/d_"min",(N F)/(u_s+sum_i u_i)) $
#vn[† F = 100 Mb, N = 4, server 10 Mb/s, tải chậm nhất 5 Mb/s, mỗi peer tải lên 2,5 Mb/s. CS: max(40, 20) = 40 s. P2P: max(10, 20, 20) = 20 s.]], [A lower bound is not a promise that a real transfer finishes in that time.])
#lesson("2-46b","2.10   BitTorrent and peer incentives",[A file is divided into *chunks*. Peers request scarce chunks and preferentially upload to peers that supply data at high rates.],[Có hai quyết định tách biệt: cần xin mảnh nào và nên gửi cho ai. Rarest first trả lời câu đầu. Tit-for-tat trả lời câu sau.],[*Join.* A tracker helps a joining peer discover peers in the torrent. It contacts a subset, learns which chunks they have and can start uploading before it owns the whole file.

*† Choose a chunk.* Neighbors hold X in four copies, Y in one and Z in three. If all are needed, request Y first. More copies make that chunk less likely to disappear when a peer leaves.

*Choose a partner.* In the slide model, serve four neighbors providing the best rates, reconsider them every ten seconds and optimistically unchoke a random candidate every thirty seconds.
#vn[Peer mới chưa có lịch sử trao đổi. Lượt ngẫu nhiên cho nó cơ hội bắt đầu.]], [Rarest first concerns content. Optimistic unchoking concerns a peer.])

#extra(22)

#head(8)
#tip[Chỉ cần trả lời hai câu: Mình bắt đầu gửi từ byte nào? Mình còn chờ byte nào của bên kia?]
#sub[Seq là số của byte đầu tiên mình gửi]
*Sequence number:* byte-stream number of the first byte in the segment’s data. † A sends HELLO, one byte per letter, starting at Seq 100.
#tab((1.25fr,1fr,1fr,1fr,1fr,1fr),[Ký tự],[H],[E],[L],[L],[O],[Byte],[100],[101],[102],[103],[104])
$ "Seq tiếp theo của A" = 100+5 = 105 $
#sub[ACK là byte đầu tiên còn thiếu của bên kia]
*Acknowledgement number:* the next byte expected from the other side. B đã nhận đủ đến 104, nên trả ACK 105. Giả sử dữ liệu của B bắt đầu tại 700.
#tab((1fr,.8fr,.8fr,.7fr,2fr),[Chiều],[Seq],[ACK],[Len],[Ý nghĩa],[A → B],[100],[700],[5],[A gửi HELLO.],[B → A],[700],[105],[2],[B vừa xác nhận, vừa gửi OK.],[A → B],[105],[702],[0],[A chỉ xác nhận OK.],[A → B],[105],[702],[3],[A gửi ba byte mới.])
#tip[Hai dòng cuối có cùng Seq vì ACK thuần không chiếm byte nào. Gói vừa xác nhận vừa gửi dữ liệu gọi là piggybacking.]
#sub[Quy tắc nào làm Seq tăng?]
#tab((1.1fr,2.8fr),[Loại gói],[Cách ghi],[Dữ liệu mới],[Cộng số byte payload, bỏ qua header.],[ACK thuần],[Không tăng.],[SYN hoặc FIN],[Cộng 1 cho mỗi cờ.],[Gửi lại],[Dùng số byte cũ. Không cộng lần hai.])
#warn[Nhìn đúng chiều. B gửi 2 byte làm Seq của B tăng 2, không làm Seq của A tăng. Nếu có gap, mở trang 10.]
#sub[Bắt tay và đóng kết nối]
A → B SYN x   /   B → A SYN y, ACK x+1   /   A → B Seq x+1, ACK y+1. Mỗi bên đóng chiều gửi bằng FIN riêng; ACK và FIN có thể gộp.
#head(9)
#sub[Exercises 3 · A và B đều bắt đầu dữ liệu tại 0 · B3 bị mất]
† Giả định đề bỏ qua SYN, số đầu là Seq của byte dữ liệu đầu. Bảng dùng quy ước đếm ACK lặp của bài tập. Đọc từ trên xuống. Mỗi dòng ghi thông tin *lúc gửi*.
#tab((.65fr,1fr,.65fr,.7fr,.65fr,2.25fr),[Bước],[Gói],[Seq],[ACK],[Len],[Vì sao?],[1],[A1 →],[0],[0],[20],[A gửi byte 0–19],[2],[← B1],[0],[20],[10],[B chờ 20, gửi 0–9],[3],[A2 →],[20],[10],[30],[A chờ B10],[3],[A3 →],[50],[10],[30],[A gửi đến 79],[4],[← B2],[10],[80],[20],[B gửi 10–29],[4],[← B3 ×],[30],[80],[20],[Mất 30–49],[5],[A4 →],[80],[*30*],[40],[ACK gốc cho B2],[6],[← B4],[50],[120],[30],[A nhận 50–79, còn gap],[7],[A5 →],[120],[*30*],[20],[Lặp 1],[7],[A6 →],[140],[*30*],[20],[Lặp 2],[7],[A7 →],[160],[*30*],[20],[Lặp 3],[8],[← B3 lại],[*30*],[*180*],[20],[Giữ Seq cũ, ACK mới])
#tip[B3 mất nhưng B4 vẫn bắt đầu ở 50. B đã dùng các số 30–49 khi gửi lần đầu. Gửi lại B3 không tạo thêm 20 byte mới.]
#sub[Why does B retransmit B3 rather than B4?]
Under the exercise convention, A4 acknowledges all bytes through 29. A5, A6 and A7 repeat ACK 30. The earliest missing byte is 30, so B retransmits B3 before timeout. B has received A’s bytes through 179, hence ACK 180.
#sub[Đổi đề: nếu B4 đã được giữ lại?]
A nhận bù B3 → đủ 0–79 → ACK 80. Nếu B4 không được giữ, A mới có 0–49 → ACK 50. Nếu A chỉ gửi hai ACK lặp, chưa đủ ba lần để áp dụng fast retransmit theo slide.
#warn[† Trong TCP thực tế, ACK mang dữ liệu không mặc nhiên là duplicate ACK theo định nghĩa chặt của RFC 5681 §2. Khi dùng bảng trên, ghi rõ quy ước giản lược của bài.]
#head(10)
#sub[Exercises 4 · A2 tới trễ, A3 đến trước · † bỏ SYN]
#tab((1.1fr,.7fr,.7fr,.65fr,2.35fr),[Gói],[Seq],[ACK],[Len],[Dữ liệu và thứ tự nhận],[A1 →],[500],[1200],[100],[B nhận 500–599],[← B1],[1200],[600],[50],[A nhận 1200–1249],[A2 →],[600],[1250],[60],[600–659 đang trên đường],[A3 →],[660],[1250],[80],[B giữ 660–739],[← ACK],[1250],[*600*],[0],[B vẫn thiếu byte 600],[A2 tới],[—],[—],[—],[B có đủ 500–739],[← B2],[*1250*],[*740*],[40],[B gửi 1250–1289],[A4 →],[740],[1290],[120],[A gửi tới 859],[← B3],[1290],[860],[60],[B gửi tới 1349])
#tip[Chỉ ACK không tốn số thứ tự, nên Seq của B2 vẫn là 1250. A2 tới nơi không có nghĩa là A đã gửi A2 lần thứ hai.]
#sub[Exercises 5 · A5 mất, A6 tới · † A gửi từ 100, B từ 300]
A1 dài 40 → B1 trả ACK 140 kèm 30 byte. A2, A3, A4 dài 50, 50, 100 → B2 có Seq 330, ACK 340 và 40 byte. A5 và A6 đều ACK 370.
#tab((1fr,1.15fr,1.4fr,1.45fr),[Sự kiện],[Bytes A],[B đã giữ],[B còn chờ],[A5 mất],[340–419],[100–339],[340],[A6 tới],[420–499],[Thêm 420–499],[340],[A5 gửi bù],[340–419],[Đủ 100–499],[*500*])
*Model answer.* ACK 340 identifies the first missing byte, not the largest sequence number seen. Once the gap is filled, the cumulative ACK covers the buffered segment too.
#sub[† Nếu đề đưa Seq của SYN thay vì byte đầu]
SYN 500 → SYN-ACK 1200, ACK 501 → ACK 1201, Seq 501. A gửi 100 byte từ 501 đến 600, B chờ 601. FIN tại 601 được ACK bằng 602. SYN và FIN mỗi cờ chiếm một vị trí.
#warn[Do not add one twice. A data segment already labeled Seq 500 starts at 500.]
#head(11)
#sub[Exercises 1 · N = 4, gói 2 mất, receiver GBN bỏ gói lệch thứ tự]
#tab((2fr,1.1fr,1.6fr),[Sự kiện ở sender],[Cửa sổ sau đó],[Hành động],[Gửi 0–3],[0  1  2  3],[Chờ ACK],[ACK 0],[1  2  3  4],[Gửi 4],[ACK 1],[2  3  4  5],[Gửi 5],[ACK 1 lặp ba lần],[2  3  4  5],[Không trượt],[Timeout 2],[2  3  4  5],[Gửi lại 2, 3, 4, 5],[ACK 2],[3  4  5  6],[Gửi 6],[ACK 3],[4  5  6  7],[Gửi 7],[ACK 4],[5  6  7  8],[Gửi 8],[ACK cuối 8],[9  10  11  12],[Đã ACK đến 8])
#tip[Mép phải = base + N − 1. B nhận gói chưa đủ để dịch cửa sổ A; phải đợi ACK tới A. Không áp quy tắc ba ACK trùng của TCP cho GBN.]
#sub[Đổi sang Selective Repeat]
SR buffers packets 3, 4 and 5 and acknowledges each individually. The sender marks all three, but base stays at 2. Only packet 2 times out. When ACK 2 arrives the sender advances to 6; the receiver can deliver 2–5 in order once 2 arrives.

† With k bits, sequence space is $2^k$. SR needs disjoint old and new windows: $2N <= 2^k$. For k = 3, maximum N is 4. GBN with a one-packet receive window can use at most 7.
#sub[† Minimum window for target utilization]
Assume negligible ACK transmission, no losses, L = 8,000 bits, R = 1 Gb/s and RTT = 30 ms. One transmission takes 0.008 ms. To keep utilization at least 80%:
$ N >= (0.8 times (30+0.008))/0.008 = 3000.8 $
*Answer: 3001 packets.* Full utilization needs 3751. For N = 1, utilization = 0.008 / 30.008 ≈ 0.0267%.
#warn[GBN ACK 1 includes packet 1. TCP ACK 1 expects byte 1. Round a minimum window up, never down.]
$ U = min(1,(N L/R)/("RTT"+L/R)) quad "stop-and-wait:" N=1 $
#head(12)
#tip[Đề hỏi chờ bao lâu → dùng RTT. Hỏi gửi thêm bao nhiêu byte → dùng cửa sổ. Đây là hai phép tính riêng.]
#sub[TimeoutInterval: thời gian chờ trước khi gửi lại]
*SampleRTT* measures the time between sending a segment and receiving its ACK. Ignore retransmitted samples in the slide model. A short timeout causes unnecessary retransmissions; a long one delays recovery.

† EstimatedRTT cũ = 100 ms, DevRTT cũ = 10 ms, SampleRTT = 140 ms. Với $alpha=1/8$ và $beta=1/4$:
$ E_"new" = (7 E_"old" + "SampleRTT")/8 = (700+140)/8 = 105 "ms" $
$ D_"new" = (3 D_"old" + abs("SampleRTT" - E_"new"))/4 $
$ = (30+abs(140-105))/4 = 16.25 "ms" $
$ "TimeoutInterval" = E_"new" + 4 D_"new" = 170 "ms" $
#tip[Dùng 105 vừa tính khi lấy trị tuyệt đối. Đừng lấy 140 trừ 100.]
#sub[Flow control: máy nhận còn chỗ không?]
*rwnd* is the receive window advertised by the receiver. *cwnd* is the sender’s congestion window. The smaller window limits outstanding data.
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
$ "InFlight" = "LastByteSent" - "LastByteAcked" $
$ "Sendable" = max(0,min("rwnd","cwnd")-"InFlight") $
† rwnd = 6000 B, cwnd = 4 MSS, MSS = 1000 B. Sender đã gửi 2500 B chưa được xác nhận.
$ min(6000,4000)-2500 = 1500 "B" $
#warn[Không trừ InFlight hai lần. Cửa sổ giới hạn tổng dữ liệu chưa được ACK, không phải số byte được phép gửi thêm.]
#head(13)
#sub[† Tìm round gửi segment thứ k · ssthresh = 8 MSS]
Mỗi dòng là đầu một RTT. Cửa sổ được dùng hết, một ACK cho mỗi segment đầy MSS, chưa mất gói. Cộng dồn *trước khi* tính cwnd vòng sau.
#tab((.75fr,1fr,1.1fr,1.25fr,1.65fr),[RTT],[cwnd],[Số gói cộng dồn],[Số thứ tự gói],[Quy tắc kế],[1],[1],[1],[1],[Slow start → 2],[2],[2],[3],[2–3],[Slow start → 4],[3],[4],[7],[4–7],[Slow start → 8],[4],[8],[15],[8–15],[Avoidance → 9],[5],[9],[24],[16–24],[Avoidance → 10],[6],[10],[34],[25–34],[Avoidance → 11],[7],[11],[45],[35–45],[Avoidance → 12],[8],[12],[57],[46–57],[Có mất gói])
#tip[Gói thứ 31 thuộc vòng 6 vì 24 < 31 ≤ 34. Đây là số thứ tự segment trong bài đồ thị, không phải Seq theo byte của TCP.]
#sub[Loss at 12 MSS · phân biệt thời điểm hỏi]
#tab((2fr,.9fr,.9fr,1.3fr),[Sự kiện],[ssthresh],[cwnd],[State],[Reno: dup thứ 3],[6],[9],[Fast recovery],[Thêm 1 dup],[6],[10],[Fast recovery],[ACK mới phủ gap],[6],[6],[Avoidance],[Thay vào đó: timeout],[6],[1],[Slow start],[Tahoe: 3 dup],[6],[1],[Slow start])
*Why?* Duplicate ACKs indicate that later segments are still arriving. A timeout provides less evidence of progress, so the sender restarts more conservatively.
#sub[† Tính lượng data được gửi thêm]
RcvBuffer = 9000 B. LastByteRcvd = 8500, LastByteRead = 3000. cwnd = 4 MSS, MSS = 1000 B. LastByteSent = 12500, LastByteAcked = 10000.
$ "rwnd" = 9000 - (8500-3000) = 3500 "B" $
$ "room" = min(3500,4000) - (12500-10000) = 1000 "B" $
#warn[rwnd limits receiver overflow; cwnd responds to network congestion. Ngưỡng mới lấy từ cwnd ngay trước mất, không lấy một nửa ngưỡng cũ.]
#tip[Slow start: +1 MSS mỗi ACK mới. Congestion avoidance: tăng xấp xỉ 1 MSS mỗi RTT, tức MSS²/cwnd mỗi ACK mới. Tahoe về 1 MSS khi timeout hoặc khi nhận ba ACK trùng.]
#head(14)
#sub[Đọc FSM · event ở trên, action ở dưới mũi tên]
#tab((.7fr,1.7fr,2.1fr),[Bản],[Vấn đề],[Cách xử lý],[1.0],[Perfect channel],[Send once, deliver],[2.0],[Bit errors],[Checksum, ACK / NAK],[2.1],[Corrupt feedback],[Resend; Seq 0/1 lọc bản trùng],[2.2],[Không dùng NAK],[ACK gói tốt gần nhất],[3.0],[Mất data hoặc ACK],[Timer hết → gửi lại, restart])
#tip[Đang chờ ACK 1 mà nhận ACK 0: 2.2 gửi lại gói 1 ngay; 3.0 bỏ qua, vẫn chạy timer. Nếu ACK mất, bên nhận có thể đã giao dữ liệu rồi.]
*Short answer.* A sequence number lets the receiver recognize a retransmission and acknowledge it again without delivering duplicate data to the application. A timer lets the sender recover when no feedback arrives.
#sub[Internet checksum · one’s complement]
#tab((1.55fr,1.45fr,1.45fr),[Bước],[Giá trị],[Thao tác],[Word 1],[`1110 0110 0110 0110`],[Cộng nhị phân],[Word 2],[`1101 0101 0101 0101`],[Giữ bit nhớ],[Raw sum],[`1 1011 1011 1011 1011`],[Carry = 1],[Wraparound],[`1011 1011 1011 1100`],[Cộng 1 ở cuối],[Checksum],[`0100 0100 0100 0011`],[Đảo mọi bit])
#tip[Receiver cộng cả checksum bằng phép cộng bù một. Toàn bit 1 → no error detected. CRC dùng XOR, không có carry.]
#sub[Demultiplexing · hai máy cùng gửi đến B:80]
† A:9157 → B:80 and C:9157 → B:80 differ in source IP. TCP assigns distinct connected sockets using the 4-tuple. In the slide’s UDP model, datagrams to the same destination port on B can use one socket.

*Why UDP?* No connection setup and a small header reduce overhead. A live application may prefer timely playback over waiting for late retransmissions. Neither TCP nor UDP guarantees a deadline or minimum throughput.
#warn[UDP Length includes the 8-byte header. TCP Seq advances by data bytes, not the IP or TCP header length.]
#head(15)
#tip[Đề cho số host → tìm dòng đầu tiên đủ chỗ trong cột Host. Đề cho sẵn IP/prefix → tìm đúng dòng prefix rồi đọc mask.]
#sub[Bảng tra subnet IPv4]
#tab((.8fr,1.7fr,.95fr,.95fr),[Prefix],[Subnet mask],[Địa chỉ],[Host dùng được],[/30],[255.255.255.252],[4],[2],[/29],[255.255.255.248],[8],[6],[/28],[255.255.255.240],[16],[14],[/27],[255.255.255.224],[32],[30],[/26],[255.255.255.192],[64],[62],[/25],[255.255.255.128],[128],[126],[/24],[255.255.255.0],[256],[254],[/23],[255.255.254.0],[512],[510],[/22],[255.255.252.0],[1024],[1022],[/21],[255.255.248.0],[2048],[2046],[/20],[255.255.240.0],[4096],[4094],[/19],[255.255.224.0],[8192],[8190],[/18],[255.255.192.0],[16384],[16382],[/17],[255.255.128.0],[32768],[32766],[/16],[255.255.0.0],[65536],[65534])
#sub[† Một LAN cần 63 địa chỉ host. Chọn /26 hay /25?]
A /26 has 64 addresses but only 62 usable host addresses. A /25 provides 126 usable addresses. Therefore the smallest suitable block is *a /25*.
#tip[Trừ 2 vì địa chỉ đầu là network, địa chỉ cuối là broadcast. Nếu đề yêu cầu 62 máy tính và một gateway riêng thì phải tính 63 host.]
#sub[Nếu không có dòng cần tra]
Chọn số bit host h nhỏ nhất sao cho $2^h - 2 >= H$. Prefix bằng $32-h$. Bảng áp dụng cho subnet IPv4 thông thường; các bài WAN ở đây dùng /30.
#warn[Đã biết prefix và muốn tìm IP đầu, IP cuối? Xem trang 16. Cần chia nhiều mạng lớn nhỏ khác nhau? Xem trang 18.]
#head(16)
#lesson("4b-17b","4.10   Subnet masks and binary AND",[*Network address = IP AND mask*. Set every host bit to zero for the network and to one for the directed broadcast.],[Phép AND chỉ ra 1 khi cả hai bit là 1. Mask giữ nguyên phần mạng và xóa phần host.],[*Example.* 172.16.2.160/26. Mask = 255.255.255.192. The first three octets remain unchanged.
#tab((1.3fr,1fr,1fr),[Last octet],[Bits],[Decimal],[Address],[10100000],[160],[Mask],[11000000],[192],[AND],[10000000],[128],[Host bits all 1],[10111111],[191])
$ h = 32-26 = 6 quad "usable" = 2^6 - 2 = 62 $
#vn[Network 172.16.2.128. Host .129–.190. Broadcast .191. Đếm cả hai đầu: 190 − 129 + 1 = 62.]], [The given IP generally is not the network address.])
#lesson("4b-22a","4.11   Block size: a faster calculation",[Find the first octet where the mask is not 255. The step is *256 minus that mask octet*. Round the address octet down to a multiple of the step. †],[Nếu octet đang xét không phải octet cuối, đặt mọi octet phía sau về 0 cho network hoặc 255 cho broadcast.],[*† Example across an octet.* 172.16.37.211/20. There are four prefix bits in octet three. Its mask is 240. The step is 16.
$ "network octet" = floor(37/16) times 16 = 32 $
$ "last octet-three value" = 32+16-1 = 47 $
Network 172.16.32.0. Broadcast 172.16.47.255. Hosts 172.16.32.1 through 172.16.47.254. Capacity = 4094.
#vn[Thử /29 với 192.168.20.121: bước 8, 120 ≤ 121 < 128. Network .120, broadcast .127, dùng .121–.126.]], [248 is a mask octet, not a valid IPv4 prefix length. Write /29 for 255.255.255.248.])

#extra(13)

#head(17)
#lesson("4b-26b","4.12   Count subnets and borrow bits",[A subnet contains interfaces that can reach one another without passing through an intervening router.],[Tưởng tượng tháo từng router ra khỏi hình nhưng giữ các đầu dây. Mỗi cụm kết nối còn lại là một subnet. Đường nối hai router cũng phải được tính.],[*Fixed-length subnetting [4b-11–14, 23, 26–27].* Borrow b host bits from a parent /p. Each child has the same prefix p + b.
$ "† need 20 subnets:" quad 2^4 < 20 <= 2^5 $
$ "/24 parent" quad 24+5 = 29 quad 2^3-2 = 6 "hosts each" $
*Check both constraints.* If each subnet also needs ten usable addresses, /29 is too small. Twenty /28 blocks require 320 addresses. A /24 has only 256.
#vn[Đếm host gồm cả cổng router nếu đề chưa tính gateway. Không cộng gateway hai lần.]], [Borrowed bits count subnets. Remaining host bits determine hosts per subnet.])
#lesson("4b-30a","4.14   Longest prefix and aggregation",[*Longest prefix match*: among matching entries choose the one with the most matching prefix bits. Aggregation combines aligned ranges with a shared prefix.],[Đọc địa chỉ đích trước. Gạch các dòng không khớp, sau đó mới so độ dài prefix. /0 khớp mọi nơi nhưng đứng cuối ưu tiên.],[*Destination 128.143.137.0.* The first four bits match 128.0.0.0/4. The second octet 143 starts with 1, matching 128.128.0.0/9. Octet three, 137, also starts with 1, matching 128.143.128.0/17. Select *interface 1*.

*† Correction for slide 4b-30.* A /15 advances by two in octet two. 128.142.0.0/15 spans 128.142.0.0 through 128.143.255.255. It does not include 128.144.0.0.
#vn[Hai mạng /16 liền nhau chưa chắc gộp đúng thành /15. Octet thứ hai của mạng đầu phải chẵn.]], [The slide incorrectly combines 128.143 and 128.144 into 128.142.0.0/15. The longest-match table is a separate question.])

#extra(14)

#head(18)
#lesson("4b-28b","4.13   VLSM: largest requirement first",[*Variable Length Subnet Mask* allows different prefix lengths. Allocate the largest aligned blocks first and check that no ranges overlap.],[Mạng gốc 192.168.10.0/24. Với 60 host, 32 địa chỉ không đủ. Chọn khối 64, tức /26. Khối sau bắt đầu ở .64.],[#tab((1.45fr,.8fr,1fr,1.2fr,.8fr),[LAN],[Need],[Network],[Hosts],[Bcast],[Perth],[60],[.0/26],[.1–.62],[.63],[Kuala Lumpur],[28],[.64/27],[.65–.94],[.95],[Sydney],[12],[.96/28],[.97–.110],[.111],[Singapore],[12],[.112/28],[.113–.126],[.127])
*WAN.* Allocate .128/30, .132/30 and .136/30. The first link uses .129 and .130; its broadcast is .131.
#vn[Lấy broadcast + 1 làm ứng viên, rồi kiểm tra nó có chia hết cho kích thước khối mới không.]], [Twelve hosts need sixteen total addresses. A /29 gives only six usable addresses.])
#lesson("4b-31b","4.16   Homework: 500 hosts and four WANs",[Parent *172.16.0.0/12*. Count four LANs plus the four edges of the square. Use /30 for each point-to-point link in this exercise.],[500 host cần 9 bit vì 256 − 2 không đủ còn 512 − 2 = 510. /23 đầu tiên chiếm cả 172.16.0.x và 172.16.1.x.],[*† One solution. Prefix 172.16 is omitted below.*
#tab((.7fr,1fr,1.1fr,1.6fr,1fr),[LAN],[Need],[Network],[Hosts],[Bcast],[A],[500],[0.0/23],[0.1–1.254],[1.255],[B],[200],[2.0/24],[2.1–2.254],[2.255],[C],[100],[3.0/25],[3.1–3.126],[3.127],[D],[50],[3.128/26],[3.129–3.190],[3.191])
*WANs in 172.16.3.* A–C .192/30, C–D .196/30, D–B .200/30, B–A .204/30. Assign the two middle addresses of each block to its endpoints.
#vn[Ví dụ B–A: network .204, hai cổng .205 và .206, broadcast .207.]], [Starting B at 172.16.1.0 would overlap A.])

#extra(15)

#head(19)
#lesson("4a-19a","4.4   Read an IPv4 datagram",[*Total length* includes header and data. *TTL* limits lifetime. *Protocol* identifies the upper-layer protocol at delivery.],[Đọc từng hàng 32 bit. Địa chỉ đích dùng chọn đường. Trường protocol giúp máy đích biết giao cho TCP hay UDP; nó không phải port.],[*Fields.* Version identifies IPv4. Header length counts 32-bit words. With no options the header has five words. Identification, flags and fragment offset describe fragmentation. The IPv4 checksum covers the header.
$ "† header" = 5 times 4 = 20 "bytes" $
$ "IP payload" = 1500 - 20 = 1480 "bytes" $
$ "TCP data" = 1480 - 20 = 1460 "bytes" $
#vn[Mỗi router giảm TTL, nên checksum của header phải được cập nhật. Switch lớp 2 không giảm TTL.]], [Fragmentation splits the IP payload, including any transport header. Do not subtract TCP twice.])
#lesson("4a-20a","4.5   Fragmentation and reassembly",[Every fragment has its own IP header. Offsets count *eight-byte units* from the start of the original payload. Reassembly occurs at the destination.],[Đề cho 4.000 byte là tổng độ dài. Trừ header một lần để tìm dữ liệu gốc. Sau khi chia mới cộng header vào từng mảnh.],[Assume fragmentation allowed, header H = 20 B, MTU = 1,500 B. All non-final payloads must be multiples of eight.
$ P = 4000 - 20 = 3980 quad M = 8 floor((1500-20)/8) = 1480 $
#tab((1fr,1fr,1fr,1fr,.6fr),[Data bytes],[Payload],[Length],[Offset],[MF],[0–1479],[1480],[1500],[0],[1],[1480–2959],[1480],[1500],[185],[1],[2960–3979],[1020],[1040],[370],[0])
#vn[2960 ÷ 8 = 370. Ba mảnh giữ cùng ID. Kiểm tra tổng payload = 3980 và tổng length = 4040 do thêm hai header.]], [MF = 0 marks the last fragment. Do not use total fragment length to compute offset.])

#extra(16)

#head(20)
#lesson("4a-22a","4.6   DHCP: configuring a new host",[*Dynamic Host Configuration Protocol* lets a host obtain an address when joining a network. The assignment is a lease.],[Máy vừa vào mạng chưa có IP để sử dụng và chưa biết server. Nó phát lời hỏi trong LAN, nhận đề nghị, chọn và chờ xác nhận.],[*DORA † mnemonic.* Discover: client UDP 68 to server 67, initially 0.0.0.0 to 255.255.255.255. Offer: proposed address and lease. Request: client indicates its selection. ACK: server confirms configuration.

*More than an address.* The host can learn the subnet mask, first-hop router and DNS server. The mask tells it which destinations are local. The gateway carries traffic elsewhere. DNS resolves names.

*Allocation hierarchy.* An organization can obtain a prefix from its ISP and assign addresses within it. This differs from a laptop obtaining one lease.
#vn[Đọc transaction ID để nối lời đáp với yêu cầu. Không mặc định mọi lần gia hạn đều phải phát broadcast đủ bốn bước.]], [DHCP supplies configuration. ARP resolves a local next-hop address.])
#lesson("4a-26b","4.7   NAT: follow both directions",[Many private endpoints can share one public IPv4 address. A *NAT translation table* records the bindings needed for returning traffic.],[Ghi IP và port trước khi ra router. Sau đó đảo chiều để xem server thực sự gửi về đâu.],[*Outbound.* Internal source 10.0.0.1:3345 becomes 138.76.29.7:5001. Destination stays the external server. Store the public-to-private mapping.

*Inbound.* The reply targets 138.76.29.7:5001. Look up the binding and replace the destination with 10.0.0.1:3345. A second internal client may use the same private port but a different translated port.

*Trade-off.* NAT conserves public addresses and hides local renumbering. It requires state, touches transport fields and complicates end-to-end connectivity.
#vn[Private IPv4: 10.0.0.0/8, 172.16.0.0/12 và 192.168.0.0/16. Không phải mọi địa chỉ 172 đều private.]], [Rewrite the source on the way out and the destination on the way back.])

#extra(17)

#head(21)
#tip[Đọc đề theo thứ tự một gói đi qua router: tra cổng → chuyển qua bên trong router → chờ → gửi.]
#sub[Forwarding khác routing ở đâu?]
*Forwarding* moves a packet from a router’s input to the appropriate output using a forwarding table. *Routing* determines the paths taken through the network.

The *data plane* works locally at each router. The *control plane* provides network-wide logic. Traditional routing distributes that work among routers. SDN can use a logically centralized controller.
#sub[Gói bị kẹt ở đâu?]
#tab((1.2fr,2.7fr),[Vị trí],[Dấu hiệu],[Input port],[Gói vào nhanh hơn switching fabric có thể chuyển.],[Switching fabric],[Chuyển qua memory, shared bus hoặc interconnection network.],[Output port],[Gói đến cổng ra nhanh hơn link có thể phát.])
*Head-of-line blocking:* a packet at the front of an input queue can prevent a later packet from using an otherwise available output.
#tip[† Gói đầu cần cổng 1 đang bận. Gói sau muốn đi cổng 2 đang rảnh nhưng không thể vượt lên. Đây là HOL blocking.]
#sub[Scheduling: gói nào được gửi trước?]
#tab((1.15fr,2.8fr),[Tên],[Quy tắc],[FCFS],[Đến trước phục vụ trước.],[Priority],[Chọn lớp ưu tiên cao nhất còn gói.],[Round Robin],[Lần lượt qua từng lớp còn gói.],[WFQ],[Chia dung lượng theo trọng số của các lớp đang hoạt động.])
† Ba lớp luôn có dữ liệu, trọng số 1, 2, 3 trên link 12 Mb/s. Lớp thứ hai nhận:
$ 2/(1+2+3) times 12 = 4 "Mb/s" $
#warn[Buffer management chọn giữ hay bỏ gói. Scheduling chọn gói tiếp theo. Dung lượng đệm theo quy tắc slide: RTT × C, hoặc chia thêm cho $sqrt(N)$ khi có N luồng.]
#head(22)
#lesson("5-13a","5.2   Dijkstra: build a table from u",[*N′* contains finalized nodes. *D(b)* is the current best cost to b; *p(b)* is its predecessor. Finalize the smallest tentative cost, then relax its neighbors.],[Đọc ô 4,x là chi phí 4 và đến từ x. Chỉ thay cả số lẫn chữ khi tìm được đường tốt hơn.],[*Start.* From u: x = 1, v = 2, w = 5, y and z unknown. Choose x.
$ D(w) = min(5,1+3) = 4 quad D(y) = 1+1 = 2 $
*Tie.* Both y and v cost 2. Choose y as in the slide. Via y:
$ D(w) = min(4,2+1) = 3 quad D(z) = 2+2 = 4 $
Finalize v, w and z. No remaining path improves these labels. Trace z ← y ← x ← u. The path from u costs 4 and starts via x.
#vn[Chọn v trước y cũng hợp lệ nếu đề không quy định. Phải nhất quán khi điền từng dòng.]], [Choose the smallest total D, not the smallest edge adjacent to the last node.])

#extra(23)

#head(23)
#lesson("5-16b","5.4   Distance vector: Bellman–Ford",[For each possible first hop v, add the local cost to v and v’s advertised distance to the destination. Choose the minimum.],[Mỗi hàng xóm báo quãng còn lại của riêng họ. Bạn phải cộng đoạn từ mình đến hàng xóm ấy trước khi so sánh.],[ $ D_x(y) = min_(v in N(x)) {c(x,v)+D_v(y)} $
*Slide example.* From u to z, test v, x and w in that order.
#tab((1fr,1fr,1fr,1fr),[Via],[Local],[Advertised],[Total],[v],[2],[5],[7],[x],[1],[3],[*4*],[w],[5],[3],[8])
*Answer.* Choose x. The next hop is the neighbor attaining the minimum. When an estimate changes, notify neighbors.
#vn[Đề hỏi sau một vòng đồng bộ: dùng toàn bộ vector vòng trước, không lấy ô vừa sửa của router khác trong cùng vòng.]], [The smallest advertised distance alone need not give the cheapest total.])
#lesson("5-25b","5.5   Convergence and count-to-infinity",[*Good news travels fast*. After a cost increase, stale estimates may cause a loop and a slow sequence of rising distances.],[Trước khi cạnh x–y tăng giá, z đi tới x qua y. Khi y nghe z báo 5, y chưa biết đường ấy lại quay qua chính mình.],[*Read the slide.* Cost x–y rises from 4 to 60. Link y–z costs 1. The stale estimate at z is 5. So y adopts 6 via z. Then z adopts 7 via y, then y adopts 8. Eventually the alternative direct route z–x costing 50 becomes preferable for z.

*Compare.* LS floods link information and computes routes locally. Basic Dijkstra takes quadratic time. DV sends vectors only to neighbors; convergence depends on the changes. A bad link cost in LS differs from a bad path estimate propagated by DV.
#vn[Vòng lặp xảy ra vì cả hai tin rằng bên kia có đường tốt độc lập. Không phải vì cộng sai.]], [The example has a finite alternative path. The numbers need not literally grow forever.])

#extra(24)

#head(24)
#lesson("5-33b","5.7   BGP: learn and advertise prefixes",[*eBGP* learns external reachability from neighboring ASes. *iBGP* distributes that information inside an AS. BGP is a path-vector protocol.],[Học đường từ AS khác, phổ biến đường đó trong AS mình, rồi dùng định tuyến nội bộ để tới cổng ra.],[*Route = prefix + attributes.* AS-PATH lists the ASes traversed by an advertisement. NEXT-HOP identifies where to reach the external route. An AS can reject a route containing itself.

*† Read an advertisement.* AS3 originates prefix X. AS2 learns AS3, X and may advertise AS2 AS3, X to AS1. AS1 now knows a possible AS path, not the full list of routers inside AS2.

*Session messages over TCP.* OPEN starts a session; UPDATE advertises or withdraws routes; KEEPALIVE maintains the session; NOTIFICATION reports an error or closes it.
#vn[AS-PATH cho biết chuỗi AS. NEXT-HOP là địa chỉ cần tới, không phải số lượng AS.]], [iBGP distributes external routes. It does not replace OSPF’s internal path computation.])
#lesson("5-37b","5.8   BGP policy and hot potato",[Choose by *local preference*, then shortest *AS-PATH*, then closest *NEXT-HOP*, followed by other tie-breakers in the slide model.],[So từng tiêu chí theo thứ tự. Chỉ xét tiêu chí tiếp theo khi các tuyến còn lại hòa nhau.],[*† Three possible exits for the same prefix.*
#tab((1fr,1fr,1fr,1fr),[Exit],[Preference],[AS count],[IGP cost],[A],[90],[1],[2],[B],[120],[3],[8],[C],[120],[3],[4])
Eliminate A despite its short path. B and C tie on preference and AS count. Choose C: lower internal cost. This is *hot potato routing*.

*Policy.* An AS may decline to advertise a route to avoid carrying transit traffic. Intra-AS routing emphasizes performance; inter-AS routing must account for policy and scale.
#vn[Nếu B chỉ qua 2 AS, B thắng trước khi xét chi phí nội bộ.]], [Hot potato minimizes internal cost to an eligible exit, not total end-to-end delay.])

#extra(25)

#head(25)
#tip[† Bài tổng hợp: laptop vừa vào LAN, chưa có thông tin lưu sẵn. DNS và web server ở ngoài subnet. Ví dụ dùng HTTP trên TCP.]
#sub[Đi theo thứ tự, mỗi bước lấy một thông tin]
#tab((1.15fr,1.6fr,2fr),[Giao thức],[Câu hỏi],[Kết quả],[DHCP],[Máy tôi dùng IP nào?],[IP, mask, gateway và DNS server.],[ARP],[Gửi frame đầu cho ai?],[MAC của cổng gateway trong LAN.],[DNS],[Tên web ứng với IP nào?],[Địa chỉ máy chủ web.],[TCP],[Hai đầu sẵn sàng chưa?],[SYN → SYN-ACK → ACK.],[HTTP],[Lấy tài nguyên nào?],[GET → response chứa HTML.])
#sub[Vì sao ARP có thể xảy ra trước DNS?]
The DNS server is outside the local subnet. Before sending the DNS query, the host needs the gateway’s MAC address to deliver the first frame. ARP resolves that local address, not the web server’s IP.
#tip[Nếu DNS server cùng subnet, máy hỏi MAC của chính DNS server. Nếu đã có bản ghi phù hợp còn hạn, có thể không cần phát ARP mới.]
#sub[Dữ liệu được gọi là gì ở mỗi tầng?]
#tab((1.25fr,1fr,2fr),[Layer],[Đơn vị],[Chức năng],[Application],[Message],[HTTP request, DNS query.],[Transport],[Segment],[Process-to-process delivery.],[Network],[Datagram],[Host-to-host forwarding.],[Link],[Frame],[Transfer between neighbors.],[Physical],[Bits],[Tín hiệu trên môi trường truyền.])
*Encapsulation.* The sending host adds headers as data travels down the stack. A router removes the incoming frame and builds a new one for the next link.
#warn[Không phải lần mở trang nào cũng phát đủ năm loại gói. Kiểm tra lease, cache, kết nối sẵn có và giả định giao thức của đề.]
#head(26)
#lesson("6-7a","6.1   Frames, NICs and parity",[The link layer transfers a datagram between *physically adjacent nodes*. A network interface card implements framing and much of link access and error detection.],[Một datagram có thể qua nhiều loại link. Từng chặng tự đóng frame, kiểm tra lỗi và tháo frame trước khi chuyển tiếp.],[*Services.* Framing, medium access, error detection and sometimes local reliable delivery or flow control. Half duplex permits both directions at different times; full duplex permits simultaneous exchange.

*† Even parity.* Data 1011 has three ones. Append 1 to make four. A single flipped bit changes parity. Two flips can preserve parity.

*Two dimensions.* Compute parity for every row and column. If row 2 and column 3 alone fail under a single-bit-error assumption, flip their intersection. This locates the error, unlike a single parity bit.
#vn[Đếm số bit 1, không cộng giá trị thập phân. Kiểm tra đề yêu cầu even hay odd.]], [Detection and correction are different capabilities.])
#lesson("6-8b","6.2   CRC: why append zeros?",[A generator G of length $r+1$ defines an r-bit *remainder*. Choose R so the transmitted bit string divides by G with zero remainder.],[Thêm r số 0 để chừa chỗ chứa phần dư. Chia bằng XOR: giống nhau ra 0, khác nhau ra 1, không mượn và không nhớ.],[*Slide example.* D = 101110, G = 1001. Append three zeros. Align the leading 1 of G with the current leading 1. Each line shows what remains after XOR.
#align(center)[`101110000 → 001010000 → 000011000`\ `000011000 → 000001010 → 000000011`]
The remainder is *011*. Send *101110011*. The receiver divides this complete string by 1001, without adding more zeros.
#vn[Giữ đủ ba bit. Giá trị 11 và 011 bằng nhau về số học nhưng khác độ dài trường CRC.]], [A zero remainder means no error was detected, not proof of error-free delivery.])

#extra(26)

#sub[CRC · G dài r + 1 bit → giữ đúng r bit dư]
Nối r số 0 vào D. Canh bit 1 đầu của G với bit 1 đầu của phần còn lại. XOR: giống = 0, khác = 1. Lặp đến khi còn dưới r + 1 bit có nghĩa. Gửi D ghép R.

*D = 1010101, G = 10111.* r = 4. Mỗi dòng dưới là kết quả sau một lần XOR.
#tb((1fr,1fr,1fr),[*Trước*],[*G đã dịch*],[*Sau*],[`10101010000`],[`10111000000`],[`00010010000`],[`00010010000`],[`00010111000`],[`00000101000`],[`00000101000`],[`00000101110`],[`00000000110`])
#tip[R = 0110 → gửi 10101010110. Receiver chia thẳng, không nối 0. Dư 0 = no error detected. Parity 1D phát hiện số lẻ bit lỗi; 2D sửa một lỗi ở giao hàng/cột.]
#head(27)
#lesson("6-14b","6.5   Slotted and pure ALOHA",[A slotted transmission succeeds when *exactly one* node transmits in the slot. A particular node and any one node have different probabilities.],[Một máy cụ thể phải gửi, N − 1 máy khác phải im lặng. Nếu không chỉ định máy thắng, nhân thêm N vì có N lựa chọn loại trừ nhau.],[For independent attempts of probability p per node:
$ P_"one named node" = p (1-p)^(N-1) $
$ P_"success" = N p (1-p)^(N-1) $
*† N = 4, p = 1/4.* Success = 0.421875. Idle = 0.31640625. Collision = 1 − idle − success = 0.26171875.

The optimum occurs at p = 1/N. As N grows the maximum approaches 1/e ≈ 0.37. Pure ALOHA can start anytime; its vulnerable interval doubles, giving about 0.18.
#vn[0,37 là giới hạn khi N lớn, không phải trần cứng cho mọi N.]], [A nonempty slot may contain a collision. It need not be successful.])
#lesson("6-17a","6.6   CSMA/CD and binary backoff",[*Carrier sense*: listen before transmitting. *Collision detection*: stop an ongoing transmission when a collision is detected.],[Hai đầu dây cùng nghe thấy rảnh vì tín hiệu bên kia chưa truyền đến. Nghe trước làm giảm va chạm nhưng không loại bỏ hoàn toàn.],[*Shared half-duplex Ethernet.* Sense, send when idle, abort and send a jam signal on collision. After collision m, choose a random integer K from 0 through $2^m - 1$ in the slide model, wait, then sense again.
$ "† m = 3:" quad K in {0,1,2,3,4,5,6,7} $
$ T_"wait" = (K times 512)/R = (4 times 512)/10^8 "s" = 20.48 "µs" $
$ "efficiency" approx 1/(1+5 t_"prop"/t_"trans") $
#vn[512 là số bit times, không phải 512 byte. K = 4 là một khả năng, không phải kết quả bắt buộc.]], [Modern switched full-duplex links do not need collision detection. †])

#extra(27)

#head(28)
#lesson("6-22a","6.7   MAC addresses and ARP",[*ARP* maps an IPv4 address to a link-layer address on the local LAN. An ARP entry includes an IP address, MAC address and lifetime.],[IP có cấu trúc phân cấp. MAC Ethernet thường dài 48 bit, viết thành sáu cặp hex. Địa chỉ MAC dùng giao frame trên chặng hiện tại.],[*Same subnet.* A compares prefixes and determines that B is local. If its ARP cache lacks B’s address, A broadcasts a query to FF:FF:FF:FF:FF:FF. The query names B’s IP. B replies directly to A with its MAC. A caches the mapping.

*† Next packet.* If the entry remains valid, A builds the frame without another broadcast. When the mapping expires it may need to ask again.
#vn[Bảng ARP trên host: IP → MAC. Bảng switch: MAC → port. Đừng điền IP vào cột địa chỉ học được của switch.]], [ARP resolves the chosen local next hop, not a hostname. DNS resolves names.])
#lesson("6-25a","6.8   Remote subnet: IP stays, MAC changes",[When the destination is remote, send the first frame to the *default gateway*. The ultimate IP destination remains the remote host in ordinary routing.],[A biết địa chỉ IP của B ở mạng khác. A không hỏi MAC của B trên LAN mình. Nó hỏi MAC của cổng router cùng LAN.],[*† A → R → B, no NAT.* R has two interfaces: L facing A and R′ facing B. Each has its own MAC.
#tab((1fr,1fr,1fr,1fr,1fr),[Link],[Src IP],[Dst IP],[Src MAC],[Dst MAC],[A → R],[A],[B],[A],[L],[R → B],[A],[B],[R′],[B])
The router removes the input frame, processes the datagram, decreases TTL, performs lookup and constructs a new frame. It can use ARP on its outgoing LAN if necessary.
#vn[Đề có NAT thì kiểm tra thêm địa chỉ IP và port bị đổi. Không được áp dụng máy móc bảng trên.]], [The gateway MAC is the frame destination. The gateway IP is not the destination of this web datagram.])

#extra(28)

#head(29)
#lesson("6-33b","6.10   Switch self-learning and flooding",[*Learn from the source; forward using the destination.* Store the source MAC, incoming interface and time.],[Mỗi dòng đề là một frame mới. Cập nhật bảng trước rồi tra đích. Đừng học vị trí máy chỉ vì tên nó xuất hiện ở ô đích.],[*† Empty switch. A is on port 1, B on 2, C on 3. All ports share one VLAN.*
#tab((1fr,1fr,1.6fr),[Frame],[Learn],[Decision],[A → B],[A:1],[Unknown B → 2 and 3],[B → A],[B:2],[Known A → 1 only],[C → B],[C:3],[Known B → 2 only])
When the destination is known on the incoming port, filter the frame. Old entries age out. Between switches, many source MAC addresses can map to one uplink.
#vn[Hai host phía sau cùng một switch phụ có thể cùng được học ở một port của switch chính.]], [Unknown unicast floods eligible ports except ingress. A known destination on ingress is filtered.])
#lesson("6-38b","6.11   VLANs, trunks and routing",[*Virtual LANs* create separate broadcast domains on shared physical switches. A trunk carries traffic for multiple VLANs.],[Hai máy cùng switch chưa chắc cùng LAN. Hai máy cách nhau một switch vẫn có thể ở cùng VLAN nếu trunk cho phép.],[*Port-based VLAN.* Group access ports by VLAN. A broadcast stays inside its VLAN. A trunk uses an 802.1Q tag to preserve VLAN identity across switches. The tag adds four bytes, including a 12-bit VLAN identifier. A router or layer-3 switch provides inter-VLAN forwarding.

*† Scenario.* A and C are VLAN 10 on different switches. B is beside A but in VLAN 20. A’s ARP broadcast can reach C over a trunk carrying VLAN 10. It does not reach B. To reach B’s subnet A sends to a gateway.
#vn[Trunk giúp mang nhiều VLAN qua một dây. Nó không tự định tuyến giữa các VLAN.]], [Switching within one VLAN and routing between VLANs are different operations.])

#extra(29)
#head(30)
#tip[Cụm in đậm là keyword theo slide; cột trái là gợi ý nhận dạng. Dấu † là phần bổ sung.]
#tab((1.25fr,2.45fr,.6fr),[*Gặp trong câu*],[*Cụm cần nhớ*],[*Slide*],[Internet],[*network of networks*],[1-5],[Protocols define…],[*format, order* of messages … *actions taken*],[1-6],[Transport layer],[*process-process data transfer*],[1-37],[Physical layer],[*bits “on the wire”*],[1-37],[Process],[*program running within a host*],[2-4],[Process sends/receives…],[*socket*],[2-5],[HTTP is…],[*stateless*],[2-10],[Transport services],[provide *logical communication*],[3-2],[UDP],[*“no frills,” “bare bones”*],[3-13],[Sender utilization],[fraction of time sender *busy sending*],[3-32],[Sequence numbers],[*first byte* in segment’s data],[3-41],[Acknowledgements],[*next byte expected* from other side],[3-41],[Control plane],[*network-wide logic*],[4a-3],[Forwarding table lookup],[matches the *longest prefix*],[4b-30],[Distance vector],[*bad news travels slow* · *count-to-infinity*],[5-25],[Ethernet],[*unreliable, connectionless*],[6-29],[Switch],[*plug-and-play, self-learning*],[6-31])
#sub[† Port và đơn vị · phân biệt hai đầu]
HTTP 80 · HTTPS 443 · SMTP server 25 · IMAP 143 · DNS UDP/TCP 53 · DHCP server 67, client 68 · BGP TCP 179. OSPF và ICMP trực tiếp trên IP, không dùng TCP/UDP port.

Application *message* → Transport *segment* → Network *datagram* → Link *frame* → Physical *bits*. Router đọc IP; switch lớp 2 đọc MAC. 1 byte = 8 bits. 1 MB = 10⁶ bytes; 1 MiB = 2²⁰ bytes.
#sub[† Short answers · chọn đúng cặp dễ nhầm]
*Flow vs congestion.* Flow control protects one receiver’s buffer. Congestion control limits the load offered to the network by senders.

*Reliability vs timing.* Reliable in-order delivery does not imply a deadline. Recovering a lost segment can delay delivery to the application.

*Forwarding vs routing.* Forwarding applies an existing table at a router. Routing determines paths across the network.
#tip[Trước khi nộp: so đúng chiều Seq/ACK, đổi byte → bit khi chia cho bit/s, kiểm tra subnet không trùng và ghi đơn vị cho mọi kết quả.]
