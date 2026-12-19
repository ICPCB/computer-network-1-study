#import "style.typ": blue
#set document(title:"Computer Network 1: Exam Guide")
#set text(font:"Arial",size:11.4pt,fill:rgb("#192b3b"),lang:"en")
#set par(leading:.61em,spacing:8pt)
#show math.equation: set text(font:"New Computer Modern Math",size:12.7pt)
#show math.equation.where(block:true):set block(above:7pt,below:7pt)
#let sub(t)=block(width:100%,above:11pt,below:7pt,fill:rgb("#edf4fb"),inset:(x:8pt,y:6pt),text(12pt,weight:"bold",t))
#let tip(x)=block(above:7pt,below:8pt,text(11pt,fill:blue,x))
#let warn(x)=block(above:7pt,below:9pt,inset:(left:8pt),stroke:(left:1.5pt+rgb("#b77528")),text(10.8pt)[*Common mistake:* #x])
#let tab(n,..cells)=table(columns:n,stroke:(bottom:.45pt+luma(190)),inset:(x:5pt,y:5pt),fill:(_,y)=>if y==0{rgb("#e8edf1")},..cells)
#let tb=tab
#let lesson(ref,t,k,v,b,r)={sub(t.split("   ").last());k;tip(v);b;warn(r)}
#let extra(n)={
 if n==13 [#sub[† Same subnet? Check both masks]
 A = 10.0.0.5/24 sees .0–.255, so B = 10.0.0.250 appears local. B uses /25 and sees .128–.255, so A appears remote. Their configured network prefixes differ.
 #tip[Compare the result of the mask operation at both ends. Sharing the first three octets is not enough.]]
 if n==14 [#tip[† The .4 and .5 /24 networks fit in 192.168.4.0/23. The .5 and .6 networks cross a /23 boundary.]]
 if n==15 [#tip[The blocks use 512 + 256 + 128 + 64 + 4 × 4 = 976 addresses. The next unused address is 172.16.3.208.]]
 if n==16 [#sub[† MTU not divisible by eight · 3000 B, H = 20, MTU = 1000]
 $8 floor(980/8) = 976$. Data: 976, 976, 976, 52. Length: 996, 996, 996, 72. Offset: 0, 122, 244, 366. MF: 1, 1, 1, 0. Check: 976 × 3 + 52 = 2980.]
 if n==17 [#sub[IPv6 vs IPv4 · tunneling]
 IPv6 uses 128-bit addresses, a 40-byte base header, Hop Limit and Next Header. No base-header checksum or fragmentation by routers. A tunnel carries the complete IPv6 packet inside IPv4; the tunnel exit removes the outer header.
 #tip[† A 1,200 B IPv6 payload gives a 1,240 B inner packet and a 1,260 B IPv4 packet with no IPv4 options.]]
 if n==22 [#sub[† If only server capacity doubles]
 With server upload 20 Mb/s in the example above, CS needs at least max(20, 20) = 20 s. P2P needs at least max(5, 20, 400/30) = 20 s. The slowest download is now decisive.]
 if n==28 [#sub[Ethernet frame]
 Destination MAC 6 B + source MAC 6 B + type 2 B + data and padding 46–1500 B + CRC 4 B = 64–1518 B untagged, excluding preamble. † A 40 B datagram needs 6 B padding. IP total length remains 40 B.]
}

#let ansintro(q,a)=block(above:3pt,below:9pt)[*#q* #a]
#let chapters=((2,3,"Network fundamentals"),(4,6,"Application layer"),(8,12,"Transport layer"),(16,19,"Network layer: data plane"),(23,24,"Network layer: control plane"),(26,29,"Link layer and LANs"))
#let names=("Layers, bits and bytes, delay, loss and throughput","Packet timeline: which packet must wait?","HTTP methods, status codes, cookies and email","DNS records, caching, P2P and BitTorrent","Trace DNS queries and count HTTP round trips","Cache delay, file distribution and HTTP/2","TCP vs UDP, sockets and reliable data transfer","Sequence numbers, ACKs and connection setup","Sliding windows, Go-Back-N, SR and checksum","RTT, flow control and congestion control","TCP trace: out-of-order segments","Loss, duplicate ACKs and fast retransmit","GBN vs SR, utilization and checksum","Read a Reno graph, calculate timeout and rwnd","IPv4 prefix, subnet mask and usable hosts","Router ports, queues and scheduling","DHCP, NAT, fragmentation and IPv6","Find the network, broadcast and host range","Read a topology and allocate VLSM subnets","Equal subnets, aggregation and longest prefix","Fragment offsets and NAT translation","Link state, distance vector, OSPF and BGP","Dijkstra: shortest path and next hop","Bellman–Ford, routing loops and BGP policy","Ethernet frames, parity and CRC","ALOHA, CSMA/CD and shared channels","ARP, switch learning and VLANs","Trace IP and MAC addresses across a router","Build a switch table and trace a VLAN broadcast","CRC division, ALOHA probability and backoff","Fill-in keywords, ports, units and short answers")
#let ch(p)=chapters.filter(c=>c.first()<=p).len()
#let kind(p)=if p==32 {"REFERENCE"}else if p>=chapters.at(ch(p)-1).at(1){"PRACTICE"}else{"THEORY"}
#let quick = ("4 · HTTP and units", "4 · HTTP and units", "1 · TCP / 3 · Reno", "2 · IP", "5 · Routing", "6 · LAN")
#set page(paper:"a4",margin:(x:44pt,top:38pt,bottom:40pt),footer:context {
 let p=counter(page).get().first()
 if p>1 {text(9pt,fill:blue)[#link(<index>)[Contents] #h(1fr) #if p < 32 [Quick Reference: #quick.at(ch(p)-1) · ] #p / 32]}
})
#let head(p)=[#pagebreak()#block(width:100%,below:10pt,inset:(bottom:8pt),stroke:(bottom:.8pt+blue))[#grid(columns:(1fr,auto),gutter:9pt,align:horizon,[#text(10pt,fill:blue,weight:"bold")[#if p!=32 [CHAPTER #ch(p)    /    ]#kind(p)]#v(3pt)#text(16pt,weight:"bold",names.at(p - 2))],text(24pt,weight:"bold",fill:blue,str(p)))]#label("p"+str(p))]
#let ans(x)=block(width:100%,stroke:(left:2pt+blue),inset:(left:9pt),above:8pt,below:10pt)[*Model answer.* #x]
#let path(..nodes)=block(width:100%,above:10pt,below:10pt,align(center,nodes.pos().map(n=>box(inset:(x:9pt,y:8pt),radius:4pt,fill:rgb("#e7f1fa"),stroke:.6pt+blue,text(10.5pt,weight:"bold",n))).join([ #text(fill:blue)[→] ])))
#let diagram(nodes,edges,h)=block(width:100%,height:h,above:8pt,below:9pt,{
 for (i,j,v) in edges {let (x,y,_)=nodes.at(i);let (a,b,_)=nodes.at(j);place(line(start:(x,y),end:(a,b),stroke:1.2pt+blue));if v!="" {place(dx:(x+a)/2-13pt,dy:(y+b)/2-8pt,box(width:26pt,fill:white,inset:2pt,align(center,text(10pt,v))))}}
 for (x,y,v) in nodes {place(dx:x - 23pt,dy:y - 11pt,box(width:46pt,height:22pt,radius:5pt,fill:rgb("#e8f2fc"),stroke:.7pt+blue,align(center+horizon,text(10pt,weight:"bold",v))))}
})
#text(20pt,weight:"bold")[Computer Network 1] #h(1fr) #text(11pt,fill:blue)[EXAM GUIDE   /   90 MIN] <index>
#block(above:6pt,below:6pt)[Read the theory first, then try the worked problems at the end of each chapter. † marks an added example or note.#linebreak()
#text(fill:blue,size:10.5pt)[Units 2–3 · HTTP 6 · Seq/ACK 12–13 · Reno 15 · subnets 19–20 · routing 24–25 · keywords 32.]]
#for p in range(2,33) {
 if p!=32 and chapters.at(ch(p)-1).first()==p {block(width:100%,above:6pt,below:2pt,inset:(x:5pt,y:3pt),fill:rgb("#e6eef8"),text(11pt,fill:blue,weight:"bold")[Chapter #ch(p)   ·   #chapters.at(ch(p)-1).last()])}
 block(width:100%,above:0pt,below:0pt,inset:(x:5pt,y:3.9pt),stroke:(bottom:.3pt+luma(220)),link(label("p"+str(p)),grid(columns:(69pt,1fr,25pt),align:horizon,text(10pt,fill:if kind(p)=="PRACTICE"{blue}else{luma(85)},if p==32{"Reference"}else if kind(p)=="PRACTICE"{"Practice"}else{"Theory"}),text(11.2pt,names.at(p - 2)),align(right,text(11.5pt,weight:"bold",str(p))))))
}
#head(2) #ansintro[Why can a packet arrive late or disappear?][A host splits data into packets. Each router must receive, queue and forward them. If a full queue cannot accept a packet, the packet is lost.]
#sub[Protocol, layering and encapsulation]
Protocols define the *format, order* of messages sent and received among network entities, and *actions taken* on message transmission, receipt. [1-6]
#sub[What is the unit of data at each layer?]
#tab((1.25fr,1fr,2fr),[Layer],[Unit],[Role],[Application],[Message],[HTTP request, DNS query.],[Transport],[Segment],[Process-to-process delivery.],[Network],[Datagram],[Host-to-host delivery.],[Link],[Frame],[Transfer between neighbors.],[Physical],[Bits],[Signals on the medium.])
*Encapsulation.* The sending host adds headers as data travels down the stack. A router removes the incoming frame and builds a new one for the next link.
#sub[Packet switching vs circuit switching]
*Store-and-forward* means a router receives the entire packet before transmitting it on the next link. Packet switching shares resources on demand. Circuit switching reserves capacity by frequency (FDM) or time (TDM).
#sub[Four sources of delay]
$ d_"nodal" = d_"proc" + d_"queue" + L/R + d/s $
#tab((1fr,2.5fr),[Delay],[What takes time?],[Processing],[Inspect the header and select an output.],[Queueing],[Wait behind earlier packets.],[Transmission],[Put L bits onto a link at R bits/s.],[Propagation],[A bit travels d meters at s meters/s.])
*Traffic intensity* $rho=(L a)/R$, where a is the mean packet arrival rate. As load approaches capacity, queueing can grow rapidly. *Throughput* measures delivered bits per unit time. A bottleneck constrains the path rate.
#sub[† Bits, bytes and link rates · 1 byte (B) = 8 bits (b)]
#tab((.9fr,1.3fr,1.4fr,1.75fr),
  [*Prefix*],[*File size*],[*Bits*],[*Link rate*],
  [kilo (k)],[1 kB = 10³ B],[1 kb = 10³ b],[1 kbps = 10³ bit/s],
  [mega (M)],[1 MB = 10⁶ B],[1 Mb = 10⁶ b],[1 Mbps = 10⁶ bit/s],
  [giga (G)],[1 GB = 10⁹ B],[1 Gb = 10⁹ b],[1 Gbps = 10⁹ bit/s])
#tip[Bytes × 8 = bits, so 1 MB/s = 8 Mb/s. Use bits and bit/s in L/R (see page 3). A faster link does not reduce d/s.]
#head(3)
#sub[† A sends two 1,000-byte packets. Explain the waiting time.]
#path([Host A],[8 Mb/s],[Router R],[4 Mb/s],[Host B])
Ignore processing and propagation. R uses store-and-forward. Why does the second packet wait even though there is no other sender?
#grid(columns:(84pt,1fr,1fr,1fr,1fr,1fr),gutter:2pt,..("Time (ms)","0–1","1–2","2–3","3–4","4–5","A → R","P1","P2","","","","R → B","","P1","P1","P2","P2").map(s=>block(width:100%,inset:6pt,fill:if s=="P1"{rgb("#cee4ff")}else if s=="P2"{rgb("#d3efdf")}else{luma(244)},align(center,text(10pt,s)))))
#tip[Read the timeline from left to right. At 2 ms, P2 is fully at R, but the link to B is still sending P1.]
*Transmission time per packet* [1-16, 1-26] $t = L/R$. Divide the packet length by the link rate.
#tip[Convert the packet size to bits. The rate in Mb/s already uses bits, with M = one million.]
$ L = 1000 "B" times 8 "bit/B" = 8000 "bits" $
$ R_1 = 8 "Mbps" = 8 times 10^6 "bit/s" $
$ t_1 = L/R_1 = 8000/(8 times 10^6) "s" = 0.001 "s" = 1 "ms" $
$ t_2 = L/R_2 = 8000/(4 times 10^6) "s" = 0.002 "s" = 2 "ms" $
#ans[Packet 2 reaches R at 2 ms. The outgoing link is busy until 3 ms, so packet 2 waits 1 ms and reaches B at 5 ms. The 4 Mb/s link is the bottleneck.]
#sub[† What changes when only the cable length doubles?]
A 1,500-byte packet crosses 200 km at 10 Mb/s. Signal speed is $2 times 10^8$ m/s. Processing takes 0.1 ms, queueing 2 ms.
$ d_"trans" = (1500 times 8)/10^7 "s" = 1.2 "ms" quad d_"prop" = 200000/(2 times 10^8) "s" = 1 "ms" $
$ d_"total" = 0.1 + 2 + 1.2 + 1 = 4.3 "ms" $
#ans[Only propagation doubles if other delays stay fixed. The new total is 5.3 ms, not 8.6 ms.]
#sub[† Ten flows share a 60 Mb/s backbone equally]
Access rates are 20 and 12 Mb/s. Each flow gets at most min(20, 12, 60/10) = 6 Mb/s. A 15 MB file therefore needs at least 20 s. Increasing only the server access rate does not help.
#tip[15 MB is 120 Mb. Dividing by 6 Mb/s gives seconds. Multiply by 1,000 only if the answer needs milliseconds.]
#sub[† What if packets can overlap on successive links?]
$ T=(K+P-1)L/R $
For P equal packets crossing K equal-rate links, the first takes K transmission slots. Each later packet adds only one slot because different links work simultaneously. With 3 packets, 2 links and 4 ms per slot, the last packet arrives at 16 ms, ignoring all other delays.
#head(4) #ansintro[What happens when you open a web page?][DNS finds the server address. With HTTP/1.1, the browser opens a TCP connection and requests the page. The response tells it what happened.]
#tip[Read the status code first. It tells you whether to use the cached copy or expect a new response.]
#sub[HTTP requests and responses]
*HTTP is stateless.* The protocol does not require a server to remember earlier requests from the same client. A persistent TCP connection can carry several requests without making HTTP stateful.
#tab((1fr,2.8fr),[Method],[Purpose],[GET],[Retrieve a resource.],[HEAD],[Get headers without the body.],[POST],[Submit data for processing.],[PUT],[Create or replace the target resource.])
#sub[Recognize the response code]
#tab((1fr,1.7fr,2fr),[Code],[Keyword],[Meaning],[200],[OK],[Request succeeded.],[301],[Moved Permanently],[Use the new URL.],[304],[Not Modified],[Reuse the cached copy.],[400],[Bad Request],[Invalid request.],[404],[Not Found],[Resource not found.],[505],[Version Not Supported],[Unsupported HTTP version.])
#sub[Why can a stateless website remember a cart?]
The server stores the cart in a database and sends an identifier in a *Set-Cookie* response header. The browser stores it and returns it in a *Cookie* request header. The server uses the identifier to retrieve the cart.
#tip[Trace the identifier through four places: response header, browser storage, later request header and site database.]
#sub[Email: sending vs reading]
*SMTP* pushes mail between mail servers over TCP port 25. *IMAP* lets a user read and manage a mailbox. Webmail uses HTTP between the browser and the web service.
#tip[HTTP GET pulls a resource. SMTP pushes a message. Check which two systems the question connects.]
#sub[Persistent connections and caching]
Non-persistent HTTP uses a new TCP connection per object. Persistent HTTP reuses one. A web cache acts as both server to the browser and client to the origin. Conditional GET uses a validator such as If-Modified-Since; a 304 response carries no object body.
#head(5)
#sub[DNS · who asks next?]
*DNS* is a distributed, hierarchical database. A local resolver can answer from cache. Otherwise, it can consult root, TLD and authoritative servers. A central design would create a single point of failure, high traffic, long distances and maintenance problems.
#tip[In an iterative query, the server can tell you whom to ask next. In a recursive query, it finds the answer for you. TTL limits cache lifetime.]
#tab((.7fr,1.25fr,1.9fr),[Type],[Name],[Value],[A],[Hostname],[IPv4 address],[NS],[Domain],[Authoritative server name],[CNAME],[Alias],[Canonical name],[MX],[Domain],[Mail server name])
#sub[Client–server and peer-to-peer]
In client–server distribution, one server must upload N copies of an F-bit file. In P2P, the server must inject at least one copy; peers can also upload. Let $u_s$ be server upload, $u_i$ peer uploads and $d_"min"$ the slowest download.
$ D_"CS" >= max((N F)/u_s,F/d_"min") $
$ D_"P2P" >= max(F/u_s,F/d_"min",(N F)/(u_s+sum_i u_i)) $
#tip[Each term gives a lower bound. Transfers can overlap, so take the largest bound instead of adding them.]
#sub[BitTorrent]
A tracker helps a joining peer find neighbors. *Rarest first* prioritizes scarce chunks. *Tit-for-tat* favors peers supplying high data rates. In the slide model, four preferred neighbors are reconsidered every ten seconds and an additional peer is optimistically unchoked every thirty seconds.
#warn[An MX record gives a server name, not its IP address. Rarest first picks a chunk; tit-for-tat picks a peer.]
#head(6)
#sub[† Which query is iterative? Explain arrows 2–7.]
#let dnsrow(a,b)=grid(columns:(1fr,1fr),gutter:8pt,block(fill:rgb("#eaf3fc"),inset:7pt,width:100%,a),block(fill:luma(244),inset:7pt,width:100%,b))
#dnsrow[1  Host → Resolver: www.example.com?][8  Resolver → Host: 192.0.2.8]
#dnsrow[2  Resolver → Root][3  Root → Resolver: ask .com]
#dnsrow[4  Resolver → .com TLD][5  TLD → Resolver: ask example.com]
#dnsrow[6  Resolver → Authoritative][7  Authoritative → Resolver: 192.0.2.8]
#tip[Follow arrows 1 to 8 in order. Ask who sends queries 2, 4 and 6.]
#ans[The resolver makes iterative queries. Root and TLD servers return referrals; neither contacts the next server on the resolver’s behalf. The host can still request recursive service from its resolver.]
*Change one condition.* A valid cached A record lets the resolver answer directly. Only exchanges 1 and 8 remain. If the four RTTs are 2, 18, 25 and 15 ms, the lookup drops from 60 to 2 ms.
#sub[† 1 HTML + 5 images · connections ≠ RTTs ≠ time]
Same server, cold TCP, RTT = 40 ms. Ignore DNS, TLS and transmission time. First fetch the HTML: 1 RTT to open TCP + 1 RTT for the request and response.
#tab((2fr,1fr,1fr,1fr),[HTTP mode],[TCP total],[RTTs],[Time],
[Non-persistent, serial],[1 + 5 = 6],[2 × 6 = 12],[480 ms],
[Non-persistent, 3 parallel],[6],[2 + 2 × 2],[240 ms],
[Persistent, serial],[1],[2 + 5],[280 ms],
[Persistent, pipelined],[1],[2 + 1],[120 ms])
#tip[The HTML reveals the image URLs. A limit of three parallel connections gives two batches (three images, then two), but still six TCP connections in total. Count a cold DNS lookup once for this host.]
#sub[† Explain what would change in a recursive DNS diagram]
#path([Resolver],[Root],[TLD],[Authoritative])
#ans[In a fully recursive example, each server asks the next one and returns the result to its caller. The root contacts the TLD itself instead of sending the resolver a referral. This shifts work toward the upper levels.]
#tip[To explain the figure, name an arrow and say what it proves. The resolver sends step 4, so the root only gave a referral in step 3.]
#head(7)
#sub[† A cache reports 40% hits. Why can delay fall sharply?]
#lesson("2-24b","2.4   Web cache and Conditional GET",[A *web cache* acts as server to the browser and client to the origin. A *conditional GET* checks whether a stored copy is still current.],[A local hit avoids sending the object over the access link. If the cache must check freshness, the request can still travel to the origin.],[*Access link.* 15 requests/s, 100,000 bits/object, 1.54 Mb/s link. A fraction 0.4 are served locally without external traffic.
$ rho_0 = (15 times 100000)/(1.54 times 10^6) approx 0.974 $
$ rho_1 = (1-0.4) rho_0 approx 0.584 $
$ "† mean delay" = 0.4 times 0.01 + 0.6 times 2.01 = 1.21 "s" $
#tip[Here a hit takes 0.01 s and a miss takes 2.01 s. If If-Modified-Since shows the file is unchanged, the server returns 304 without the object body.]], [A 304 response saves the object transfer, but the request still takes a round trip.])

#ans[The access link was operating near capacity. Serving 40% locally lowers the offered load and reduces queueing. The average delay must weight hits and misses separately.]
#sub[† Compare file distribution limits]
F = 100 Mb, N = 4, server upload 10 Mb/s, slowest download 5 Mb/s. Each peer uploads 2.5 Mb/s. Which constraint is active?
$ D_"CS" >= max(400/10,100/5) = 40 "s" $
$ D_"P2P" >= max(100/10,100/5,400/(10+4 times 2.5)) = 20 "s" $
#extra(22)
#tip[These are lower bounds. Even with a fast server, the slowest peer download can still limit the group.]
#sub[† Short answer: why does HTTP/2 still suffer from loss?]
#ans[HTTP/2 interleaves frames from different streams. The underlying TCP connection still delivers bytes in order, so a missing segment can delay data for several streams. HTTP/3 uses QUIC over UDP with independent stream delivery.]
#head(8) #ansintro[How does a reply reach the right app?][The IP address identifies the host. The transport header lets the host select a socket. TCP also recovers missing bytes; UDP leaves recovery to the application.]
#sub[Transport services]
The transport layer provides *logical communication* between application processes running on different hosts. IP delivers to the host. The transport layer delivers to the appropriate socket.
#tab((1fr,1.35fr,1.3fr),[Feature],[TCP],[UDP],[Connection],[Handshake],[Connectionless],[Delivery],[Reliable, in order],[Best effort],[Control],[Flow and congestion],[Neither built in],[Header],[20 B base],[8 B])
#sub[Demultiplexing: two clients contact B on port 80]
† A:9157 → B:80 and C:9157 → B:80 differ in source IP. TCP assigns distinct connected sockets using the 4-tuple. In the slide’s UDP model, datagrams to the same destination port on B can use one socket.

*Why UDP?* No connection setup and a small header reduce overhead. A live application may prefer timely playback over waiting for late retransmissions. Neither TCP nor UDP guarantees a deadline or minimum throughput.
#warn[UDP Length includes the 8-byte header. TCP Seq advances by data bytes, not the IP or TCP header length.]
#sub[Read an FSM transition: event above, action below]
#tab((.7fr,1.7fr,2.1fr),[RDT],[Problem],[Mechanism],[1.0],[Perfect channel],[Send once, deliver],[2.0],[Bit errors],[Checksum, ACK / NAK],[2.1],[Corrupt feedback],[Resend; Seq 0/1 detects duplicates],[2.2],[No NAK],[ACK the last correct packet],[3.0],[Lost data or ACK],[Timeout: resend, restart timer])
#tip[If ACK 0 arrives while waiting for ACK 1, rdt2.2 resends packet 1. rdt3.0 ignores ACK 0 and keeps the timer running. The receiver may already have delivered a packet whose ACK was lost.]
*Short answer.* A sequence number lets the receiver recognize a retransmission and acknowledge it again without delivering duplicate data to the application. A timer lets the sender recover when no feedback arrives.
#tip[In a state diagram, read the current state, event above the arrow, action below it and next state. A loop returns to the same state.]
#head(9)
#tip[For each row, ask: Which byte am I sending first? Which byte do I still need from the other side?]
#sub[Seq: where does this segment start?]
*Sequence number:* byte-stream number of the first byte in the segment’s data. † A sends HELLO, one byte per letter, starting at Seq 100.
#tab((1.25fr,1fr,1fr,1fr,1fr,1fr),[Letter],[H],[E],[L],[L],[O],[Byte],[100],[101],[102],[103],[104])
$ "Next Seq for A" = 100+5 = 105 $
#sub[ACK: which byte is still missing?]
*Acknowledgement number:* the next byte expected from the other side. B has bytes through 104, so it sends ACK 105. B’s own stream starts at 700.
#tab((1fr,.8fr,.8fr,.7fr,2fr),[From],[Seq],[ACK],[Len],[Meaning],[A → B],[100],[700],[5],[A sends HELLO.],[B → A],[700],[105],[2],[B ACKs and sends OK.],[A → B],[105],[702],[0],[A only ACKs OK.],[A → B],[105],[702],[3],[A sends three bytes.])
#tip[The last two rows use the same Seq because a pure ACK uses no sequence space. Sending data and an ACK together is piggybacking.]
#sub[What consumes sequence space?]
#tab((1.1fr,2.8fr),[Segment],[Update],[New data],[Add payload bytes only.],[Pure ACK],[No change.],[SYN or FIN],[Add one for each flag.],[Retransmission],[Reuse the original byte numbers.])
#warn[Keep the two streams separate. If B sends 2 bytes, only B’s next Seq rises by 2. For a gap, see page 12.]
#sub[Connection setup and teardown]
A → B SYN x   /   B → A SYN y, ACK x+1   /   A → B Seq x+1, ACK y+1. Each endpoint sends its own FIN to close its sending direction. ACK and FIN may be combined.
#sub[Fast retransmit]
The receiver acknowledges the next missing byte. An out-of-order segment can trigger an immediate duplicate ACK. In the slide model, three additional ACKs for the same missing data trigger retransmission before timeout.
#tip[The first ACK 100 is the original. Count the next three ACKs of 100 as repeats. Resend the unacknowledged segment with the lowest Seq.]
#head(10)
#sub[Sliding window]
A sender can have multiple unacknowledged packets in flight. *Base* is the oldest unacknowledged packet. For window size N, the last permitted number is base + N − 1.
#tab((1.1fr,1.4fr,1.4fr),[Rule],[Go-Back-N],[Selective Repeat],[ACK n],[All packets through n],[Only packet n],[Out of order],[Discard in this model],[Buffer within window],[Timer],[Oldest unACKed],[One per packet],[Timeout],[Resend outstanding group],[Resend one packet])
#tip[GBN ACKs the last in-order packet. TCP ACKs the next expected byte. SR ACKs each packet but cannot move its window past a missing base.]
#sub[Sequence space and utilization]
With k bits, there are $2^k$ sequence numbers. To avoid overlap between old and new receive windows, SR requires $2N <= 2^k$. For GBN with a one-packet receiver, $N <= 2^k - 1$.
$ U_"sender" = min(1,(N times L/R)/("RTT"+L/R)) $
Assume negligible ACK transmission and no loss. For stop-and-wait, set N = 1. L is in bits and R in bits/s. Express both times in the same unit.
#sub[Internet checksum]
Add the 16-bit words using one’s-complement addition. Wrap every carry from the most significant position back into the low end. Flip the final sum to obtain the checksum.
#tip[The receiver includes the checksum in the sum. All ones means no error was detected. CRC uses XOR and has no carry.]
#warn[Move the sender window when an ACK reaches the sender, not when a packet reaches the receiver.]
#head(11)
#tip[Use RTT and its variation to compute a timeout. Use window sizes and bytes in flight to compute how much to send.]
#sub[TimeoutInterval: when should the sender retransmit?]
*SampleRTT* measures the time between sending a segment and receiving its ACK. Ignore retransmitted samples in the slide model. A short timeout causes unnecessary retransmissions; a long one delays recovery.
$ E_"new" = (7 E_"old" + "SampleRTT")/8 $
$ D_"new" = (3 D_"old" + abs("SampleRTT" - E_"new"))/4 $
$ "TimeoutInterval" = E_"new" + 4 D_"new" $
#sub[Flow control: how much room is left at the receiver?]
*rwnd* is the receive window advertised by the receiver. *cwnd* is the sender’s congestion window. The smaller window limits outstanding data.
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
$ "InFlight" = "LastByteSent" - "LastByteAcked" $
$ "Sendable" = max(0,min("rwnd","cwnd")-"InFlight") $
#sub[Congestion control · Reno vs Tahoe]
*Slow start:* each new ACK increases cwnd by 1 MSS. With one ACK per segment, cwnd doubles per RTT. At the threshold, switch to *congestion avoidance*: increase by approximately 1 MSS per RTT.
#tab((1.4fr,1.4fr,1.15fr),[Event],[Reno],[Tahoe],[Timeout],[1 MSS],[1 MSS],[Third duplicate ACK],[ssthresh + 3 MSS],[1 MSS],[Another dup in recovery],[Add 1 MSS],[—],[New ACK covers loss],[Return to ssthresh],[—])
#tip[In the slide model, halve cwnd just before the loss to get the new threshold. AIMD means additive increase, multiplicative decrease.]
#warn[Flow control protects the receiver; congestion control protects the network. Convert cwnd from MSS to bytes before comparing it with rwnd.]
#head(12)
#sub[† B expects byte 600 and buffers out-of-order data. Find both ACKs.]
#block(width:100%,height:157pt,{
 for (x,t) in ((58pt,"Host A"),(437pt,"Host B")){place(dx:x - 19pt,text(weight:"bold",t));place(line(start:(x,17pt),end:(x,153pt),stroke:1pt))}
 for (a,b,c,d,t,off) in ((58,29,437,108,"A2 · Seq 600, 60 B",64),(58,60,437,73,"A3 · Seq 660, 80 B",65),(437,80,58,122,"ACK ?",325),(437,119,58,148,"ACK ?",325)){
 let x=a*1pt;let y=b*1pt;let u=c*1pt;let v=d*1pt;let w=if c>a{-7pt}else{7pt};place(line(start:(x,y),end:(u,v),stroke:1.2pt+blue));place(polygon((u,v),(u+w,v - 4pt),(u+w,v+3pt),fill:blue));place(dx:off*1pt,dy:y - 11pt,box(fill:white,inset:1pt,text(10pt,t)))}
})
#tip[Time runs downward. The arrowheads at B show that A3 arrives first, even though A2 was sent first. Crossing lines are not a collision.]
#ans[B first sends ACK 600. It has bytes 660–739 but is missing 600–659. Once A2 arrives, the contiguous range ends at 739, so B sends ACK 740. Without buffering, the second ACK would be 660.]
#sub[Exercise 4 · A3 arrives before A2. Complete the trace. † No SYN.]
#tab((1.1fr,.7fr,.7fr,.65fr,2.35fr),[Packet],[Seq],[ACK],[Len],[Bytes and arrival order],[A1 →],[500],[1200],[100],[B gets 500–599],[← B1],[1200],[600],[50],[A gets 1200–1249],[A2 →],[600],[1250],[60],[600–659 in flight],[A3 →],[660],[1250],[80],[B buffers 660–739],[← ACK],[1250],[*600*],[0],[B still needs 600],[A2 arrives],[—],[—],[—],[B has 500–739],[← B2],[*1250*],[*740*],[40],[B sends 1250–1289],[A4 →],[740],[1290],[120],[A sends through 859],[← B3],[1290],[860],[60],[B sends through 1349])
#tip[A pure ACK leaves B2’s Seq at 1250. A2 arrives late; A has not sent it twice.]
#sub[Exercise 5 · A5 is lost. What does B acknowledge? † A starts at 100, B at 300.]
A1 carries 40 B. B1 sends ACK 140 with 30 B. A2–A4 carry 50, 50 and 100 B. B2 sends Seq 330, ACK 340 with 40 B. A5 and A6 each carry 80 B and ACK 370. Assume B buffers out-of-order data.
#tab((1fr,1.15fr,1.4fr,1.45fr),[Event],[A’s bytes],[B holds],[B’s next byte],[A5 lost],[340–419],[100–339],[340],[A6 arrives],[420–499],[Also 420–499],[340],[A5 resent],[340–419],[100–499],[*500*])
#head(13)
#tip[Read each row in its send direction. Mark the original ACK before counting repeats. Both initial Seq values refer to data, not SYN.]
#sub[Exercise 3 · Both streams start at 0. B3 is lost. Find the repeated ACK.]
† Ignore SYN. Read from top to bottom. Values are recorded at send time. This exercise counts repeated ACK numbers even on packets carrying data.
#tab((.65fr,1fr,.65fr,.7fr,.65fr,2.25fr),[Step],[Packet],[Seq],[ACK],[Len],[Reason],[1],[A1 →],[0],[0],[20],[A sends 0–19],[2],[← B1],[0],[20],[10],[B sends 0–9],[3],[A2 →],[20],[10],[30],[A expects 10],[3],[A3 →],[50],[10],[30],[A sends through 79],[4],[← B2],[10],[80],[20],[B sends 10–29],[4],[← B3 ×],[30],[80],[20],[30–49 lost],[5],[A4 →],[80],[*30*],[40],[Original ACK for B2],[6],[← B4],[50],[120],[30],[Gap before 50–79],[7],[A5 →],[120],[*30*],[20],[Repeat 1],[7],[A6 →],[140],[*30*],[20],[Repeat 2],[7],[A7 →],[160],[*30*],[20],[Repeat 3],[8],[← B3],[*30*],[*180*],[20],[Old Seq, new ACK])
#tip[B used bytes 30–49 when it first sent B3, even though B3 was lost. B4 starts at 50. The retransmission reuses 30–49.]
#sub[Why does B retransmit B3 rather than B4?]
Under the exercise convention, A4 acknowledges all bytes through 29. A5, A6 and A7 repeat ACK 30. The earliest missing byte is 30, so B retransmits B3 before timeout. B has received A’s bytes through 179, hence ACK 180.
#sub[What if A buffered B4?]
After B3 arrives, A has bytes 0–79 and sends ACK 80. If A discarded B4, it has only 0–49 and sends ACK 50 instead.
#warn[† RFC 5681 §2 uses a stricter definition of a duplicate ACK. Repeating an ACK number on a data segment is not enough. State the simplified rule when using this table.]
#sub[† What if 500 is the SYN sequence number?]
SYN 500 → SYN-ACK 1200, ACK 501 → ACK 1201, Seq 501. A sends bytes 501–600, so B expects 601. A FIN at 601 is acknowledged with 602.
#warn[Do not add one twice. A data segment already labeled Seq 500 starts at 500.]
#head(14)
#sub[Exercise 1 · N = 4. Packet 2 is lost. Trace the GBN sender window.]
#tab((2fr,1.1fr,1.6fr),[Sender event],[Window],[Action],[Send 0–3],[0  1  2  3],[Wait for ACK],[ACK 0],[1  2  3  4],[Send 4],[ACK 1],[2  3  4  5],[Send 5],[ACK 1 repeats × 3],[2  3  4  5],[No slide],[Timeout 2],[2  3  4  5],[Resend 2–5],[ACK 2],[3  4  5  6],[Send 6],[ACK 3],[4  5  6  7],[Send 7],[ACK 4],[5  6  7  8],[Send 8],[Final ACK 8],[9  10  11  12],[Through 8])
#tip[The right edge is base + N − 1. Move the window when an ACK reaches A. The TCP rule for three duplicate ACKs does not apply to GBN.]
#sub[How would Selective Repeat differ?]
SR buffers packets 3, 4 and 5 and acknowledges each individually. The sender marks all three, but base stays at 2. Only packet 2 times out. When ACK 2 arrives the sender advances to 6; the receiver can deliver 2–5 in order once 2 arrives.
#sub[† Minimum window for target utilization]
Assume negligible ACK transmission, no losses, L = 8,000 bits, R = 1 Gb/s and RTT = 30 ms. One transmission takes 0.008 ms. To keep utilization at least 80%:
$ N >= (0.8 times (30+0.008))/0.008 = 3000.8 $
*Answer: 3001 packets.* Full utilization needs 3751. For N = 1, utilization = 0.008 / 30.008 ≈ 0.0267%.
#sub[Internet checksum · one’s complement]
#tab((1.55fr,1.45fr,1.45fr),[Step],[Value],[Action],[Word 1],[`1110 0110 0110 0110`],[Add in binary],[Word 2],[`1101 0101 0101 0101`],[Keep carry],[Raw sum],[`1 1011 1011 1011 1011`],[Carry = 1],[Wraparound],[`1011 1011 1011 1100`],[Add carry],[Checksum],[`0100 0100 0100 0011`],[Flip every bit])
#tip[Add all words, including the checksum, with wraparound carry. All ones means no error was detected. CRC uses XOR instead.]
#head(15)
#sub[† Identify the phases. Why does the curve fall twice?]
#block(width:100%,height:157pt,{
 let pts=(1,2,4,8,9,10,11,12,9,6,7,8,1,2)
 for y in (1,4,6,8,12){place(dx:7pt,dy:(124-y*8)*1pt,text(9pt,str(y)));place(line(start:(27pt,(130-y*8)*1pt),end:(485pt,(130-y*8)*1pt),stroke:.4pt+luma(185)))}
 place(text(10pt)[cwnd (MSS)]);place(dx:391pt,text(10pt)[Round →]);
 for (i,val) in pts.enumerate(){let x=(35+34*i)*1pt;let y=(130-8*val)*1pt;if i>0 {place(line(start:(x - 34pt,(130-8*pts.at(i - 1))*1pt),end:(x,y),stroke:1.8pt+blue))};place(dx:x - 2.5pt,dy:y - 2.5pt,circle(radius:2.5pt,fill:blue));place(dx:x - 4pt,dy:136pt,text(9pt,str(i+1)))}
})
#tip[Assume Reno with an initial threshold of 8 MSS. Point 9 enters fast recovery; point 10 follows the new ACK. The graph does not plot every ACK.]
#ans[Rounds 1–4 show exponential growth to 8 MSS. Growth then becomes linear. A third duplicate ACK at 12 MSS sets the threshold to 6 and temporarily raises cwnd to 9. A new ACK covering the gap brings it to 6. After round 12, a timeout at 8 resets cwnd to 1 and the threshold to 4.]
#sub[† In which round is segment 31 first sent?]
Assume a full window each round before the first loss. Rounds 1–5 send 1 + 2 + 4 + 8 + 9 = 24 segments. Round 6 adds 10. Since 24 < 31 ≤ 34, the answer is *round 6*.
#sub[† Calculate the timeout after one new RTT sample]
† Old EstimatedRTT = 100 ms, old DevRTT = 10 ms, SampleRTT = 140 ms. Use $alpha=1/8$ and $beta=1/4$:
$ E_"new" = (7 E_"old" + "SampleRTT")/8 = (700+140)/8 = 105 "ms" $
$ D_"new" = (3 D_"old" + abs("SampleRTT" - E_"new"))/4 $
$ = (30+abs(140-105))/4 = 16.25 "ms" $
$ "TimeoutInterval" = E_"new" + 4 D_"new" = 170 "ms" $
#tip[This example uses the new estimate (105 ms). If the question says to use the old estimate, DevRTT is 17.5 ms and the timeout is 175 ms.]
#sub[† How many more bytes may the sender transmit?]
RcvBuffer = 9000 B. LastByteRcvd = 8500, LastByteRead = 3000. cwnd = 4 MSS, MSS = 1000 B. LastByteSent = 12500, LastByteAcked = 10000.
$ "rwnd" = 9000 - (8500-3000) = 3500 "B" $
$ "room" = min(3500,4000) - (12500-10000) = 1000 "B" $
#head(16) #ansintro[Is the destination local?][A prefix /p fixes the first p bits of a 32-bit IPv4 address. Compare the prefixes using the local mask. For a remote destination, send the frame to the gateway.]
#tip[Given a host count, start at the top and pick the first block with enough usable addresses. Given a prefix, read its mask directly.]
#sub[IPv4 subnet lookup]
#tab((.8fr,1.7fr,.95fr,.95fr),[Prefix],[Subnet mask],[Total],[Usable],[/30],[255.255.255.252],[4],[2],[/29],[255.255.255.248],[8],[6],[/28],[255.255.255.240],[16],[14],[/27],[255.255.255.224],[32],[30],[/26],[255.255.255.192],[64],[62],[/25],[255.255.255.128],[128],[126],[/24],[255.255.255.0],[256],[254],[/23],[255.255.254.0],[512],[510],[/22],[255.255.252.0],[1024],[1022],[/21],[255.255.248.0],[2048],[2046],[/20],[255.255.240.0],[4096],[4094],[/19],[255.255.224.0],[8192],[8190],[/18],[255.255.192.0],[16384],[16382],[/17],[255.255.128.0],[32768],[32766],[/16],[255.255.0.0],[65536],[65534])
#sub[What if the prefix is not listed?]
Choose the smallest number of host bits h such that $2^h - 2 >= H$ for H usable addresses. Prefix = $32-h$. These examples use ordinary IPv4 subnets and /30 WAN links.
#sub[Network and broadcast]
The network address has all host bits zero. The broadcast address has all host bits one. Network = IP AND mask. The ordinary usable range runs from network + 1 to broadcast − 1.
#tip[In the first mask octet below 255, the block step is 256 minus that octet. Set later octets to zero for the network or 255 for the broadcast.]
#sub[FLSM vs VLSM]
FLSM uses one prefix length. Borrowing b bits creates $2^b$ subnets. VLSM uses different prefix lengths. Sort by descending requirements and allocate each block at an aligned boundary, including router links.
#head(17)
#tip[Trace a packet through the router: look up the output, cross the fabric, wait if necessary, then transmit.]
#sub[Forwarding vs routing]
*Forwarding* moves a packet from a router’s input to the appropriate output using a forwarding table. *Routing* determines the paths taken through the network.

The *data plane* works locally at each router. The *control plane* provides network-wide logic. Traditional routing distributes that work among routers. SDN can use a logically centralized controller.
#sub[Where is the packet waiting?]
#tab((1.2fr,2.7fr),[Location],[What happens?],[Input port],[Arrivals exceed the fabric’s transfer rate.],[Switching fabric],[Transfer via memory, bus or interconnection network.],[Output port],[Arrivals exceed the outgoing link rate.])
*Head-of-line blocking:* a packet at the front of an input queue can prevent a later packet from using an otherwise available output.
#tip[† The first packet needs busy output 1. The packet behind it cannot reach free output 2. This is head-of-line blocking.]
#sub[Scheduling: which packet goes next?]
#tab((1.15fr,2.8fr),[Policy],[Rule],[FCFS],[Serve packets in arrival order.],[Priority],[Serve the highest nonempty priority class.],[Round Robin],[Visit nonempty classes in turn.],[WFQ],[Share capacity by the weights of active classes.])
#tip[With WFQ, if all classes have packets waiting, class i gets $w_i/(sum_j w_j)$ of the link capacity.]
#warn[Buffer management decides which arrivals to keep; scheduling chooses what to send next. The slide’s buffer rule is RTT × C, divided by $sqrt(N)$ for N flows in the model.]
#sub[Longest prefix match]
Select the most specific matching prefix. A default route /0 matches every destination. Route aggregation requires a shared prefix and an aligned range, not just consecutive addresses.
#head(18)
#lesson("4a-22a","4.6   DHCP: configuring a new host",[*Dynamic Host Configuration Protocol* lets a host obtain an address when joining a network. The assignment is a lease.],[A host without an address starts by broadcasting. It can then choose an offer and wait for confirmation.],[*DORA † mnemonic.* Discover: client UDP 68 to server 67, initially 0.0.0.0 to 255.255.255.255. Offer: proposed address and lease. Request: client indicates its selection. ACK: server confirms configuration.

*More than an address.* The host can learn the subnet mask, first-hop router and DNS server. The mask tells it which destinations are local. The gateway carries traffic elsewhere. DNS resolves names.

*Allocation hierarchy.* An organization can obtain a prefix from its ISP and assign addresses within it. This differs from a laptop obtaining one lease.
#tip[Match replies to requests by transaction ID. A renewal does not always repeat all four steps or use broadcast.]], [DHCP supplies configuration. ARP resolves a local next-hop address.])
#sub[Network Address Translation]
NAT lets private endpoints share a public IPv4 address. The router records a binding and replaces the source IP and port on outbound traffic. Replies use that binding to restore the private destination. This saves addresses but introduces state and complicates end-to-end connectivity.
#tip[Private IPv4: 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16. Only 172.16 through 172.31 are private in the 172 block.]
#sub[IPv4 fragmentation]
When fragmentation is permitted, a router can split a datagram to fit the outgoing MTU. Each fragment has its own header and the same identification. Only the destination reassembles. Let H be the IP header length in bytes.
$ "Max non-final payload" = 8 floor(("MTU"-H)/8) $
$ "Offset" = ("Payload bytes before fragment")/8 $
#tip[MF is 1 if more fragments follow. For the last fragment, MF is 0 and the payload need not be a multiple of eight.]
#extra(17)
#head(19)
#sub[† A LAN needs 63 usable addresses. Does /26 suffice, or is /25 needed?]
A /26 has 64 addresses but only 62 usable host addresses. A /25 provides 126 usable addresses. Therefore the smallest suitable block is *a /25*.
#tip[Reserve the network and broadcast addresses. If the LAN has 62 computers and a separate gateway, count 63 usable addresses.]
#lesson("4b-17b","4.10   Subnet masks and binary AND",[*Network address = IP AND mask*. Set every host bit to zero for the network and to one for the directed broadcast.],[AND gives 1 only when both bits are 1. The mask keeps the network bits and clears the host bits.],[*Example.* 172.16.2.160/26. Mask = 255.255.255.192. The first three octets remain unchanged.
#tab((1.3fr,1fr,1fr),[Last octet],[Bits],[Decimal],[Address],[10100000],[160],[Mask],[11000000],[192],[AND],[10000000],[128],[Host bits all 1],[10111111],[191])
$ h = 32-26 = 6 quad "usable" = 2^6 - 2 = 62 $
#tip[Network 172.16.2.128. Hosts .129–.190. Broadcast .191. Count both ends: 190 − 129 + 1 = 62.]], [The given host IP is usually not the network address.])
#lesson("4b-22a","4.11   Block size: a faster calculation",[Find the first octet where the mask is not 255. The step is *256 minus that mask octet*. Round the address octet down to a multiple of the step. †],[Set every later octet to zero for the network address or 255 for the broadcast address.],[*† Example across an octet.* 172.16.37.211/20. There are four prefix bits in octet three. Its mask is 240. The step is 16.
$ "network octet" = floor(37/16) times 16 = 32 $
$ "last octet-three value" = 32+16-1 = 47 $
Network 172.16.32.0. Broadcast 172.16.47.255. Hosts 172.16.32.1 through 172.16.47.254. Capacity = 4094.
#tip[For 192.168.20.121/29 the step is 8. Since 120 ≤ 121 < 128, the network is .120, the broadcast is .127 and hosts are .121–.126.]], [248 is a mask octet, not a prefix length. Write /29 for 255.255.255.248.])

#extra(13)
#head(20)
#sub[† How many subnets are needed? Why is counting only the LANs wrong?]
#diagram(((39pt,26pt,"A"),(162pt,26pt,"R1"),(342pt,26pt,"R2"),(466pt,26pt,"C"),(39pt,113pt,"B"),(162pt,113pt,"R3"),(342pt,113pt,"R4"),(466pt,113pt,"D")),((0,1,"500"),(1,2,""),(2,3,"100"),(1,5,""),(2,6,""),(4,5,"200"),(5,6,""),(6,7,"50")),138pt)
#tip[A, B, C and D are LANs. The number on each branch is the host count. Each router-to-router edge is a separate WAN link.]
#ans[There are eight subnets: four LANs and four point-to-point links. Each router interface belongs to its attached network. Ignoring the square would leave the router links unnumbered.]
#lesson("4b-31b","4.16   Allocate four LANs and four WAN links",[Parent *172.16.0.0/12*. Count four LANs plus the four edges of the square. Use /30 for each point-to-point link in this exercise.],[500 hosts need 9 host bits: 256 − 2 falls short, but 512 − 2 gives 510. The first /23 spans 172.16.0.x and 172.16.1.x.],[*† One solution. Prefix 172.16 is omitted below.*
#tab((.7fr,1fr,1.1fr,1.6fr,1fr),[LAN],[Need],[Network],[Hosts],[Bcast],[A],[500],[0.0/23],[0.1–1.254],[1.255],[B],[200],[2.0/24],[2.1–2.254],[2.255],[C],[100],[3.0/25],[3.1–3.126],[3.127],[D],[50],[3.128/26],[3.129–3.190],[3.191])
*WANs in 172.16.3.* R1–R2 .192/30, R2–R4 .196/30, R4–R3 .200/30, R3–R1 .204/30. Assign the two middle addresses to the router interfaces.
#tip[For R3–R1: network .204, router interfaces .205 and .206, broadcast .207.]], [Starting LAN B at 172.16.1.0 would overlap LAN A.])

#extra(15)
#sub[† Check another plan: 192.168.10.0/24]
For LANs of 60, 28, 12 and 12 hosts, allocate .0/26, .64/27, .96/28 and .112/28. Three WAN links then start at .128/30, .132/30 and .136/30.
#tip[A 12-host LAN needs a 16-address block. After .112–.127, the first WAN uses .129 and .130 for its interfaces.]
#head(21)
#sub[† Can a /24 provide 20 equal subnets of ten usable hosts each?]
#lesson("4b-26b","4.12   Count subnets and borrow bits",[A subnet contains interfaces that can reach one another without passing through an intervening router.],[Remove each router from the drawing but keep the link ends. Each connected group, including a router-to-router link, is a subnet.],[*Fixed-length subnetting [4b-11–14, 23, 26–27].* Borrow b host bits from a parent /p. Each child has the same prefix p + b.
$ "† need 20 subnets:" quad 2^4 < 20 <= 2^5 $
$ "/24 parent" quad 24+5 = 29 quad 2^3-2 = 6 "hosts each" $
*Check both constraints.* If each subnet also needs ten usable addresses, /29 is too small. Twenty /28 blocks require 320 addresses. A /24 has only 256.
#tip[Count the router interface if the host requirement does not already include the gateway.]], [Borrowed bits count subnets. Remaining host bits determine hosts per subnet.])
#sub[† Which interface receives traffic for 128.143.137.0?]
#tab((2fr,1fr,1.8fr),[Prefix],[Interface],[Does it match?],[128.0.0.0/4],[5],[Yes],[128.128.0.0/9],[2],[Yes],[128.143.128.0/17],[1],[Yes])
#lesson("4b-30a","4.14   Longest prefix and aggregation",[*Longest prefix match*: among matching entries choose the one with the most matching prefix bits. Aggregation combines aligned ranges with a shared prefix.],[Read the destination and cross out entries that do not match. Compare lengths only among the remaining prefixes. /0 matches every address but is the least specific.],[*Destination 128.143.137.0.* The first four bits match 128.0.0.0/4. The second octet 143 starts with 1, matching 128.128.0.0/9. Octet three, 137, also starts with 1, matching 128.143.128.0/17. Select *interface 1*.

*† Correction for slide 4b-30.* A /15 advances by two in octet two. 128.142.0.0/15 spans 128.142.0.0 through 128.143.255.255. It does not include 128.144.0.0.
#tip[Two consecutive /16 networks form a /15 only if the first network’s second octet is even.]], [128.142.0.0/15 cannot include both 128.143.0.0/16 and 128.144.0.0/16. This is separate from the longest-match example.])

#extra(14)
#sub[† A router has three backlogged queues with weights 1, 2, 3.]
On a 12 Mb/s link, the second class receives 2/6 of the capacity, or *4 Mb/s*. Equal turns with equal-sized packets would instead give all three classes the same share.
#head(22)
#sub[† Datagram 4000 B, MTU 1500 B. Why does offset start at zero?]
The offset counts original payload bytes before this fragment in units of eight. The first fragment starts at byte zero. Total length includes the 20-byte IP header. It does not contribute to offset.
#lesson("4a-20a","4.5   Fragmentation and reassembly",[Every fragment has its own IP header. Offsets count *eight-byte units* from the start of the original payload. Reassembly occurs at the destination.],[The 4,000 B include the original header. Subtract it once, split the payload, then add a header to each piece.],[Assume fragmentation allowed, header H = 20 B, MTU = 1,500 B. All non-final payloads must be multiples of eight.
$ P = 4000 - 20 = 3980 quad M = 8 floor((1500-20)/8) = 1480 $
#tab((1fr,1fr,1fr,1fr,.6fr),[Data bytes],[Payload],[Length],[Offset],[MF],[0–1479],[1480],[1500],[0],[1],[1480–2959],[1480],[1500],[185],[1],[2960–3979],[1020],[1040],[370],[0])
#tip[2,960 ÷ 8 = 370. All fragments keep the same ID. Payloads total 3,980 B; lengths total 4,040 B because two headers were added.]], [MF = 0 marks the last fragment. Use payload bytes only to compute the offset.])

#extra(16)
#sub[† What does the external server see? Explain both directions.]
#path([10.0.0.1:3345],[NAT],[138.76.29.7:5001],[Server])
#ans[The server sees source 138.76.29.7:5001. Its reply targets this public binding. NAT looks it up and rewrites the destination to 10.0.0.1:3345. A second private host can use the same private port because its translated binding is distinct.]
#head(23) #ansintro[How does a router learn where to send a packet?][Routing computes paths. A router stores the next hop for each destination, not the entire journey in each packet. Within a network, cost matters; between networks, policy can override cost.]
#sub[Link state vs distance vector]
#tab((1fr,1.5fr,1.5fr),[Feature],[Link state],[Distance vector],[Knowledge],[Complete topology],[Neighbors’ estimates],[Updates],[Flood link costs],[Exchange vectors locally],[Algorithm],[Dijkstra],[Bellman–Ford],[Risk],[Oscillation],[Loops, count-to-infinity])
*Dijkstra.* Initialize distances from the source. Repeatedly finalize the smallest tentative distance, then update unfinalized neighbors. Whenever a cost improves, record the predecessor.
$ D(b) <- min(D(b),D(a)+c(a,b)) $
*Bellman–Ford.* For each possible next hop v, add the cost to reach it and its advertised distance to y.
$ D_x(y) = min_(v in N(x)) {c(x,v)+D_v(y)} $
#tip[Dijkstra finalizes nodes using a network map. Distance vector compares the routes advertised by neighbors.]
#sub[Inside and between autonomous systems]
*OSPF* is a link-state protocol within an AS. It runs directly over IP. Area border routers connect areas to the backbone. *eBGP* learns routes from neighboring ASes; *iBGP* distributes these routes internally. BGP uses TCP and advertises prefixes with attributes such as AS-PATH and NEXT-HOP.
#tip[In the slide model, prefer higher local preference, then shorter AS-PATH, then lower internal cost to NEXT-HOP. Move to the next rule only on a tie.]
#sub[ICMP and traceroute]
Ping uses echo request (8) and reply (0). UDP traceroute increases TTL. Routers return time exceeded (11/0); a closed destination port produces port unreachable (3/3).
#warn[AS-PATH lists autonomous systems, not every internal router. The closest exit is not necessarily the shortest end-to-end path.]
#head(24)
#sub[† Find the shortest path from u to z. Which neighbor receives the packet?]
#diagram(((37pt,85pt,"u"),(154pt,21pt,"v"),(154pt,149pt,"x"),(345pt,21pt,"w"),(345pt,149pt,"y"),(466pt,85pt,"z")),((0,1,"2"),(0,2,"1"),(1,2,"2"),(1,3,"3"),(2,3,"3"),(2,4,"1"),(3,4,"1"),(3,5,"5"),(4,5,"2")),177pt)
#tip[There is no direct u–w link. Start w at infinity. After finalizing x, the first route to w costs 4.]
#tab((1.15fr,1fr,1fr,1fr,1fr,1fr),[N′],[v],[w],[x],[y],[z],[u],[2,u],[∞],[1,u],[∞],[∞],[ux],[2,u],[4,x],[—],[2,x],[∞],[uxy],[2,u],[3,y],[—],[—],[4,y],[uxyv],[—],[3,y],[—],[—],[4,y],[uxyvw],[—],[—],[—],[—],[4,y],[uxyvwz],[—],[—],[—],[—],[—])
#sub[Why does w change twice?]
Via x, the cost becomes 1 + 3 = 4. Nodes y and v then tie at 2. Choose y first. Via y, w improves to 2 + 1 = 3. The cost of z becomes 2 + 2 = 4.
#ans[The shortest route is u → x → y → z with cost 4. Node y is the predecessor of z, but the first hop from u is x. The forwarding entry at u must therefore point toward x.]
#warn[Read 3,y as total cost 3 via predecessor y. Compare total paths, not individual links. Break ties consistently.]
#head(25)
#sub[† Which neighbor should u use to reach z?]
Add the local link cost to each neighbor’s advertised distance. Do not select on advertised cost alone.
#tab((1fr,1fr,1fr,1fr),[Via],[Local],[Advertised],[Total],[v],[2],[5],[7],[x],[1],[3],[*4*],[w],[5],[3],[8])
*Answer.* Choose x. The next hop is the neighbor attaining the minimum. When an estimate changes, notify neighbors.
#tip[x and w both advertise 3, but u’s link to x costs less.]
#sub[† How do you fill a synchronous update table?]
Start with 0 to self, direct costs to neighbors and infinity elsewhere. Read the previous round only. With A–B = 2, B–C = 3 and A–C = 8, A’s cost to C is 8 → 5 via B → 5. Stop at round 2: no vector changes.
#sub[† Explain the loop after the x–y cost rises from 4 to 60]
#path([x],[60],[y],[1],[z])
There is also a direct x–z link of cost 50. Before the change, z reached x via y for 5. Why does y now announce 6?
#ans[y still hears z’s old estimate of 5 and adds 1. It does not know that z’s path used y. Then z adopts 7 via y, y adopts 8 via z, and so on. This is count-to-infinity. Eventually z prefers the direct link of cost 50.]
#lesson("5-37b","5.8   BGP policy and hot potato",[Prefer higher *local preference*, then shorter *AS-PATH*, then lower cost to *NEXT-HOP* in the slide model.],[Keep the best routes under each rule and continue only if they tie.],[*† Three possible exits for the same prefix.*
#tab((1fr,1fr,1fr,1fr),[Exit],[Preference],[AS count],[IGP cost],[A],[90],[1],[2],[B],[120],[3],[8],[C],[120],[3],[4])
Eliminate A despite its short path. B and C tie on preference and AS count. Choose C: lower internal cost. This is *hot potato routing*.

*Policy.* An AS may decline to advertise a route to avoid carrying transit traffic. Intra-AS routing emphasizes performance; inter-AS routing must account for policy and scale.
#tip[If B had only two ASes in its path, it would win before internal cost mattered.]], [Hot potato minimizes the internal cost to an eligible exit, not end-to-end delay.])
*† Traceroute across three routers.* TTLs 1–3 expire at those routers. TTL 4 reaches the destination, which reports port unreachable if the UDP port is closed.
#head(26) #ansintro[What crosses a single link?][A network adapter wraps a datagram in a frame for the next neighbor. Each router removes that frame and builds a new one for the outgoing link. Error checks apply to each frame.]
#lesson("6-7a","6.1   Frames, NICs and parity",[The link layer transfers a datagram between *physically adjacent nodes*. A network interface card implements framing and much of link access and error detection.],[A datagram can cross different link types. On each hop, the next node checks and removes the new frame.],[*Services.* Framing, medium access, error detection and sometimes local reliable delivery or flow control. Half duplex permits both directions at different times; full duplex permits simultaneous exchange.

*† Even parity.* Data 1011 has three ones. Append 1 to make four. A single flipped bit changes parity. Two flips can preserve parity.

*Two dimensions.* Compute parity for every row and column. If row 2 and column 3 alone fail under a single-bit-error assumption, flip their intersection. This locates the error, unlike a single parity bit.
#tip[Count the ones, not the decimal value of the word. Check whether the question asks for even or odd parity.]], [Detecting an error does not mean you can locate or correct it.])
#extra(28)
#sub[CRC: detecting corruption]
A generator G with $r+1$ bits defines an r-bit remainder. The sender appends r zeros, divides by G using XOR, then replaces the zeros with the remainder. The receiver divides the complete received bit string without appending zeros.
#tip[XOR gives 0 for equal bits and 1 for different bits. There is no borrow or carry. Keep all r bits, including leading zeros.]
#sub[Ethernet service]
Ethernet is *connectionless* and *unreliable*. A receiver may discard a corrupted frame without sending a link-layer acknowledgement. Reliable TCP service is a separate end-to-end mechanism.
#warn[A zero CRC remainder means no error was detected. A single parity bit cannot locate a bad bit.]
#head(27)
#sub[How can several nodes share one channel?]
#tab((1.25fr,1.25fr,1.7fr),[Family],[Examples],[Trade-off],[Partitioning],[TDMA, FDMA],[Reserved slots or bands may be idle.],[Random access],[ALOHA, CSMA],[Efficient at low load, collisions possible.],[Taking turns],[Polling, token],[Coordination costs time.])
#sub[Slotted ALOHA]
A successful slot contains exactly one transmission. Each of N independent nodes attempts transmission with probability p. A named station must transmit while every other station stays silent.
$ P_"one named node" = p (1-p)^(N-1) $
$ P_"success" = N p (1-p)^(N-1) $
#tip[Multiply by N for any one node, not for a named node. A slot with transmissions may still be a collision.]
The optimum occurs at p = 1/N. For large N, maximum efficiency approaches 1/e ≈ 0.37. Pure ALOHA allows a start at any time, doubling the vulnerable interval; its maximum approaches 0.18.
#sub[CSMA/CD]
*Carrier sense* means listening before transmitting. Propagation delay allows two distant stations to hear silence before either signal reaches the other. *Collision detection* lets a station abort, send a jam signal and enter binary exponential backoff.
$ K in {0,1,...,2^m - 1} quad T_"wait" = (K times 512)/R $
#tip[m is the collision count in the slide model. Pick K at random. The slot is 512 bit times, not 512 bytes.]
#warn[Collision detection applies to shared half-duplex Ethernet. Modern switched full-duplex links do not require it. †]
#head(28)
#lesson("6-22a","6.7   MAC addresses and ARP",[*ARP* maps an IPv4 address to a link-layer address on the local LAN. An ARP entry includes an IP address, MAC address and lifetime.],[IP uses network prefixes. Ethernet MAC addresses are usually 48 bits, written as six hex pairs, and deliver frames on the current link.],[*Same subnet.* A compares prefixes and determines that B is local. If its ARP cache lacks B’s address, A broadcasts a query to FF:FF:FF:FF:FF:FF. The query names B’s IP. B replies directly to A with its MAC. A caches the mapping.

*† Next packet.* If the entry remains valid, A builds the frame without another broadcast. When the mapping expires it may need to ask again.
#tip[A host’s ARP cache maps IP to MAC. A switch learns MAC addresses, not IP addresses.]], [ARP resolves the chosen local next hop. DNS resolves hostnames.])
#sub[Switch self-learning]
A layer-2 switch learns the *source MAC* and incoming port. It looks up the destination MAC to decide whether to forward, filter or flood. Old entries expire.
#tab((1.5fr,2.2fr),[Destination],[Action],[Unknown],[Flood eligible ports except ingress.],[Known on another port],[Send only to that port.],[Known on ingress],[Filter; do not send back.])
#tip[An ARP cache maps IP to MAC; a switch table maps MAC to port; a forwarding table maps prefix to next hop or interface.]
#sub[VLAN and trunk]
A VLAN is a separate broadcast domain. Access ports connect end hosts to the chosen VLAN. A trunk carries multiple VLANs using 802.1Q tags. Routing is required between VLANs.
#tip[Hosts can share a VLAN across switches. Hosts on one switch can still belong to separate broadcast domains.]
#warn[ARP resolves the next hop on the local network. For a remote destination, the IP destination stays remote while the first frame goes to the gateway.]
#head(29)
#sub[† A sends an IP datagram to B. Which fields change at router R?]
#path([A · MAC A],[R input · L],[R output · R′],[B · MAC B])
#lesson("6-25a","6.8   Remote subnet: IP stays, MAC changes",[When the destination is remote, send the first frame to the *default gateway*. The ultimate IP destination remains the remote host in ordinary routing.],[A knows B’s IP is on another network. It asks for the MAC of the router interface on A’s LAN, not B’s MAC.],[*† A → R → B, no NAT.* R has two interfaces: L facing A and R′ facing B. Each has its own MAC.
#tab((1fr,1fr,1fr,1fr,1fr),[Link],[Src IP],[Dst IP],[Src MAC],[Dst MAC],[A → R],[A],[B],[A],[L],[R → B],[A],[B],[R′],[B])
The router removes the input frame, processes the datagram, decreases TTL, performs lookup and constructs a new frame. It can use ARP on its outgoing LAN if necessary.
#tip[If the problem includes NAT, also check which IP address and port are rewritten.]], [The first frame goes to the gateway’s MAC, but the IP destination is the remote host.])

#ans[The outgoing frame needs addresses meaningful on the second LAN. R removes the first frame and builds another one. Without NAT the IP endpoints stay the same, but TTL decreases and the IPv4 header checksum changes.]
#tip[† Assume a laptop with no cached settings has just joined a LAN. Both servers are remote, and HTTP uses TCP.]
#sub[† Cold start: what does each exchange supply?]
#tab((1.15fr,1.6fr,2fr),[Protocol],[Question],[Result],[DHCP],[My settings?],[IP, mask, gateway, DNS.],[ARP],[First frame to?],[Gateway MAC on this LAN.],[DNS],[Site address?],[Web server IP.],[TCP],[Ready to send?],[SYN → SYN-ACK → ACK.],[HTTP],[Which resource?],[GET → HTML response.])
#sub[Why might ARP precede DNS?]
The DNS server is outside the local subnet. Before sending the DNS query, the host needs the gateway’s MAC address to deliver the first frame. ARP resolves that local address, not the web server’s IP.
#tip[If the DNS server is local, resolve its MAC instead. A valid ARP cache entry can avoid a new broadcast.]
#warn[Check the lease, caches, open connections and protocol assumptions before counting all five exchanges.]
#head(30)
#sub[† All ports initially belong to VLAN 10. The switch table is empty.]
#diagram(((42pt,65pt,"A"),(245pt,65pt,"S1"),(245pt,15pt,"B"),(245pt,118pt,"C"),(459pt,65pt,"S2")),((0,1,"1"),(1,2,"2"),(1,3,"3"),(1,4,"4")),135pt)
*Question.* Trace A → B, B → A and C → B at S1. Why does S2 see only the first of these frames?
#tab((1fr,1fr,1fr,1.5fr),[Frame],[Learn],[Output],[Reason],[A → B],[A:1],[2, 3, 4],[B unknown],[B → A],[B:2],[1],[A on 1],[C → B],[C:3],[2],[B on 2])
#ans[S1 learns A from the source field of the first frame. B is still unknown, so S1 floods the frame, including port 4. The next two destinations are known locally, so those frames never cross the uplink.]
#sub[† Change the drawing: B moves into VLAN 20]
A and C stay in VLAN 10. Port 4 is a trunk carrying VLANs 10 and 20. Does an ARP broadcast from A reach B? Can it reach a VLAN 10 host behind S2?
#ans[The broadcast reaches C and may cross the trunk in VLAN 10. It cannot reach B because B is in a different broadcast domain. Communication between their IP subnets needs routing.]
#tip[After a VLAN change, check the new forwarding domain. Learn the source, look up the destination and flood only within the frame’s VLAN.]
#warn[Trunk carries VLANs. It does not route between them.]
#head(31)
#sub[† D = 101110, G = 1001. Why must R have three bits?]
G has four bits, so its degree is three. Append three zeros and XOR at the leading 1 until the remaining value has fewer than four significant bits.
#align(center)[`101110000 → 001010000 → 000011000`\ `000011000 → 000001010 → 000000011`]
The remainder is *011*. Send *101110011*. The receiver divides this complete string by 1001, without adding more zeros.
#tip[Write 011, including the leading zero. The receiver divides the complete codeword by G.]
#sub[CRC · a generator of r + 1 bits requires an r-bit remainder]
Append r zeros to D. Align the leading 1 of G with the leading 1 of the current dividend. XOR, then repeat until fewer than r + 1 significant bits remain.

*D = 1010101, G = 10111.* r = 4. Each row shows one XOR operation.
#tb((1fr,1fr,1fr),[*Before*],[*Shifted G*],[*After*],[`10101010000`],[`10111000000`],[`00010010000`],[`00010010000`],[`00010111000`],[`00000101000`],[`00000101000`],[`00000101110`],[`00000000110`])
#tip[Send 10101010110 for remainder 0110. Divide it as received; remainder zero means no error was detected. Row and column parity can locate one flipped bit.]
#sub[† Four ALOHA stations, each transmitting with probability 1/4]
$ P_"success" = 4 times 1/4 times (3/4)^3 = 0.421875 $
$ P_"idle" = (3/4)^4 = 0.31640625 $
$ P_"collision" = 1 - P_"success" - P_"idle" = 0.26171875 $
#ans[The probability exceeds 0.37 because 0.37 is the large-N limit, not an upper bound for every finite N.]
#sub[† Third Ethernet collision, K = 4, R = 100 Mb/s]
$ "† m = 3:" quad K in {0,1,2,3,4,5,6,7} $
$ T_"wait" = (K times 512)/R = (4 times 512)/10^8 "s" = 20.48 "µs" $
$ "efficiency" approx 1/(1+5 t_"prop"/t_"trans") $
#tip[Two stations may hear silence before either signal reaches the other. If collision is detected during transmission, abort instead of finishing the frame.]
#head(32)
#tip[Use the bold terms as slide keywords. The first column tells you when each phrase fits.]
#tab((1.25fr,2.45fr,.6fr),[*Prompt*],[*Key phrase*],[*Slide*],[Internet],[*network of networks*],[1-5],[Protocols define…],[*format, order* of messages … *actions taken*],[1-6],[Transport layer],[*process-process data transfer*],[1-37],[Physical layer],[*bits “on the wire”*],[1-37],[Process],[*program running within a host*],[2-4],[Process sends/receives…],[*socket*],[2-5],[HTTP is…],[*stateless*],[2-10],[Transport services],[provide *logical communication*],[3-2],[UDP],[*“no frills,” “bare bones”*],[3-13],[Sender utilization],[fraction of time sender *busy sending*],[3-32],[Sequence numbers],[*first byte* in segment’s data],[3-41],[Acknowledgements],[*next byte expected* from other side],[3-41],[Control plane],[*network-wide logic*],[4a-3],[Forwarding table lookup],[matches the *longest prefix*],[4b-30],[Distance vector],[*bad news travels slow* · *count-to-infinity*],[5-25],[Ethernet],[*unreliable, connectionless*],[6-29],[Switch],[*plug-and-play, self-learning*],[6-31])
#sub[† Ports and units]
HTTP 80 · HTTPS 443 · SMTP server 25 · IMAP 143 · DNS UDP/TCP 53 · DHCP server 67, client 68 · BGP TCP 179. OSPF and ICMP run directly over IP without transport ports.

Application *message* → Transport *segment* → Network *datagram* → Link *frame* → Physical *bits*. Routers inspect IP; layer 2 switches inspect MAC.
#sub[† Byte conversions · table on p. 2 · worked example on p. 3]
*Decimal*  1 kB = 10³ B · 1 MB = 10⁶ B · 1 GB = 10⁹ B. 1 GB = 1,000 MB. \
*Binary*  1 KiB = 1,024 B · 1 MiB = 2²⁰ B · 1 GiB = 2³⁰ B. 1 GiB = 1,024 MiB.
#tip[1 B = 8 b · 1 MB = 8 Mb · 1 Mbps = 1 Mb/s · 1 MB/s = 8 Mbps · 1 s = 10³ ms = 10⁶ µs.]
#sub[† Short answers: contrast the two terms]
*Flow vs congestion.* Flow control protects one receiver’s buffer. Congestion control limits the load offered to the network by senders.

*Reliability vs timing.* Reliable in-order delivery does not imply a deadline. Recovering a lost segment can delay delivery to the application.

*Forwarding vs routing.* Forwarding applies an existing table at a router. Routing determines paths across the network.
#tip[Before submitting, check both Seq/ACK directions, convert bytes when rates use bit/s, check subnet overlap and label every result with a unit.]
