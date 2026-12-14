#import "style.typ": blue
#set document(title:"Computer Network 1 · Tra theo câu hỏi",author:"Friday")
#set text(font:"Arial",size:11.6pt,fill:rgb("#192b3b"))
#set par(leading:.61em,spacing:8pt)
#show math.equation: set text(font:"New Computer Modern Math",size:12.7pt)
#show math.equation.where(block:true):set block(above:7pt,below:7pt)
#let sub(t)=block(width:100%,above:13pt,below:7pt,fill:rgb("#edf4fb"),inset:(x:8pt,y:6pt),text(12pt,weight:"bold",t))
#let tip(x)=block(above:7pt,below:8pt,text(11pt,fill:blue,x))
#let vn=tip
#let warn(x)=block(above:7pt,below:9pt,inset:(left:8pt),stroke:(left:1.5pt+rgb("#b77528")),text(10.8pt)[*Dễ nhầm:* #x])
#let tab(n,..cells)=table(columns:n,stroke:(bottom:.45pt+luma(190)),inset:(x:5pt,y:5.5pt),fill:(_,y)=>if y==0{rgb("#e8edf1")},..cells)
#let tb=tab
#let lesson(ref,t,k,v,b,r)={sub(t.split("   ").last());k;tip(v);b;warn(r)}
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

#let chapters=((2,3,"Nền tảng mạng"),(4,6,"Application layer"),(8,12,"Transport layer"),(16,19,"IP và router"),(23,24,"Routing"),(26,29,"Link layer và LAN"))
#let names=("Độ trễ, mất gói và throughput","Đọc hình đường truyền: gói nào phải chờ?","HTTP, cookie và email","DNS, cache, P2P và BitTorrent","Đọc sơ đồ DNS và tính thời gian tải web","Cache, phân phối file và câu hỏi giải thích","TCP, UDP, socket và truyền tin tin cậy","Seq, ACK, bắt tay và đóng kết nối","Cửa sổ trượt, GBN, SR và checksum","RTT, flow control và congestion control","Đọc sơ đồ TCP: gói đến sai thứ tự","Mất gói và fast retransmit","GBN, SR và phép cộng checksum","Đọc đồ thị Reno, tính timeout và rwnd","IPv4, subnet mask và số host","Router, hàng đợi và cách chọn đường ra","DHCP, NAT, IPv6 và phân mảnh","Tìm network, broadcast và dải host","Đọc sơ đồ mạng và chia VLSM","Chia đều subnet, gộp mạng và longest prefix","Tính fragment offset và giải thích NAT","Link state, distance vector, OSPF và BGP","Đọc đồ thị: Dijkstra và next hop","Bellman–Ford, vòng lặp và chọn tuyến BGP","Ethernet, parity và nguyên tắc CRC","ALOHA, CSMA/CD và chia sẻ kênh","ARP, switch và VLAN","Đọc hình: MAC nào đổi khi qua router?","Học bảng switch, flood và tách VLAN","Chia XOR, tính xác suất và backoff","Từ khóa tiếng Anh, port và trả lời ngắn")
#let ch(p)=chapters.filter(c=>c.first()<=p).len()
#let kind(p)=if p==32 {"TRA CỨU"}else if p>=chapters.at(ch(p)-1).at(1){"BÀI TẬP"}else{"LÝ THUYẾT"}
#set page(paper:"a4",margin:(x:44pt,top:38pt,bottom:40pt),footer:context {let p=counter(page).get().first(); if p>1 {align(center,text(9pt,fill:luma(100))[#link(<index>)[Về mục lục]   ·   Computer Network 1   ·   #p])}})
#let head(p)=[#pagebreak()#block(width:100%,below:10pt,inset:(bottom:8pt),stroke:(bottom:.8pt+blue))[#grid(columns:(1fr,auto),gutter:9pt,align:horizon,[#text(10pt,fill:blue,weight:"bold")[#if p!=32 [CHƯƠNG #ch(p)    /    ]#kind(p)]#v(3pt)#text(16pt,weight:"bold",names.at(p - 2))],text(24pt,weight:"bold",fill:blue,str(p)))]#label("p"+str(p))]
#let ans(x)=block(width:100%,stroke:(left:2pt+blue),inset:(left:9pt),above:8pt,below:10pt)[*Model answer.* #x]
#let path(..nodes)=block(width:100%,above:10pt,below:10pt,align(center,nodes.pos().map(n=>box(inset:(x:9pt,y:8pt),radius:4pt,fill:rgb("#e7f1fa"),stroke:.6pt+blue,text(10.5pt,weight:"bold",n))).join([ #text(fill:blue)[→] ])))
#let diagram(nodes,edges,h)=block(width:100%,height:h,above:8pt,below:9pt,{
 for (i,j,v) in edges {let (x,y,_)=nodes.at(i);let (a,b,_)=nodes.at(j);place(line(start:(x,y),end:(a,b),stroke:1.2pt+blue));if v!="" {place(dx:(x+a)/2-13pt,dy:(y+b)/2-8pt,box(width:26pt,fill:white,inset:2pt,align(center,text(10pt,v))))}}
 for (x,y,v) in nodes {place(dx:x - 23pt,dy:y - 11pt,box(width:46pt,height:22pt,radius:5pt,fill:rgb("#e8f2fc"),stroke:.7pt+blue,align(center+horizon,text(10pt,weight:"bold",v))))}
})
#text(20pt,weight:"bold")[Computer Network 1] <index>
#tip[Mỗi chương bắt đầu bằng lý thuyết. Các dòng *Bài tập* ở cuối chương có đề và lời giải. Dấu † chỉ phần bổ sung hoặc tự soạn.]
#for p in range(2,33) {
 if p!=32 and chapters.at(ch(p)-1).first()==p {block(width:100%,above:6pt,below:2pt,inset:(x:5pt,y:3pt),fill:rgb("#e6eef8"),text(11pt,fill:blue,weight:"bold")[Chương #ch(p)   ·   #chapters.at(ch(p)-1).last()])}
 block(width:100%,above:0pt,below:0pt,inset:(x:5pt,y:3.9pt),stroke:(bottom:.3pt+luma(220)),link(label("p"+str(p)),grid(columns:(69pt,1fr,25pt),align:horizon,text(10pt,fill:if kind(p)=="BÀI TẬP"{blue}else{luma(85)},if p==32{"Phụ lục"}else if kind(p)=="BÀI TẬP"{"Bài tập"}else{"Lý thuyết"}),text(11.2pt,names.at(p - 2)),align(right,text(11.5pt,weight:"bold",str(p))))))
}
#head(2)
#sub[Protocol, layering and encapsulation]
Protocols define the *format, order* of messages sent and received among network entities, and *actions taken* on message transmission, receipt. [1-6]
#sub[Dữ liệu được gọi là gì ở mỗi tầng?]
#tab((1.25fr,1fr,2fr),[Layer],[Đơn vị],[Chức năng],[Application],[Message],[HTTP request, DNS query.],[Transport],[Segment],[Process-to-process delivery.],[Network],[Datagram],[Host-to-host forwarding.],[Link],[Frame],[Transfer between neighbors.],[Physical],[Bits],[Tín hiệu trên môi trường truyền.])
*Encapsulation.* The sending host adds headers as data travels down the stack. A router removes the incoming frame and builds a new one for the next link.
#sub[Packet switching vs circuit switching]
*Store-and-forward* means a router receives the entire packet before transmitting it on the next link. Packet switching shares resources on demand. Circuit switching reserves capacity by frequency (FDM) or time (TDM).
#tip[Gói có thể đợi vì link ra đang bận. Khi buffer đầy, gói mới có thể bị bỏ.]
#sub[Four sources of delay]
$ d_"nodal" = d_"proc" + d_"queue" + L/R + d/s $
#tab((1fr,2.5fr),[Delay],[Ý nghĩa],[Processing],[Kiểm tra header và chọn cổng.],[Queueing],[Chờ các gói trước.],[Transmission],[Đẩy L bit lên đường truyền tốc độ R bit/s.],[Propagation],[Một bit đi quãng đường d với tốc độ s.])
*Traffic intensity* $rho=(L a)/R$, where a is the mean packet arrival rate. As load approaches capacity, queueing can grow rapidly. *Throughput* measures delivered bits per unit time. A bottleneck constrains the path rate.
#warn[Đổi byte sang bit trước khi tính L/R. Tăng R không làm khoảng cách d ngắn lại.]
#head(3)
#sub[† A sends two 1,000-byte packets. Explain the waiting time.]
#path([Host A],[8 Mb/s],[Router R],[4 Mb/s],[Host B])
Ignore processing and propagation. R uses store-and-forward. Why does the second packet wait even though there is no other sender?
#grid(columns:(84pt,1fr,1fr,1fr,1fr,1fr),gutter:2pt,..("Time (ms)","0–1","1–2","2–3","3–4","4–5","A → R","P1","P2","","","","R → B","","P1","P1","P2","P2").map(s=>block(width:100%,inset:6pt,fill:if s=="P1"{rgb("#cee4ff")}else if s=="P2"{rgb("#d3efdf")}else{luma(244)},align(center,text(10pt,s)))))
#tip[Đọc từng cột thời gian. Lúc 2 ms, R vừa nhận đủ P2 nhưng vẫn đang gửi P1.]
$ t_1 = 8000/(8 times 10^6) = 1 "ms" quad t_2 = 8000/(4 times 10^6) = 2 "ms" $
#ans[Packet 2 reaches R at 2 ms. The outgoing link is busy until 3 ms, so packet 2 waits 1 ms and reaches B at 5 ms. The 4 Mb/s link is the bottleneck.]
#sub[† What changes when only the cable length doubles?]
A 1,500-byte packet crosses 200 km at 10 Mb/s. Signal speed is $2 times 10^8$ m/s. Processing takes 0.1 ms, queueing 2 ms.
$ d_"trans" = (1500 times 8)/10^7 = 1.2 "ms" quad d_"prop" = 200000/(2 times 10^8) = 1 "ms" $
$ d_"total" = 0.1 + 2 + 1.2 + 1 = 4.3 "ms" $
#ans[Only propagation doubles if other delays stay fixed. The new total is 5.3 ms, not 8.6 ms.]
#sub[† Ten flows share a 60 Mb/s backbone equally]
Access rates are 20 and 12 Mb/s. Each flow gets at most min(20, 12, 60/10) = 6 Mb/s. A 15 MB file therefore needs at least 20 s. Increasing only the server access rate does not help.
#tip[† 1 byte = 8 bits. 1 Mb/s = 10⁶ bits/s. 1 ms = 10⁻³ s. Với P gói bằng nhau qua K link cùng tốc độ, bỏ mọi trễ khác: $T=(K+P-1)L/R$.]
#sub[† What if packets can overlap on successive links?]
For P equal packets crossing K equal-rate links, the first takes K transmission slots. Each later packet adds only one slot because different links work simultaneously. With 3 packets, 2 links and 4 ms per slot, the last packet arrives at 16 ms, ignoring all other delays.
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
#tip[HTTP GET là pull; SMTP là push. Đọc đề xem đang hỏi chặng browser–website hay mail server–mail server.]
#sub[Persistent connections and caching]
Non-persistent HTTP uses a new TCP connection per object. Persistent HTTP reuses one. A web cache acts as both server to the browser and client to the origin. Conditional GET uses a validator such as If-Modified-Since; a 304 response carries no object body.
#head(5)
#sub[DNS · who asks next?]
*DNS* is a distributed, hierarchical database. A local resolver can answer from cache. Otherwise, it can consult root, TLD and authoritative servers. A central design would create a single point of failure, high traffic, long distances and maintenance problems.
#tip[Iterated: server chỉ nơi hỏi tiếp. Recursive: server được hỏi nhận trách nhiệm tìm tiếp. TTL giới hạn thời gian lưu bản ghi.]
#tab((.7fr,1.25fr,1.9fr),[Type],[Name],[Value],[A],[Hostname],[IPv4 address],[NS],[Domain],[Authoritative server name],[CNAME],[Alias],[Canonical name],[MX],[Domain],[Mail server name])
#sub[Client–server and peer-to-peer]
In client–server distribution, one server must upload N copies of an F-bit file. In P2P, the server must inject at least one copy; peers can also upload. Let $u_s$ be server upload, $u_i$ peer uploads and $d_"min"$ the slowest download.
$ D_"CS" >= max((N F)/u_s,F/d_"min") $
$ D_"P2P" >= max(F/u_s,F/d_"min",(N F)/(u_s+sum_i u_i)) $
#tip[Mỗi biểu thức là một giới hạn tối thiểu. Các công việc có thể chạy song song, nên lấy max chứ không cộng.]
#sub[BitTorrent]
A tracker helps a joining peer find neighbors. *Rarest first* prioritizes scarce chunks. *Tit-for-tat* favors peers supplying high data rates. In the slide model, four preferred neighbors are reconsidered every ten seconds and an additional peer is optimistically unchoked every thirty seconds.
#warn[MX trả tên mail server, không phải IP. Rarest first chọn mảnh; tit-for-tat chọn peer.]
#head(6)
#sub[† Which query is iterative? Explain arrows 2–7.]
#let dnsrow(a,b)=grid(columns:(1fr,1fr),gutter:8pt,block(fill:rgb("#eaf3fc"),inset:7pt,width:100%,a),block(fill:luma(244),inset:7pt,width:100%,b))
#dnsrow[1  Host → Resolver: www.example.com?][8  Resolver → Host: 192.0.2.8]
#dnsrow[2  Resolver → Root][3  Root → Resolver: ask .com]
#dnsrow[4  Resolver → .com TLD][5  TLD → Resolver: ask example.com]
#dnsrow[6  Resolver → Authoritative][7  Authoritative → Resolver: 192.0.2.8]
#tip[Đọc theo số 1–8, không đọc hết cột trái trước. Ai gửi câu hỏi 2, 4 và 6?]
#ans[The resolver makes iterative queries. Root and TLD servers return referrals; neither contacts the next server on the resolver’s behalf. The host can still request recursive service from its resolver.]
*Change one condition.* A valid cached A record lets the resolver answer directly. Only exchanges 1 and 8 remain. If the four RTTs are 2, 18, 25 and 15 ms, the lookup drops from 60 to 2 ms.
#sub[† HTML + three images · which requests depend on the HTML?]
#path([Open TCP],[Get HTML],[Read image URLs],[Get images])
RTT = 40 ms. Ignore DNS, TLS and transmission time. Same server, initially no connection. Explain why pipelining still needs more than two RTTs.
$ T_"sequential, new TCP" = 4 times 2 times 40 = 320 "ms" $
$ T_"persistent, sequential" = (2+3) times 40 = 200 "ms" $
$ T_"persistent, pipelined" = (2+1) times 40 = 120 "ms" $
#ans[The browser learns the image URLs only after receiving the HTML. It can then issue all three requests together on the open connection, which needs one more RTT.]
#warn[Ba kết nối mới tải ảnh song song sau HTML thì tổng 4 RTT, không phải 3 RTT.]
#sub[† Explain what would change in a recursive DNS diagram]
#path([Resolver],[Root],[TLD],[Authoritative])
#ans[In a fully recursive example, each server asks the next one and returns the result to its caller. The root contacts the TLD itself instead of sending the resolver a referral. This shifts work toward the upper levels.]
#tip[Khi đề yêu cầu giải thích hình, chỉ ra một mũi tên cụ thể, nêu quy tắc rồi nói hệ quả. Ví dụ: “Ở bước 4, resolver là bên hỏi TLD, vì thế root chỉ trả chỉ dẫn ở bước 3.”]
#head(7)
#sub[† A cache reports 40% hits. Why can delay fall sharply?]
#lesson("2-24b","2.4   Web cache and Conditional GET",[A *web cache* acts as server to the browser and client to the origin. A *Conditional GET* checks whether a stored copy is still current.],[Cache hit tại chỗ giúp tránh truyền object qua đường ra. Khi cần xác thực, browser vẫn gửi yêu cầu nhưng có thể không cần tải lại dữ liệu.],[*Access link.* 15 requests/s, 100,000 bits/object, 1.54 Mb/s link. A fraction 0.4 are served locally without external traffic.
$ rho_0 = (15 times 100000)/(1.54 times 10^6) approx 0.974 $
$ rho_1 = (1-0.4) rho_0 approx 0.584 $
$ "† mean delay" = 0.4 times 0.01 + 0.6 times 2.01 = 1.21 "s" $
#vn[Ví dụ cuối giả sử hit mất 0,01 s và miss mất 2,01 s. Với If-Modified-Since, nếu file chưa đổi thì trả 304, không gửi thân object.]], [A 304 response saves object transmission, not the request round trip.])

#ans[The access link was operating near capacity. Serving 40% locally lowers the offered load and reduces queueing. The average delay must weight hits and misses separately.]
#sub[† Compare file distribution limits]
F = 100 Mb, N = 4, server upload 10 Mb/s, slowest download 5 Mb/s. Each peer uploads 2.5 Mb/s. Which constraint is active?
$ D_"CS" >= max(400/10,100/5) = 40 "s" $
$ D_"P2P" >= max(100/10,100/5,400/(10+4 times 2.5)) = 20 "s" $
#extra(22)
#tip[Không hứa thời gian thực tế bằng giới hạn dưới. Khi server đủ nhanh, tốc độ tải xuống của peer chậm nhất vẫn giới hạn cả nhóm.]
#sub[† Short answer: why does HTTP/2 still suffer from loss?]
#ans[HTTP/2 interleaves frames from different streams. The underlying TCP connection still delivers bytes in order, so a missing segment can delay data for several streams. HTTP/3 uses QUIC over UDP with independent stream delivery.]
#head(8)
#sub[Transport services]
The transport layer provides *logical communication* between application processes running on different hosts. IP delivers to the host. The transport layer delivers to the appropriate socket.
#tab((1fr,1.35fr,1.3fr),[Feature],[TCP],[UDP],[Connection],[Handshake],[Connectionless],[Delivery],[Reliable, in order],[Best effort],[Control],[Flow and congestion],[Neither built in],[Header],[20 B base],[8 B])
#sub[Demultiplexing · hai máy cùng gửi đến B:80]
† A:9157 → B:80 and C:9157 → B:80 differ in source IP. TCP assigns distinct connected sockets using the 4-tuple. In the slide’s UDP model, datagrams to the same destination port on B can use one socket.

*Why UDP?* No connection setup and a small header reduce overhead. A live application may prefer timely playback over waiting for late retransmissions. Neither TCP nor UDP guarantees a deadline or minimum throughput.
#warn[UDP Length includes the 8-byte header. TCP Seq advances by data bytes, not the IP or TCP header length.]
#sub[Đọc FSM · event ở trên, action ở dưới mũi tên]
#tab((.7fr,1.7fr,2.1fr),[Bản],[Vấn đề],[Cách xử lý],[1.0],[Perfect channel],[Send once, deliver],[2.0],[Bit errors],[Checksum, ACK / NAK],[2.1],[Corrupt feedback],[Resend; Seq 0/1 lọc bản trùng],[2.2],[Không dùng NAK],[ACK gói tốt gần nhất],[3.0],[Mất data hoặc ACK],[Timer hết → gửi lại, restart])
#tip[Đang chờ ACK 1 mà nhận ACK 0: 2.2 gửi lại gói 1 ngay; 3.0 bỏ qua, vẫn chạy timer. Nếu ACK mất, bên nhận có thể đã giao dữ liệu rồi.]
*Short answer.* A sequence number lets the receiver recognize a retransmission and acknowledge it again without delivering duplicate data to the application. A timer lets the sender recover when no feedback arrives.
#tip[Trong FSM, đọc trạng thái hiện tại → sự kiện trên mũi tên → hành động bên dưới → trạng thái mới. Nếu mũi tên quay về chính nó thì tiếp tục chờ.]
#head(9)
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
#warn[Nhìn đúng chiều. B gửi 2 byte làm Seq của B tăng 2, không làm Seq của A tăng. Nếu có gap, mở trang 12.]
#sub[Bắt tay và đóng kết nối]
A → B SYN x   /   B → A SYN y, ACK x+1   /   A → B Seq x+1, ACK y+1. Mỗi bên đóng chiều gửi bằng FIN riêng; ACK và FIN có thể gộp.
#sub[Fast retransmit]
The receiver acknowledges the next missing byte. An out-of-order segment can trigger an immediate duplicate ACK. In the slide model, three additional ACKs for the same missing data trigger retransmission before timeout.
#tip[ACK 100 lần đầu là gốc. Ba lần 100 sau mới là dup 1, 2, 3. Gửi lại segment có Seq nhỏ nhất chưa được xác nhận.]
#head(10)
#sub[Sliding window]
A sender can have multiple unacknowledged packets in flight. *Base* is the oldest unacknowledged packet. For window size N, the last permitted number is base + N − 1.
#tab((1.1fr,1.4fr,1.4fr),[Rule],[Go-Back-N],[Selective Repeat],[ACK n],[All packets through n],[Only packet n],[Out of order],[Discard in this model],[Buffer within window],[Timer],[Oldest unACKed],[One per packet],[Timeout],[Resend outstanding group],[Resend one packet])
#tip[GBN báo gói cuối đã nhận đúng thứ tự. TCP báo byte kế tiếp. SR đánh dấu riêng từng gói nhưng chưa thể trượt nếu base còn thiếu.]
#sub[Sequence space and utilization]
With k bits, there are $2^k$ sequence numbers. To avoid overlap between old and new receive windows, SR requires $2N <= 2^k$. For GBN with a one-packet receiver, $N <= 2^k - 1$.
$ U_"sender" = min(1,(N times L/R)/("RTT"+L/R)) $
Assume negligible ACK transmission and no loss. For stop-and-wait, set N = 1. L is in bits and R in bits/s. Express both times in the same unit.
#sub[Internet checksum]
Add the 16-bit words using one’s-complement addition. Wrap every carry from the most significant position back into the low end. Flip the final sum to obtain the checksum.
#tip[Receiver cộng cả checksum. Toàn bit 1 chỉ có nghĩa là không phát hiện lỗi. CRC dùng XOR nên không cộng nhớ.]
#warn[Đề hỏi lúc cửa sổ sender đổi: xét lúc ACK về sender, không phải lúc receiver nhận gói.]
#head(11)
#tip[Đề hỏi chờ bao lâu → dùng RTT. Hỏi gửi thêm bao nhiêu byte → dùng cửa sổ. Đây là hai phép tính riêng.]
#sub[TimeoutInterval: thời gian chờ trước khi gửi lại]
*SampleRTT* measures the time between sending a segment and receiving its ACK. Ignore retransmitted samples in the slide model. A short timeout causes unnecessary retransmissions; a long one delays recovery.
$ E_"new" = (7 E_"old" + "SampleRTT")/8 $
$ D_"new" = (3 D_"old" + abs("SampleRTT" - E_"new"))/4 $
$ "TimeoutInterval" = E_"new" + 4 D_"new" $
#sub[Flow control: máy nhận còn chỗ không?]
*rwnd* is the receive window advertised by the receiver. *cwnd* is the sender’s congestion window. The smaller window limits outstanding data.
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
$ "InFlight" = "LastByteSent" - "LastByteAcked" $
$ "Sendable" = max(0,min("rwnd","cwnd")-"InFlight") $
#sub[Congestion control · Reno vs Tahoe]
*Slow start:* each new ACK increases cwnd by 1 MSS. With one ACK per segment, cwnd doubles per RTT. At the threshold, switch to *congestion avoidance*: increase by approximately 1 MSS per RTT.
#tab((1.4fr,1.4fr,1.15fr),[Event],[Reno],[Tahoe],[Timeout],[1 MSS],[1 MSS],[Third duplicate ACK],[ssthresh + 3 MSS],[1 MSS],[Another dup in recovery],[Add 1 MSS],[—],[New ACK covers loss],[Return to ssthresh],[—])
#tip[Trong mô hình slide, ngưỡng mới bằng nửa cwnd ngay trước mất. Không chia đôi ngưỡng cũ. AIMD: additive increase, multiplicative decrease.]
#warn[Flow control protects the receiver. Congestion control protects the network. Đổi MSS sang byte trước khi so với rwnd.]
#head(12)
#sub[† B expects byte 600 and buffers out-of-order data. Find both ACKs.]
#block(width:100%,height:157pt,{
 for (x,t) in ((58pt,"Host A"),(437pt,"Host B")){place(dx:x - 19pt,text(weight:"bold",t));place(line(start:(x,17pt),end:(x,153pt),stroke:1pt))}
 for (a,b,c,d,t,off) in ((58,29,437,108,"A2 · Seq 600, 60 B",64),(58,60,437,73,"A3 · Seq 660, 80 B",65),(437,80,58,122,"ACK ?",325),(437,119,58,148,"ACK ?",325)){
 let x=a*1pt;let y=b*1pt;let u=c*1pt;let v=d*1pt;let w=if c>a{-7pt}else{7pt};place(line(start:(x,y),end:(u,v),stroke:1.2pt+blue));place(polygon((u,v),(u+w,v - 4pt),(u+w,v+3pt),fill:blue));place(dx:off*1pt,dy:y - 11pt,box(fill:white,inset:1pt,text(10pt,t)))}
})
#tip[Thời gian chạy từ trên xuống. Nhìn đầu mũi tên ở B: A3 đến trước dù A2 được gửi trước. Hai đường cắt nhau không có nghĩa là va chạm.]
#ans[B first sends ACK 600. It has bytes 660–739 but is missing 600–659. Once A2 arrives, the contiguous range ends at 739, so B sends ACK 740. Without buffering, the second ACK would be 660.]
#sub[Exercises 4 · A2 tới trễ, A3 đến trước · † bỏ SYN]
#tab((1.1fr,.7fr,.7fr,.65fr,2.35fr),[Gói],[Seq],[ACK],[Len],[Dữ liệu và thứ tự nhận],[A1 →],[500],[1200],[100],[B nhận 500–599],[← B1],[1200],[600],[50],[A nhận 1200–1249],[A2 →],[600],[1250],[60],[600–659 đang trên đường],[A3 →],[660],[1250],[80],[B giữ 660–739],[← ACK],[1250],[*600*],[0],[B vẫn thiếu byte 600],[A2 tới],[—],[—],[—],[B có đủ 500–739],[← B2],[*1250*],[*740*],[40],[B gửi 1250–1289],[A4 →],[740],[1290],[120],[A gửi tới 859],[← B3],[1290],[860],[60],[B gửi tới 1349])
#tip[Chỉ ACK không tốn số thứ tự, nên Seq của B2 vẫn là 1250. A2 tới nơi không có nghĩa là A đã gửi A2 lần thứ hai.]
#sub[Exercises 5 · A5 mất, A6 tới · † A gửi từ 100, B từ 300]
A1 dài 40 → B1 trả ACK 140 kèm 30 byte. A2, A3, A4 dài 50, 50, 100 → B2 có Seq 330, ACK 340 và 40 byte. A5 và A6 đều ACK 370.
#tab((1fr,1.15fr,1.4fr,1.45fr),[Sự kiện],[Bytes A],[B đã giữ],[B còn chờ],[A5 mất],[340–419],[100–339],[340],[A6 tới],[420–499],[Thêm 420–499],[340],[A5 gửi bù],[340–419],[Đủ 100–499],[*500*])
#head(13)
#tip[Đọc từng dòng theo chiều gửi. Khoanh ACK gốc rồi đếm riêng số lần lặp. Số đầu là Seq dữ liệu, không tính SYN trong bài này.]
#sub[Exercises 3 · A và B đều bắt đầu dữ liệu tại 0 · B3 bị mất]
† Giả định đề bỏ qua SYN, số đầu là Seq của byte dữ liệu đầu. Bảng dùng quy ước đếm ACK lặp của bài tập. Đọc từ trên xuống. Mỗi dòng ghi thông tin *lúc gửi*.
#tab((.65fr,1fr,.65fr,.7fr,.65fr,2.25fr),[Bước],[Gói],[Seq],[ACK],[Len],[Vì sao?],[1],[A1 →],[0],[0],[20],[A gửi byte 0–19],[2],[← B1],[0],[20],[10],[B chờ 20, gửi 0–9],[3],[A2 →],[20],[10],[30],[A chờ B10],[3],[A3 →],[50],[10],[30],[A gửi đến 79],[4],[← B2],[10],[80],[20],[B gửi 10–29],[4],[← B3 ×],[30],[80],[20],[Mất 30–49],[5],[A4 →],[80],[*30*],[40],[ACK gốc cho B2],[6],[← B4],[50],[120],[30],[A nhận 50–79, còn gap],[7],[A5 →],[120],[*30*],[20],[Lặp 1],[7],[A6 →],[140],[*30*],[20],[Lặp 2],[7],[A7 →],[160],[*30*],[20],[Lặp 3],[8],[← B3 lại],[*30*],[*180*],[20],[Giữ Seq cũ, ACK mới])
#tip[B3 mất nhưng B4 vẫn bắt đầu ở 50. B đã dùng các số 30–49 khi gửi lần đầu. Gửi lại B3 không tạo thêm 20 byte mới.]
#sub[Why does B retransmit B3 rather than B4?]
Under the exercise convention, A4 acknowledges all bytes through 29. A5, A6 and A7 repeat ACK 30. The earliest missing byte is 30, so B retransmits B3 before timeout. B has received A’s bytes through 179, hence ACK 180.
#sub[Đổi đề: nếu B4 đã được giữ lại?]
A nhận bù B3 → đủ 0–79 → ACK 80. Nếu B4 không được giữ, A mới có 0–49 → ACK 50. Nếu A chỉ gửi hai ACK lặp, chưa đủ ba lần để áp dụng fast retransmit theo slide.
#warn[† Trong TCP thực tế, ACK mang dữ liệu không mặc nhiên là duplicate ACK theo định nghĩa chặt của RFC 5681 §2. Khi dùng bảng trên, ghi rõ quy ước giản lược của bài.]
#sub[† Nếu đề đưa Seq của SYN thay vì byte đầu]
SYN 500 → SYN-ACK 1200, ACK 501 → ACK 1201, Seq 501. A gửi 100 byte từ 501 đến 600, B chờ 601. FIN tại 601 được ACK bằng 602. SYN và FIN mỗi cờ chiếm một vị trí.
#warn[Do not add one twice. A data segment already labeled Seq 500 starts at 500.]
#head(14)
#sub[Exercises 1 · N = 4, gói 2 mất, receiver GBN bỏ gói lệch thứ tự]
#tab((2fr,1.1fr,1.6fr),[Sự kiện ở sender],[Cửa sổ sau đó],[Hành động],[Gửi 0–3],[0  1  2  3],[Chờ ACK],[ACK 0],[1  2  3  4],[Gửi 4],[ACK 1],[2  3  4  5],[Gửi 5],[ACK 1 lặp ba lần],[2  3  4  5],[Không trượt],[Timeout 2],[2  3  4  5],[Gửi lại 2, 3, 4, 5],[ACK 2],[3  4  5  6],[Gửi 6],[ACK 3],[4  5  6  7],[Gửi 7],[ACK 4],[5  6  7  8],[Gửi 8],[ACK cuối 8],[9  10  11  12],[Đã ACK đến 8])
#tip[Mép phải = base + N − 1. B nhận gói chưa đủ để dịch cửa sổ A; phải đợi ACK tới A. Không áp quy tắc ba ACK trùng của TCP cho GBN.]
#sub[Đổi sang Selective Repeat]
SR buffers packets 3, 4 and 5 and acknowledges each individually. The sender marks all three, but base stays at 2. Only packet 2 times out. When ACK 2 arrives the sender advances to 6; the receiver can deliver 2–5 in order once 2 arrives.
#sub[† Minimum window for target utilization]
Assume negligible ACK transmission, no losses, L = 8,000 bits, R = 1 Gb/s and RTT = 30 ms. One transmission takes 0.008 ms. To keep utilization at least 80%:
$ N >= (0.8 times (30+0.008))/0.008 = 3000.8 $
*Answer: 3001 packets.* Full utilization needs 3751. For N = 1, utilization = 0.008 / 30.008 ≈ 0.0267%.
#sub[Internet checksum · one’s complement]
#tab((1.55fr,1.45fr,1.45fr),[Bước],[Giá trị],[Thao tác],[Word 1],[`1110 0110 0110 0110`],[Cộng nhị phân],[Word 2],[`1101 0101 0101 0101`],[Giữ bit nhớ],[Raw sum],[`1 1011 1011 1011 1011`],[Carry = 1],[Wraparound],[`1011 1011 1011 1100`],[Cộng 1 ở cuối],[Checksum],[`0100 0100 0100 0011`],[Đảo mọi bit])
#tip[Receiver cộng cả checksum bằng phép cộng bù một. Toàn bit 1 → no error detected. CRC dùng XOR, không có carry.]
#head(15)
#sub[† Identify the phases. Why does the curve fall twice?]
#block(width:100%,height:157pt,{
 let pts=(1,2,4,8,9,10,11,12,9,6,7,8,1,2)
 for y in (1,4,6,8,12){place(dx:7pt,dy:(124-y*8)*1pt,text(9pt,str(y)));place(line(start:(27pt,(130-y*8)*1pt),end:(485pt,(130-y*8)*1pt),stroke:.4pt+luma(185)))}
 place(text(10pt)[cwnd (MSS)]);place(dx:391pt,text(10pt)[Round →]);
 for (i,val) in pts.enumerate(){let x=(35+34*i)*1pt;let y=(130-8*val)*1pt;if i>0 {place(line(start:(x - 34pt,(130-8*pts.at(i - 1))*1pt),end:(x,y),stroke:1.8pt+blue))};place(dx:x - 2.5pt,dy:y - 2.5pt,circle(radius:2.5pt,fill:blue));place(dx:x - 4pt,dy:136pt,text(9pt,str(i+1)))}
})
#tip[Giả định Reno, ssthresh ban đầu 8 MSS. Đồ thị giản lược: điểm 9 là lúc vào fast recovery, điểm 10 là sau ACK mới. Không phải mọi ACK đều xuất hiện trên đồ thị.]
#ans[Rounds 1–4 show exponential growth to 8 MSS. Growth then becomes linear. A third duplicate ACK at 12 MSS sets the threshold to 6 and temporarily raises cwnd to 9. A new ACK covering the gap brings it to 6. After round 12, a timeout at 8 resets cwnd to 1 and the threshold to 4.]
#sub[† In which round is segment 31 first sent?]
Assume a full window each round before the first loss. Rounds 1–5 send 1 + 2 + 4 + 8 + 9 = 24 segments. Round 6 adds 10. Since 24 < 31 ≤ 34, the answer is *round 6*.
#sub[† Calculate the timeout after one new RTT sample]
† EstimatedRTT cũ = 100 ms, DevRTT cũ = 10 ms, SampleRTT = 140 ms. Với $alpha=1/8$ và $beta=1/4$:
$ E_"new" = (7 E_"old" + "SampleRTT")/8 = (700+140)/8 = 105 "ms" $
$ D_"new" = (3 D_"old" + abs("SampleRTT" - E_"new"))/4 $
$ = (30+abs(140-105))/4 = 16.25 "ms" $
$ "TimeoutInterval" = E_"new" + 4 D_"new" = 170 "ms" $
#tip[Dùng 105 vừa tính khi lấy trị tuyệt đối. Đừng lấy 140 trừ 100.]
#sub[† Tính lượng data được gửi thêm]
RcvBuffer = 9000 B. LastByteRcvd = 8500, LastByteRead = 3000. cwnd = 4 MSS, MSS = 1000 B. LastByteSent = 12500, LastByteAcked = 10000.
$ "rwnd" = 9000 - (8500-3000) = 3500 "B" $
$ "room" = min(3500,4000) - (12500-10000) = 1000 "B" $
#head(16)
#tip[Đề cho số host → tìm dòng đầu tiên đủ chỗ trong cột Host. Đề cho sẵn IP/prefix → tìm đúng dòng prefix rồi đọc mask.]
#sub[Bảng tra subnet IPv4]
#tab((.8fr,1.7fr,.95fr,.95fr),[Prefix],[Subnet mask],[Địa chỉ],[Host dùng được],[/30],[255.255.255.252],[4],[2],[/29],[255.255.255.248],[8],[6],[/28],[255.255.255.240],[16],[14],[/27],[255.255.255.224],[32],[30],[/26],[255.255.255.192],[64],[62],[/25],[255.255.255.128],[128],[126],[/24],[255.255.255.0],[256],[254],[/23],[255.255.254.0],[512],[510],[/22],[255.255.252.0],[1024],[1022],[/21],[255.255.248.0],[2048],[2046],[/20],[255.255.240.0],[4096],[4094],[/19],[255.255.224.0],[8192],[8190],[/18],[255.255.192.0],[16384],[16382],[/17],[255.255.128.0],[32768],[32766],[/16],[255.255.0.0],[65536],[65534])
#sub[Nếu không có dòng cần tra]
Chọn số bit host h nhỏ nhất sao cho $2^h - 2 >= H$. Prefix bằng $32-h$. Bảng áp dụng cho subnet IPv4 thông thường; các bài WAN ở đây dùng /30.
#sub[Network and broadcast]
The network address has all host bits zero. The broadcast address has all host bits one. Network = IP AND mask. The ordinary usable range runs from network + 1 to broadcast − 1.
#tip[Octet mask đầu tiên khác 255: bước nhảy = 256 − octet mask. Những octet phía sau đặt 0 cho network và 255 cho broadcast.]
#sub[FLSM vs VLSM]
FLSM uses one prefix length. Borrowing b bits creates $2^b$ subnets. VLSM uses different prefix lengths. Sort by descending requirements and allocate each block at an aligned boundary, including router links.
#head(17)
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
#tip[WFQ: khi mọi lớp đều có gói, lớp i nhận phần $w_i/(sum_j w_j)$ của dung lượng link.]
#warn[Buffer management chọn giữ hay bỏ gói. Scheduling chọn gói tiếp theo. Dung lượng đệm theo quy tắc slide: RTT × C, hoặc chia thêm cho $sqrt(N)$ khi có N luồng.]
#sub[Longest prefix match]
Select the most specific matching prefix. A default route /0 matches every destination. Route aggregation requires a shared prefix and an aligned range, not just consecutive addresses.
#head(18)
#lesson("4a-22a","4.6   DHCP: configuring a new host",[*Dynamic Host Configuration Protocol* lets a host obtain an address when joining a network. The assignment is a lease.],[Máy vừa vào mạng chưa có IP để sử dụng và chưa biết server. Nó phát lời hỏi trong LAN, nhận đề nghị, chọn và chờ xác nhận.],[*DORA † mnemonic.* Discover: client UDP 68 to server 67, initially 0.0.0.0 to 255.255.255.255. Offer: proposed address and lease. Request: client indicates its selection. ACK: server confirms configuration.

*More than an address.* The host can learn the subnet mask, first-hop router and DNS server. The mask tells it which destinations are local. The gateway carries traffic elsewhere. DNS resolves names.

*Allocation hierarchy.* An organization can obtain a prefix from its ISP and assign addresses within it. This differs from a laptop obtaining one lease.
#vn[Đọc transaction ID để nối lời đáp với yêu cầu. Không mặc định mọi lần gia hạn đều phải phát broadcast đủ bốn bước.]], [DHCP supplies configuration. ARP resolves a local next-hop address.])
#sub[Network Address Translation]
NAT lets private endpoints share a public IPv4 address. The router records a binding and replaces the source IP and port on outbound traffic. Replies use that binding to restore the private destination. This saves addresses but introduces state and complicates end-to-end connectivity.
#tip[Private IPv4: 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16. Không phải mọi địa chỉ bắt đầu bằng 172 đều private.]
#sub[IPv4 fragmentation]
When fragmentation is permitted, a router can split a datagram to fit the outgoing MTU. Each fragment has its own header and the same identification. Only the destination reassembles. Let H be the IP header length in bytes.
$ "Max non-final payload" = 8 floor(("MTU"-H)/8) $
$ "Offset" = ("Payload bytes before fragment")/8 $
#tip[MF = 1 nếu còn mảnh sau. Mảnh cuối có MF = 0 và payload không cần chia hết cho 8.]
#extra(17)
#head(19)
#sub[† Một LAN cần 63 địa chỉ host. Chọn /26 hay /25?]
A /26 has 64 addresses but only 62 usable host addresses. A /25 provides 126 usable addresses. Therefore the smallest suitable block is *a /25*.
#tip[Trừ 2 vì địa chỉ đầu là network, địa chỉ cuối là broadcast. Nếu đề yêu cầu 62 máy tính và một gateway riêng thì phải tính 63 host.]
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
#head(20)
#sub[† How many subnets are needed? Why is counting only the LANs wrong?]
#diagram(((39pt,26pt,"A"),(162pt,26pt,"R1"),(342pt,26pt,"R2"),(466pt,26pt,"C"),(39pt,113pt,"B"),(162pt,113pt,"R3"),(342pt,113pt,"R4"),(466pt,113pt,"D")),((0,1,"500"),(1,2,""),(2,3,"100"),(1,5,""),(2,6,""),(4,5,"200"),(5,6,""),(6,7,"50")),138pt)
#tip[A, B, C, D là LAN. Số trên mỗi nhánh là số host cần cấp. Mỗi cạnh nối hai router là một đường WAN riêng.]
#ans[There are eight subnets: four LANs and four point-to-point links. Each router interface belongs to its attached network. Ignoring the square would leave the router links unnumbered.]
#lesson("4b-31b","4.16   Homework: 500 hosts and four WANs",[Parent *172.16.0.0/12*. Count four LANs plus the four edges of the square. Use /30 for each point-to-point link in this exercise.],[500 host cần 9 bit vì 256 − 2 không đủ còn 512 − 2 = 510. /23 đầu tiên chiếm cả 172.16.0.x và 172.16.1.x.],[*† One solution. Prefix 172.16 is omitted below.*
#tab((.7fr,1fr,1.1fr,1.6fr,1fr),[LAN],[Need],[Network],[Hosts],[Bcast],[A],[500],[0.0/23],[0.1–1.254],[1.255],[B],[200],[2.0/24],[2.1–2.254],[2.255],[C],[100],[3.0/25],[3.1–3.126],[3.127],[D],[50],[3.128/26],[3.129–3.190],[3.191])
*WANs in 172.16.3.* A–C .192/30, C–D .196/30, D–B .200/30, B–A .204/30. Assign the two middle addresses of each block to its endpoints.
#vn[Ví dụ B–A: network .204, hai cổng .205 và .206, broadcast .207.]], [Starting B at 172.16.1.0 would overlap A.])

#extra(15)
#sub[† Check another plan: 192.168.10.0/24]
For LANs of 60, 28, 12 and 12 hosts, allocate .0/26, .64/27, .96/28 and .112/28. Three WAN links then start at .128/30, .132/30 and .136/30.
#tip[LAN 12 host phải cấp 16 địa chỉ. Sau .112–.127, WAN đầu dùng .129 và .130.]
#head(21)
#sub[† Can a /24 provide 20 equal subnets of ten usable hosts each?]
#lesson("4b-26b","4.12   Count subnets and borrow bits",[A subnet contains interfaces that can reach one another without passing through an intervening router.],[Tưởng tượng tháo từng router ra khỏi hình nhưng giữ các đầu dây. Mỗi cụm kết nối còn lại là một subnet. Đường nối hai router cũng phải được tính.],[*Fixed-length subnetting [4b-11–14, 23, 26–27].* Borrow b host bits from a parent /p. Each child has the same prefix p + b.
$ "† need 20 subnets:" quad 2^4 < 20 <= 2^5 $
$ "/24 parent" quad 24+5 = 29 quad 2^3-2 = 6 "hosts each" $
*Check both constraints.* If each subnet also needs ten usable addresses, /29 is too small. Twenty /28 blocks require 320 addresses. A /24 has only 256.
#vn[Đếm host gồm cả cổng router nếu đề chưa tính gateway. Không cộng gateway hai lần.]], [Borrowed bits count subnets. Remaining host bits determine hosts per subnet.])
#sub[† Which interface receives traffic for 128.143.137.0?]
#tab((2fr,1fr,1.8fr),[Prefix],[Interface],[Does it match?],[128.0.0.0/4],[5],[Yes],[128.128.0.0/9],[2],[Yes],[128.143.128.0/17],[1],[Yes])
#lesson("4b-30a","4.14   Longest prefix and aggregation",[*Longest prefix match*: among matching entries choose the one with the most matching prefix bits. Aggregation combines aligned ranges with a shared prefix.],[Đọc địa chỉ đích trước. Gạch các dòng không khớp, sau đó mới so độ dài prefix. /0 khớp mọi nơi nhưng đứng cuối ưu tiên.],[*Destination 128.143.137.0.* The first four bits match 128.0.0.0/4. The second octet 143 starts with 1, matching 128.128.0.0/9. Octet three, 137, also starts with 1, matching 128.143.128.0/17. Select *interface 1*.

*† Correction for slide 4b-30.* A /15 advances by two in octet two. 128.142.0.0/15 spans 128.142.0.0 through 128.143.255.255. It does not include 128.144.0.0.
#vn[Hai mạng /16 liền nhau chưa chắc gộp đúng thành /15. Octet thứ hai của mạng đầu phải chẵn.]], [The slide incorrectly combines 128.143 and 128.144 into 128.142.0.0/15. The longest-match table is a separate question.])

#extra(14)
#sub[† A router has three backlogged queues with weights 1, 2, 3.]
On a 12 Mb/s link, the second class receives 2/6 of the capacity, or *4 Mb/s*. Equal turns with equal-sized packets would instead give all three classes the same share.
#head(22)
#sub[† Datagram 4000 B, MTU 1500 B. Why does offset start at zero?]
The offset counts original payload bytes before this fragment in units of eight. The first fragment starts at byte zero. Total length includes the 20-byte IP header. It does not contribute to offset.
#lesson("4a-20a","4.5   Fragmentation and reassembly",[Every fragment has its own IP header. Offsets count *eight-byte units* from the start of the original payload. Reassembly occurs at the destination.],[Đề cho 4.000 byte là tổng độ dài. Trừ header một lần để tìm dữ liệu gốc. Sau khi chia mới cộng header vào từng mảnh.],[Assume fragmentation allowed, header H = 20 B, MTU = 1,500 B. All non-final payloads must be multiples of eight.
$ P = 4000 - 20 = 3980 quad M = 8 floor((1500-20)/8) = 1480 $
#tab((1fr,1fr,1fr,1fr,.6fr),[Data bytes],[Payload],[Length],[Offset],[MF],[0–1479],[1480],[1500],[0],[1],[1480–2959],[1480],[1500],[185],[1],[2960–3979],[1020],[1040],[370],[0])
#vn[2960 ÷ 8 = 370. Ba mảnh giữ cùng ID. Kiểm tra tổng payload = 3980 và tổng length = 4040 do thêm hai header.]], [MF = 0 marks the last fragment. Do not use total fragment length to compute offset.])

#extra(16)
#sub[† What does the external server see? Explain both directions.]
#path([10.0.0.1:3345],[NAT],[138.76.29.7:5001],[Server])
#ans[The server sees source 138.76.29.7:5001. Its reply targets this public binding. NAT looks it up and rewrites the destination to 10.0.0.1:3345. A second private host can use the same private port because its translated binding is distinct.]
#head(23)
#sub[Link state vs distance vector]
#tab((1fr,1.5fr,1.5fr),[Feature],[Link state],[Distance vector],[Knowledge],[Complete topology],[Neighbors’ estimates],[Updates],[Flood link costs],[Exchange vectors locally],[Algorithm],[Dijkstra],[Bellman–Ford],[Risk],[Oscillation],[Loops, count-to-infinity])
*Dijkstra.* Initialize distances from the source. Repeatedly finalize the smallest tentative distance, then update unfinalized neighbors. Whenever a cost improves, record the predecessor.
$ D(b) <- min(D(b),D(a)+c(a,b)) $
*Bellman–Ford.* For each possible next hop v, add the cost to reach it and its advertised distance to y.
$ D_x(y) = min_(v in N(x)) {c(x,v)+D_v(y)} $
#tip[Dijkstra chốt node. DV so các đường đi qua hàng xóm. Một bên cần bản đồ toàn mạng; bên kia chỉ cần thông tin lân cận.]
#sub[Inside and between autonomous systems]
*OSPF* is a link-state protocol within an AS. It runs directly over IP. Area border routers connect areas to the backbone. *eBGP* learns routes from neighboring ASes; *iBGP* distributes these routes internally. BGP uses TCP and advertises prefixes with attributes such as AS-PATH and NEXT-HOP.
#tip[Thứ tự mô hình slide: ưu tiên local preference cao, AS-PATH ngắn, rồi chi phí nội bộ đến NEXT-HOP thấp. Chỉ xét tiếp khi hòa.]
#sub[ICMP and traceroute]
Ping uses echo request (8) and reply (0). UDP traceroute increases TTL. Routers return time exceeded (11/0); a closed destination port produces port unreachable (3/3).
#warn[AS-PATH lists autonomous systems, not every internal router. The closest exit is not necessarily the shortest end-to-end path.]
#head(24)
#sub[† Find the shortest path from u to z. Which neighbor receives the packet?]
#diagram(((37pt,85pt,"u"),(154pt,21pt,"v"),(154pt,149pt,"x"),(345pt,21pt,"w"),(345pt,149pt,"y"),(466pt,85pt,"z")),((0,1,"2"),(0,2,"1"),(1,2,"2"),(1,3,"3"),(2,3,"3"),(2,4,"1"),(3,4,"1"),(3,5,"5"),(4,5,"2")),177pt)
#tip[Đồ thị trên là ví dụ †. Không có cạnh trực tiếp u–w. Khi khởi tạo ghi ∞ ở w, sau khi chốt x mới có đường giá 4.]
#tab((1.15fr,1fr,1fr,1fr,1fr,1fr),[N′],[v],[w],[x],[y],[z],[u],[2,u],[∞],[1,u],[∞],[∞],[ux],[2,u],[4,x],[—],[2,x],[∞],[uxy],[2,u],[3,y],[—],[—],[4,y],[uxyv],[—],[3,y],[—],[—],[4,y],[uxyvw],[—],[—],[—],[—],[4,y],[uxyvwz],[—],[—],[—],[—],[—])
#sub[Why does w change twice?]
Via x, the cost becomes 1 + 3 = 4. Nodes y and v then tie at 2. Choose y first. Via y, w improves to 2 + 1 = 3. The cost of z becomes 2 + 2 = 4.
#ans[The shortest route is u → x → y → z with cost 4. Node y is the predecessor of z, but the first hop from u is x. The forwarding entry at u must therefore point toward x.]
#warn[Ô 3,y nghĩa là tổng cost 3 và predecessor y. Không chọn theo cạnh nhỏ nhất tách rời. Nếu hòa, chọn một node rồi dùng nhất quán.]
#head(25)
#sub[† Which neighbor should u use to reach z?]
Add the local link cost to each neighbor’s advertised distance. Do not select on advertised cost alone.
#tab((1fr,1fr,1fr,1fr),[Via],[Local],[Advertised],[Total],[v],[2],[5],[7],[x],[1],[3],[*4*],[w],[5],[3],[8])
*Answer.* Choose x. The next hop is the neighbor attaining the minimum. When an estimate changes, notify neighbors.
#tip[Hai hàng xóm cùng báo 3 nhưng x gần hơn w. Nếu giải theo vòng đồng bộ, chỉ dùng vector vòng trước.]
#sub[† Explain the loop after the x–y cost rises from 4 to 60]
#path([x],[60],[y],[1],[z])
There is also a direct x–z link of cost 50. Before the change, z reached x via y for 5. Why does y now announce 6?
#ans[y still hears z’s old estimate of 5 and adds 1. It does not know that z’s path used y. Then z adopts 7 via y, y adopts 8 via z, and so on. This is count-to-infinity. Eventually z prefers the direct link of cost 50.]
#lesson("5-37b","5.8   BGP policy and hot potato",[Choose by *local preference*, then shortest *AS-PATH*, then closest *NEXT-HOP*, followed by other tie-breakers in the slide model.],[So từng tiêu chí theo thứ tự. Chỉ xét tiêu chí tiếp theo khi các tuyến còn lại hòa nhau.],[*† Three possible exits for the same prefix.*
#tab((1fr,1fr,1fr,1fr),[Exit],[Preference],[AS count],[IGP cost],[A],[90],[1],[2],[B],[120],[3],[8],[C],[120],[3],[4])
Eliminate A despite its short path. B and C tie on preference and AS count. Choose C: lower internal cost. This is *hot potato routing*.

*Policy.* An AS may decline to advertise a route to avoid carrying transit traffic. Intra-AS routing emphasizes performance; inter-AS routing must account for policy and scale.
#vn[Nếu B chỉ qua 2 AS, B thắng trước khi xét chi phí nội bộ.]], [Hot potato minimizes internal cost to an eligible exit, not total end-to-end delay.])
#sub[† Traceroute crosses three routers. Why does TTL 4 give a different reply?]
#ans[TTL 1, 2 and 3 expire at successive routers. TTL 4 reaches the destination. If the UDP port is closed, the destination sends port unreachable instead of time exceeded.]
#head(26)
#lesson("6-7a","6.1   Frames, NICs and parity",[The link layer transfers a datagram between *physically adjacent nodes*. A network interface card implements framing and much of link access and error detection.],[Một datagram có thể qua nhiều loại link. Từng chặng tự đóng frame, kiểm tra lỗi và tháo frame trước khi chuyển tiếp.],[*Services.* Framing, medium access, error detection and sometimes local reliable delivery or flow control. Half duplex permits both directions at different times; full duplex permits simultaneous exchange.

*† Even parity.* Data 1011 has three ones. Append 1 to make four. A single flipped bit changes parity. Two flips can preserve parity.

*Two dimensions.* Compute parity for every row and column. If row 2 and column 3 alone fail under a single-bit-error assumption, flip their intersection. This locates the error, unlike a single parity bit.
#vn[Đếm số bit 1, không cộng giá trị thập phân. Kiểm tra đề yêu cầu even hay odd.]], [Detection and correction are different capabilities.])
#extra(28)
#sub[CRC: detecting corruption]
A generator G with $r+1$ bits defines an r-bit remainder. The sender appends r zeros, divides by G using XOR, then replaces the zeros with the remainder. The receiver divides the complete received bit string without appending zeros.
#tip[XOR: giống nhau cho 0, khác nhau cho 1. Không mượn, không nhớ. Giữ đủ r bit kể cả số 0 đầu.]
#sub[Ethernet service]
Ethernet is *connectionless* and *unreliable*. A receiver may discard a corrupted frame without sending a link-layer acknowledgement. Reliable TCP service is a separate end-to-end mechanism.
#warn[CRC dư 0 chỉ có nghĩa là không phát hiện lỗi. Một bit parity không chỉ ra được vị trí lỗi.]
#head(27)
#sub[How can several nodes share one channel?]
#tab((1.25fr,1.25fr,1.7fr),[Family],[Examples],[Trade-off],[Partitioning],[TDMA, FDMA],[Reserved slots or bands may be idle.],[Random access],[ALOHA, CSMA],[Efficient at low load, collisions possible.],[Taking turns],[Polling, token],[Coordination costs time.])
#sub[Slotted ALOHA]
A successful slot contains exactly one transmission. Each of N independent nodes attempts transmission with probability p. A named station must transmit while every other station stays silent.
$ P_"one named node" = p (1-p)^(N-1) $
$ P_"success" = N p (1-p)^(N-1) $
#tip[Đề ghi “a given node” thì không nhân N. “Any one node” mới nhân N. Slot có người gửi vẫn có thể bị va chạm.]
The optimum occurs at p = 1/N. For large N, maximum efficiency approaches 1/e ≈ 0.37. Pure ALOHA allows a start at any time, doubling the vulnerable interval; its maximum approaches 0.18.
#sub[CSMA/CD]
*Carrier sense* means listening before transmitting. Propagation delay allows two distant stations to hear silence before either signal reaches the other. *Collision detection* lets a station abort, send a jam signal and enter binary exponential backoff.
$ K in {0,1,...,2^m - 1} quad T_"wait" = (K times 512)/R $
#tip[m là lần va chạm, K là số được chọn ngẫu nhiên theo mô hình slide. 512 là bit times, không phải byte.]
#warn[Collision detection applies to shared half-duplex Ethernet. Modern switched full-duplex links do not require it. †]
#head(28)
#lesson("6-22a","6.7   MAC addresses and ARP",[*ARP* maps an IPv4 address to a link-layer address on the local LAN. An ARP entry includes an IP address, MAC address and lifetime.],[IP có cấu trúc phân cấp. MAC Ethernet thường dài 48 bit, viết thành sáu cặp hex. Địa chỉ MAC dùng giao frame trên chặng hiện tại.],[*Same subnet.* A compares prefixes and determines that B is local. If its ARP cache lacks B’s address, A broadcasts a query to FF:FF:FF:FF:FF:FF. The query names B’s IP. B replies directly to A with its MAC. A caches the mapping.

*† Next packet.* If the entry remains valid, A builds the frame without another broadcast. When the mapping expires it may need to ask again.
#vn[Bảng ARP trên host: IP → MAC. Bảng switch: MAC → port. Đừng điền IP vào cột địa chỉ học được của switch.]], [ARP resolves the chosen local next hop, not a hostname. DNS resolves names.])
#sub[Switch self-learning]
A layer-2 switch learns the *source MAC* and incoming port. It looks up the destination MAC to decide whether to forward, filter or flood. Old entries expire.
#tab((1.5fr,2.2fr),[Destination],[Action],[Unknown],[Flood eligible ports except ingress.],[Known on another port],[Send only to that port.],[Known on ingress],[Filter; do not send back.])
#tip[Bảng ARP trên host: IP → MAC. Bảng switch: MAC → port. Bảng định tuyến: prefix → next hop hoặc interface.]
#sub[VLAN and trunk]
A VLAN is a separate broadcast domain. Access ports connect end hosts to the chosen VLAN. A trunk carries multiple VLANs using 802.1Q tags. Routing is required between VLANs.
#tip[Hai máy khác switch vẫn có thể cùng VLAN. Hai máy cùng switch chưa chắc nhận được broadcast của nhau.]
#warn[ARP resolves the next hop on the local network. For a remote destination, the IP destination stays remote while the first frame goes to the gateway.]
#head(29)
#sub[† A sends an IP datagram to B. Which fields change at router R?]
#path([A · MAC A],[R input · L],[R output · R′],[B · MAC B])
#lesson("6-25a","6.8   Remote subnet: IP stays, MAC changes",[When the destination is remote, send the first frame to the *default gateway*. The ultimate IP destination remains the remote host in ordinary routing.],[A biết địa chỉ IP của B ở mạng khác. A không hỏi MAC của B trên LAN mình. Nó hỏi MAC của cổng router cùng LAN.],[*† A → R → B, no NAT.* R has two interfaces: L facing A and R′ facing B. Each has its own MAC.
#tab((1fr,1fr,1fr,1fr,1fr),[Link],[Src IP],[Dst IP],[Src MAC],[Dst MAC],[A → R],[A],[B],[A],[L],[R → B],[A],[B],[R′],[B])
The router removes the input frame, processes the datagram, decreases TTL, performs lookup and constructs a new frame. It can use ARP on its outgoing LAN if necessary.
#vn[Đề có NAT thì kiểm tra thêm địa chỉ IP và port bị đổi. Không được áp dụng máy móc bảng trên.]], [The gateway MAC is the frame destination. The gateway IP is not the destination of this web datagram.])

#ans[The outgoing frame needs addresses meaningful on the second LAN. R removes the first frame and builds another one. Without NAT the IP endpoints stay the same, but TTL decreases and the IPv4 header checksum changes.]
#tip[† Bài tổng hợp: laptop vừa vào LAN, chưa có thông tin lưu sẵn. DNS và web server ở ngoài subnet. Ví dụ dùng HTTP trên TCP.]
#sub[Đi theo thứ tự, mỗi bước lấy một thông tin]
#tab((1.15fr,1.6fr,2fr),[Giao thức],[Câu hỏi],[Kết quả],[DHCP],[Máy tôi dùng IP nào?],[IP, mask, gateway và DNS server.],[ARP],[Gửi frame đầu cho ai?],[MAC của cổng gateway trong LAN.],[DNS],[Tên web ứng với IP nào?],[Địa chỉ máy chủ web.],[TCP],[Hai đầu sẵn sàng chưa?],[SYN → SYN-ACK → ACK.],[HTTP],[Lấy tài nguyên nào?],[GET → response chứa HTML.])
#sub[Vì sao ARP có thể xảy ra trước DNS?]
The DNS server is outside the local subnet. Before sending the DNS query, the host needs the gateway’s MAC address to deliver the first frame. ARP resolves that local address, not the web server’s IP.
#tip[Nếu DNS server cùng subnet, máy hỏi MAC của chính DNS server. Nếu đã có bản ghi phù hợp còn hạn, có thể không cần phát ARP mới.]
#warn[Không phải lần mở trang nào cũng phát đủ năm loại gói. Kiểm tra lease, cache, kết nối sẵn có và giả định giao thức của đề.]
#head(30)
#sub[† All ports initially belong to VLAN 10. The switch table is empty.]
#diagram(((42pt,65pt,"A"),(245pt,65pt,"S1"),(245pt,15pt,"B"),(245pt,118pt,"C"),(459pt,65pt,"S2")),((0,1,"1"),(1,2,"2"),(1,3,"3"),(1,4,"4")),135pt)
*Question.* Trace A → B, B → A and C → B at S1. Why does S2 see only the first of these frames?
#tab((1fr,1fr,1fr,1.5fr),[Frame],[Learn],[Output],[Reason],[A → B],[A:1],[2, 3, 4],[B unknown],[B → A],[B:2],[1],[A on 1],[C → B],[C:3],[2],[B on 2])
#ans[S1 learns A from the source field of the first frame. B is still unknown, so S1 floods the frame, including port 4. The next two destinations are known locally, so those frames never cross the uplink.]
#sub[† Change the drawing: B moves into VLAN 20]
A and C stay in VLAN 10. Port 4 is a trunk carrying VLANs 10 and 20. Does an ARP broadcast from A reach B? Can it reach a VLAN 10 host behind S2?
#ans[The broadcast reaches C and may cross the trunk in VLAN 10. It cannot reach B because B is in a different broadcast domain. Communication between their IP subnets needs routing.]
#tip[Đừng dùng lại bảng khi đề đổi VLAN mà không xét phạm vi mới. Học theo nguồn, tra theo đích, chỉ flood trong VLAN của frame.]
#warn[Trunk carries VLANs. It does not route between them.]
#head(31)
#sub[† D = 101110, G = 1001. Why must R have three bits?]
G has four bits, so its degree is three. Append three zeros and XOR at the leading 1 until the remaining value has fewer than four significant bits.
#align(center)[`101110000 → 001010000 → 000011000`\ `000011000 → 000001010 → 000000011`]
The remainder is *011*. Send *101110011*. The receiver divides this complete string by 1001, without adding more zeros.
#tip[Viết 011, không bỏ số 0 đầu. Receiver chia thẳng codeword cho G.]
#sub[CRC · G dài r + 1 bit → giữ đúng r bit dư]
Nối r số 0 vào D. Canh bit 1 đầu của G với bit 1 đầu của phần còn lại. XOR: giống = 0, khác = 1. Lặp đến khi còn dưới r + 1 bit có nghĩa. Gửi D ghép R.

*D = 1010101, G = 10111.* r = 4. Mỗi dòng dưới là kết quả sau một lần XOR.
#tb((1fr,1fr,1fr),[*Trước*],[*G đã dịch*],[*Sau*],[`10101010000`],[`10111000000`],[`00010010000`],[`00010010000`],[`00010111000`],[`00000101000`],[`00000101000`],[`00000101110`],[`00000000110`])
#tip[R = 0110 → gửi 10101010110. Receiver chia thẳng, không nối 0. Dư 0 = no error detected. Parity 1D phát hiện số lẻ bit lỗi; 2D sửa một lỗi ở giao hàng/cột.]
#sub[† Four ALOHA stations, each transmitting with probability 1/4]
$ P_"success" = 4 times 1/4 times (3/4)^3 = 0.421875 $
$ P_"idle" = (3/4)^4 = 0.31640625 $
$ P_"collision" = 1 - P_"success" - P_"idle" = 0.26171875 $
#ans[The probability exceeds 0.37 because 0.37 is the large-N limit, not an upper bound for every finite N.]
#sub[† Third Ethernet collision, K = 4, R = 100 Mb/s]
$ "† m = 3:" quad K in {0,1,2,3,4,5,6,7} $
$ T_"wait" = (K times 512)/R = (4 times 512)/10^8 "s" = 20.48 "µs" $
$ "efficiency" approx 1/(1+5 t_"prop"/t_"trans") $
#tip[Hai máy cùng nghe rảnh vẫn có thể va chạm vì tín hiệu của máy kia chưa đến. Khi đang gửi mà phát hiện va chạm, dừng thay vì gửi hết frame.]
#head(32)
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
