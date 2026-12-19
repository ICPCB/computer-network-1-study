#import "exam.typ": *
#set document(title: "Computer Network 1: Quick Reference")
#set text(font: "Arial", size: 9.5pt, fill: ink, lang: "en")
#set par(leading: .48em, spacing: 3pt)
#show math.equation: set text(font: "New Computer Modern Math", size: 10.6pt)
#let draft = "draft" in sys.inputs
#let quick-continuations = (1, 3, 6)
#let quick-page(n, continued: false) = n + quick-continuations.filter(k => k < n).len() + if continued { 1 } else { 0 }

// page title, clue words
#let tabs = (
  ("Delay, HTTP", "bytes, RTT, DNS, cache"),
  ("TCP numbers", "Seq, ACK, lost, SYN"),
  ("TCP windows", "GBN, SR, Reno, RTT"),
  ("IP addresses", "subnet, MTU, NAT"),
  ("Routing", "Dijkstra, DV, BGP"),
  ("Link layer", "CRC, ARP, switch"),
)
#set page(width: 595.28pt, height: if draft { 1600pt } else { 841.89pt }, margin: (x: 30pt, top: 19pt, bottom: 26pt),
  footer: context { set text(8.4pt, fill: grey); grid(columns: (1fr, auto), [“Ex 3.1, p. #exercise-page("3.1")” = exercise 3.1 in the Exam Guide. “p. #guide-page(4)” = theory.], [Quick Reference · #here().page() / #quick-page(6, continued: true)]) })

#let guide(n, t) = link("CN1_ExamGuide.pdf#page=" + str(n), t)
// where: exercise number ("3.1") or theory page (4)
#let r(where, q, do, eg, continued: false) = (strong(q), do, eg, if type(where) == str { guide(exercise-page(where))[#text(8.6pt)[Ex #where]\ #text(fill: blue, weight: "bold")[p. #exercise-page(where)]] } else {
  assert.eq(plan.find(x => x.at(0) == where).at(2), "T", message: "not a theory page")
  let page = guide-page(where, continued: continued)
  guide(page, text(fill: blue, weight: "bold")[p. #page])
})
#let w(x) = text(fill: white, weight: "bold", x)
#let rows(title, pad: 3.1pt, cols: (1.2fr, 1.85fr, 1.7fr, 43pt), ..rs) = {
  block(above: 5pt, below: 0pt, breakable: false, table(columns: cols, align: left + horizon, inset: (x: 5pt, y: pad),
    stroke: (x, y) => (bottom: .4pt + luma(170), left: if x > 0 and y > 0 { .4pt + luma(215) }),
    fill: (x, y) => if y == 0 { blue } else if x == 3 { pale },
    w(text(10.2pt, title)), w[Do this], w[Example], w[Guide], ..rs.pos().flatten()))
}
#let trap(x) = block(width: 100%, above: 5pt, below: 0pt, inset: (x: 7pt, y: 3.5pt), stroke: (left: 2.6pt + amber), [#text(8.4pt, weight: "bold", fill: amber)[WATCH OUT] #h(3pt) #x])
#let pg(n, continued: false, body) = {
  let page = quick-page(n, continued: continued)
  if page > 1 { pagebreak() }
  context assert.eq(here().page(), page, message: "quick page " + str(page) + " moved")
  [#block(width: 100%, below: 6pt, grid(columns: (1fr,) * 6, column-gutter: 3pt, ..tabs.enumerate(start: 1).map(((i, t)) => link(label("q" + str(i)), block(width: 100%, height: 25pt, inset: (x: 4pt, y: 4pt), fill: if i == n { blue } else { pale }, {
    set text(fill: if i == n { white } else { ink })
    text(9pt, weight: "bold")[#i #h(1pt) #t.at(0)]
    linebreak()
    text(7.2pt, t.at(1))
  }))))) #label("q" + str(n) + if continued { "-continued" } else { "" })]
  if page == 1 { block(below: 4pt)[*Computer Network 1 · Quick Reference.* Find the words of the question on the left. Read the row from left to right. For all steps, open the Exam Guide at the page on the right.] }
  body
  context assert.eq(here().page(), page, message: "quick page " + str(page) + " is too long")
}

#pg(1)[
#tab((1fr, 1.35fr, 1fr, 1.5fr, 1.75fr), size: 1em, pad: 2.7pt, [*Decimal*], [*Bits*], [*Binary*], [*Bytes*], [*Rate and time*],
[#work($1 thin "kB" &= 10^3 thin "B"$)], [#work($8 times 10^3 thin "b" &= "8,000" thin "b"$)], [#work($1 thin "KiB" &= 2^10 thin "B"$)], [1,024 B], [#work($1 thin "Mb/s" &= 10^6 thin "b/s"$)],
[#work($1 thin "MB" &= 10^6 thin "B"$)], [#work($8 times 10^6 thin "b" &= 8 thin "Mb"$)], [#work($1 thin "MiB" &= 2^20 thin "B"$)], [1,048,576 B], [#work($1 thin "MB/s" &= 8 thin "Mb/s"$)],
[#work($1 thin "GB" &= 10^9 thin "B"$)], [#work($8 times 10^9 thin "b" &= 8 thin "Gb"$)], [#work($1 thin "GiB" &= 2^30 thin "B"$)], [1,073,741,824 B], [#work($1 thin "s" &= 10^3 thin "ms" \ &= 10^6 thin "µs"$)])
#rows("Delay and throughput", pad: 3pt,
r("1.2")[packet size, link rate][#work($d_"trans" &= L/R$) First multiply bytes by 8.][1,500 B at 10 Mb/s: #work($d_"trans" &= 12000/10^7 \ &= 1.2 thin "ms"$)],
r("1.2")[cable length, total delay][#work($d_"prop" &= d/s$) Total = processing + queueing + transmission + propagation.][200 km; speed #work($2 times 10^8 thin "m/s"$) Propagation: 1 ms. #work($0.1 + 2 + 1.2 + 1 &= 4.3 thin "ms"$)],
r("1.1")[P packets over K links, store-and-forward][Same rate: #work($frac((K + P - 1) L, R) + "propagation"$) Different rates: draw a time table.][3 packets, 2 links, #work($L/R &= 4 thin "ms"$): #work($4 times 4 &= 16 thin "ms"$)],
r("1.3")[n connections share a link; bottleneck][Throughput: #work($min(R_s, R_c, R/n)$) Time: #work($frac("file bits", "throughput")$)][#work($min(20, 12, 60/10) &= 6 thin "Mb/s"$) 15 MB: #work($120/6 &= 20 thin "s"$)],
r("1.4")[how many users?][Circuit switching: #work($frac("link rate", "rate of one user")$) Packet switching supports more.][1 Gb/s, 100 Mb/s each: *10 users*])
#rows("HTTP: HTML + n files", pad: 3pt,
r("2.1")[non-persistent, one by one][#work($1 + n$) connections, #work($2(1 + n) thin "RTTs"$)][n = 5: 6 connections, *12 RTTs*],
r("2.1")[non-persistent, k parallel][#work($1 + n$) connections, #work($2 + 2 ceil(n/k) thin "RTTs"$)][n = 5, k = 3: #work($2 + 2 times 2 &= 6 thin "RTTs"$)],
r("2.1")[persistent (HTTP/1.1)][1 connection, #work($2 + n thin "RTTs"$) With pipelining: 3 RTTs.][n = 5: *7 RTTs*; pipelining *3 RTTs*],
r("2.2")[DNS lookup, then HTTP][Add DNS RTTs once + HTTP RTTs. Add #work($L/R$) if the size is given.][#work($10 + 20 + 30 + 2 times 40 &= 140 thin "ms"$) for the HTML file],
r(4)[which status code?][200 OK, 301 moved, 304 not modified, 400 bad request, 404 not found][The cached copy is still good: *304*],
r(4)[remember a user; stateless][Cookie: Set-cookie in the response, cookie in later requests, database at the site.][Shopping cart: the ID is in the cookie, the cart is in the database.])
]

#pg(1, continued: true)[
#rows("Caching", pad: 3pt,
r("2.4")[why / where / how, two protocols][*HTTP:* proxy or browser; Conditional GET. *DNS:* local DNS server; delete after TTL.][Why: less delay, less traffic, less load on servers.],
r("2.5")[hit rate h, access link][Utilization: #work($frac((1 - h) a L, R)$) Average delay: #work($h T_"hit" + (1 - h) T_"miss"$)][h = 0.4: #work($0.6 times 1.5/1.54 &= 0.58$); #work($0.004 + 1.206 &= 1.21 thin "s"$)])
#rows("DNS, P2P, ports", pad: 3pt,
r("2.3")[iterated query: messages, time][Host asks local DNS. Local asks root, TLD, authoritative. Count query + reply. Add all RTTs.][#work($4 thin "pairs" &= 8 thin "messages"$) #work($2 + 30 + 20 + 15 &= 67 thin "ms"$)],
r(5)[which record type?][A: name → IP. NS: domain → name server. CNAME: alias → real name. MX: mail server.][“Which server gets the mail?” *MX*],
r("2.6")[time for N peers][Client-server: #work($max(N F/u_s, F/d_"min")$) P2P: #work($max(F/u_s, F/d_"min", N F/(u_s + sum u_i))$)][$F$ = 1 Gb, N = 10: #work($max(500, 200) &= 500 thin "s"$); #work($max(50, 200, 333.3) &= 333.3 thin "s"$)],
r(5)[which port?][HTTP 80, HTTPS 443, SMTP 25, DNS 53, DHCP 67 and 68, BGP 179][DNS and DHCP use *UDP*. The others use TCP.])
#trap[“5 images” means n = 5. “6 objects *including* the HTML file” also means n = 5.]
]

#pg(2)[
#tab((1fr, 1fr, 1fr, 1fr), size: 1em, pad: 3.4pt, [*Seq*], [*Next Seq*], [*ACK*], [*Ports*],
[number of the *first* data byte in this segment], [Seq + data length.\ SYN or FIN: +1.\ ACK without data: + 0.], [number of the *next byte expected* = first missing byte], [same direction: same ports. Reply: *swap* source and destination.])
#rows("Two segments",
r("3.1")[back to back: Seq of the second segment][#work($"Seq"_2 &= "Seq"_1 + "data"_1$)][Seq 127, 80 B: #work($127 + 80 &= 207$)],
r("3.2")[find the data size][#work($"Data"_1 &= "Seq"_2 - "Seq"_1$)][Seq 90, then Seq 110: *20 B*],
r("3.1")[both arrive in order][After each segment: #work($"ACK" &= "last byte" + 1$)][80 B and 40 B: *ACK 207*, then *ACK 247*],
r("3.1")[second segment arrives first; or the first is lost][There is a gap. #work($"ACK" &= "first missing byte" \ &= "Seq"_1$) Buffer the second segment.][Seq 207 arrives first: *ACK 127*],
r(10)[first ACK is lost, second ACK comes before the timeout][ACKs are cumulative. Resend nothing.][ACK 247 also covers bytes 127–206.],
r("3.1")[first ACK is lost, second ACK comes after the timeout][Resend only the *oldest* unACKed segment, with the old Seq.][Resend *Seq 127, 80 B*. Do not resend Seq 207. B sends ACK 247 again.])
#rows("Two-way exchange",
r("3.3")[A and B both send data][One row for each segment. For each host keep *next Seq* and *next byte expected*.][A: Seq 500, 100 B. B answers Seq 1200, *ACK 600*.],
r("3.3")[A3 arrives before A2][B repeats the ACK of the gap. When A2 fills the gap, the ACK jumps over A3.][*ACK 600*, then *ACK 740*],
r("3.3")[B discards out-of-order data][The ACK does not jump. The sender must send A3 again.][After A2 (600–659): *ACK 660*],
r("3.4")[one ACK for several segments][#work($"ACK" &= "last in-order byte" + 1$)][A2, A3, A4 carry 140–339: *ACK 340*],
r("3.4")[a lost segment is sent again][Same old Seq and same data. Use the newest ACK number.][A5 again: *Seq 340*. B had A6, so *ACK 500*.],
r("3.5")[three duplicate ACKs; “immediately sends”][1 original + 3 equal ACKs → fast retransmit: send the unACKed segment with the smallest Seq.][ACK 30 four times: *Seq 30, ACK 180, 20 B*])
#rows("Connection and theory",
r("3.6")[SYN, initial sequence number][SYN uses 1 number. SYNACK: #work($"ACK" &= "client Seq" + 1$) First data byte: #work($"initial Seq" + 1$)][500 and 1200: SYNACK *Seq 1200, ACK 501*; data starts at *501*],
r("3.6")[FIN, close][FIN uses 1 number. #work($"ACK" &= "FIN Seq" + 1$)][FIN Seq 601: *ACK 602*],
r(10)[why 3-way, not 2-way?][Both sides must know that the other side is live and learn its initial Seq.][2-way can leave a *half-open connection*.],
r(10)[when does B send an ACK?][In order: wait up to 500 ms. Second in-order segment, a gap, or a filled gap: immediately.][Gap: send a *duplicate ACK* now.],
r(8)[compare TCP and UDP][TCP: connection, reliable, in order, flow and congestion control, 20 B header. UDP: none of these, 8 B header.][Web page: TCP. DNS query: UDP.],
r(8)[which socket?][UDP: destination IP and port. TCP: 4-tuple (source IP, source port, destination IP, destination port).][Two clients to port 80: UDP *same* socket, TCP *different* sockets])
#if not draft { v(1fr) }
#block(above: 7pt, below: 2pt, text(10.2pt, weight: "bold", fill: blue)[Complete example: A3 arrives before A2 #h(1fr) #guide(exercise-page("3.3"))[Ex 3.3, p. #exercise-page("3.3")]])
#tab((1.1fr, .6fr, .6fr, .6fr, 1.8fr, 5pt, 1.1fr, .6fr, .6fr, .6fr, 1.8fr), size: .95em, pad: 2.6pt, [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why?*], [], [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why?*],
[A1], [500], [1200], [100], [bytes 500–599], [], [B, no data], [1250], [*600*], [0], [gap 600–659],
[B1], [1200], [600], [50], [has up to 599], [], [B2], [1250], [*740*], [40], [gap is filled],
[A2, slow], [600], [1250], [60], [bytes 600–659], [], [A4], [740], [1290], [120], [bytes 740–859],
[A3, first], [660], [1250], [80], [bytes 660–739], [], [B3], [1290], [860], [60], [has up to 859])
#trap[The original ACK is not a duplicate. Count three *more*. An ACK without data does not change the next Seq.]
]

#pg(3)[
#rows("GBN and SR", pad: 3pt,
r("3.7")[packet 2 is lost, Go-Back-N (GBN)][N = 4. Receiver discards 3, 4, 5 and repeats ACK 1. After the timeout, resend 2 and all later packets in the window.][Window stays [2, 3, 4, 5]. Resend *2, 3, 4, 5*.],
r("3.8")[packet 2 is lost, Selective Repeat (SR)][Receiver buffers 3, 4, 5 and ACKs each one. After the timeout, resend only packet 2.][Resend *2*. ACK 2 arrives: window = *[6, 7, 8, 9]*.],
r("3.7")[sender window after an ACK][Window: base to #work($"base" + N - 1$) Base = oldest unACKed packet.][GBN, N = 4, ACK 1 arrives: *[2, 3, 4, 5]*],
r(9)[an ACK is lost, a later ACK arrives][GBN: the later ACK covers it. SR: each packet needs its own ACK.][Window 2–5, ACK 3 arrives, ACK 2 is missing: GBN *4–7*; SR *stays 2–5*],
r(9)[largest window, k-bit numbers][GBN: #work($N &<= 2^k - 1$) SR: #work($N &<= 2^(k-1)$)][k = 3: GBN *7*, SR *4*],
r(9)[rdt 2.0, 2.1, 2.2, 3.0][2.0 checksum, ACK, NAK. 2.1 sequence number. 2.2 no NAK. 3.0 timer.][Packet loss needs a *timer* (3.0).])
#rows("Pipelining, checksum", pad: 3pt,
r("3.9")[stop-and-wait, pipelining, utilization][#work($U &= (N times L/R) / ("RTT" + L/R)$) Stop-and-wait: N = 1. Maximum is 1.][8,000 b, 1 Gb/s, RTT 30 ms: #work($0.008/30.008 &= 0.00027$)],
r("3.9")[which N gives utilization U?][#work($N &>= U times ("RTT" + L/R) / (L/R)$) Round *up*.][80%: #work($0.8 times 30.008/0.008 &= 3000.8$) → *3001*],
r("3.10")[checksum of 16-bit words][Add the words. Add the carry on the right. Flip all bits.][Sum 1011 1011 1011 1100 → *0100 0100 0100 0011*])
]

#pg(3, continued: true)[
#rows("Timeout, window", pad: 3pt,
r("3.12")[SampleRTT, new timeout][(1) #work($"Est" &= 7/8 "Est" + 1/8 "Sample"$) (2) #work($"Dev" &= 3/4 "Dev" + 1/4 |"Sample" - "new Est"|$) (3) #work($"Timeout" &= "Est" + 4 "Dev"$)][Est 100, Dev 10, Sample 140:\ 105 → 16.25 → #work($105 + 65 &= 170 thin "ms"$)],
r("3.13")[RcvBuffer, LastByteRead][#work($"Unread" &= "LastByteRcvd" \ &- "LastByteRead" \ "rwnd" &= "RcvBuffer" - "Unread"$)][#work($9000 - (8500 - 3000) &= "3,500" thin "B"$)],
r("3.13")[how many more bytes?][#work($min("cwnd", "rwnd") \ - ("LastByteSent" - "LastByteAcked")$) cwnd in bytes: #work($"MSS count" times "MSS"$)][#work($min(4000, 3500) - 2500 &= "1,000" thin "B"$)],
r(11)[compare flow control and congestion control][Flow control: *rwnd* protects the receiver. Congestion control: *cwnd* protects the network.][In flight ≤ *min(cwnd, rwnd)*])
#rows("TCP Reno graph", pad: 3pt,
r("3.11")[cwnd doubles each round][Slow start: until cwnd ≥ ssthresh or a loss][1, 2, 4, 8, 16, 32: rounds *1–6*],
r("3.11")[cwnd grows by 1 each round][Congestion avoidance][32, 33, …, 42: rounds *6–16*],
r("3.11")[cwnd falls to about half][3 duplicate ACKs: #work($"ssthresh" &= "cwnd"/2 \ "cwnd" &= "ssthresh" + 3$)][42: ssthresh *21*, cwnd *24*],
r("3.11")[cwnd falls to 1][Timeout: #work($"ssthresh" &= "cwnd"/2 \ "cwnd" &= 1$) → slow start][29: ssthresh *14*, cwnd *1*],
r("3.11")[in which round is segment x sent?][Add cwnd of all rounds until the sum is ≥ x.][Segment 70: 63 after round 6 → *round 7*],
r(11, continued: true)[Tahoe][Every loss: #work($"ssthresh" &= "cwnd"/2 \ "cwnd" &= 1$)][3 duplicate ACKs at 12: ssthresh *6*, cwnd *1*])
#trap[GBN has no fast retransmit: it waits for the timeout. The window moves when an ACK reaches the *sender*. Write the unit (MSS, segments or bytes) of every window.]
]

#pg(4)[
#tab((auto,) + (1fr,) * 14, size: .9em, pad: 2.6pt, al: center + horizon, [*Prefix*], ..range(30, 16, step: -1).map(p => [*\/#p*]),
[Last mask no.], ..(252, 248, 240, 224, 192, 128, 0, 254, 252, 248, 240, 224, 192, 128).map(x => [#x]),
[Block], ..(4, 8, 16, 32, 64, 128, 1, 2, 4, 8, 16, 32, 64, 128).map(x => [#x]),
[Usable], ..range(30, 16, step: -1).map(p => [#(calc.pow(2, 32 - p) - 2)]))
#block(above: 3pt, below: 3pt)[/25 to /30: the mask number and block are in the *4th* number. /17 to /24: they are in the *3rd* number (4th mask number = 0).]
#rows("Find addresses", pad: 3pt,
r("4.1")[given IP / prefix; network, broadcast, hosts][Round down to a multiple of the block = network. #work($"broadcast" &= "next network" - 1$) Hosts are between.][172.16.20.45/28, block 16: *.32*, hosts *.33 – .46*, broadcast *.47*],
r("4.3")[prefix from /17 to /23][Round down in the *3rd* number. Set the 4th to 0. Broadcast ends in .255.][132.239.47.87/20: *132.239.32.0*, broadcast *132.239.47.255*],
r("4.2")[mask, binary, AND][Network = IP AND mask. Broadcast = all host bits 1.][160 AND 192 = *128*; broadcast *191*],
r("4.4")[same subnet?][Find the network address of each host with its own mask. Compare.][10.0.0.5/24 → .0; 10.0.0.250/25 → .128: *no*])
#rows("Plan addresses", pad: 3pt,
r("4.5")[LANs with different sizes (VLSM)][(1) Count LANs and router–router links. (2) Sort from largest. (3) Smallest block with #work($2^h - 2 &>= "hosts"$) (4) WAN link = /30.][172.16.0.0: 500 → *0.0/23*, 200 → *2.0/24*, 100 → *3.0/25*, 50 → *3.128/26*, WAN → *3.192/30*],
r("4.6")[center router and branches][Each branch has 1 LAN and 1 WAN link. The center LAN also counts.][#work($4 thin "LANs" + 3 thin "WAN links" \ &= 7 thin "subnets"$)],
r("4.7")[n equal subnets][Borrow b bits: #work($2^b &>= n$) #work($"New prefix" &= p + b$) Subnet number i starts at #work($"block" times (i - 1)$)][/24 into 20: b = 5, *\/29*, 6 hosts. 20th: #work($8 times 19 &= 152$) Last octet: .152.],
r("4.9")[one route for several networks][Write the numbers in binary. Count the common bits. The group must start at a multiple of its size.][200.10.4.0/24 to 200.10.7.0/24 = *200.10.4.0/22*])
#rows("Forwarding", pad: 3pt,
r("4.8")[which outgoing interface?][Find all entries that match. Choose the *longest* prefix. No match: default route.][128.143.137.144 matches /4, /9, /17: use *\/17*],
r("4.13")[WFQ, weights, link rate][Rate of class i = #work($R times w_i / sum w$)][12 Mb/s, weights 1, 2, 3: *2, 4, 6 Mb/s*],
r(17)[priority, round robin, FCFS][Priority: highest class first. Round robin: one from each class. FCFS: order of arrival.][1, 2, 3 arrive, 2 has priority: *2, 1, 3*])
#rows("MTU, NAT, IPv6", pad: 3pt,
r("4.10")[datagram larger than MTU][#work($"Data" &= "length" - 20$) Maximum per fragment: #work($8 times floor(("MTU" - 20)/8)$) #work($"Offset" &= "data before"/8$) Flag = 1 except the last.][4,000 B, MTU 1,500: lengths *1500, 1500, 1040*; offsets *0, 185, 370*; flags *1, 1, 0*],
r("4.11")[NAT, private address][Outgoing: change the *source* IP and port. Incoming: change the *destination* IP and port.][10.0.0.1:3345 ↔ *138.76.29.7:5001*],
r(18)[is this address private?][10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16][172.31.5.1 *yes*; 172.32.5.1 *no*],
r(19)[how does a host get an IP address?][DHCP: discover → offer → request → ACK. UDP ports 68 and 67.][It gives IP, mask, first-hop router, DNS server.],
r("4.12")[IPv6 over IPv4, tunnel][The IPv6 datagram is the payload. IPv4 addresses = the two ends of the tunnel.][1,200 B payload: #work($1200 + 40 + 20 &= "1,260" thin "B"$)],
r(19)[compare IPv4 and IPv6][IPv6: 128 bits, 40 B header, no header checksum, no fragmentation by routers.][TTL is called *hop limit* in IPv6.])
#trap[A /23 uses two values of the 3rd number: after 172.16.0.0/23 the next network is 172.16.*2*.0. Does the host count include the router interface? If not, add 1.]
]

#pg(5)[
#rows("Dijkstra (link state)",
r("5.1")[least-cost paths from one node][Start: write direct costs. Each step: finish the node with the smallest cost. Then update its neighbors: #work($D(b) &= min(D(b), D(a) + c_(a,b))$)][u, with x finished (cost 1): #work($w &= min(5, 1 + 3) \ &= 4$) Via x.],
r("5.1")[path to z][Read the predecessors backwards.][z ← y ← x ← u: *u x y z*, cost *4*],
r("5.1")[forwarding table of u][Write the *first* link of each path, not the predecessor.][Destination z: link *(u, x)*])
#if not draft { v(1fr) }
#grid(columns: (128pt, 1fr), column-gutter: 14pt, align: horizon,
[#net(((16, 45, "A"), (66, 14, "B"), (112, 14, "C"), (112, 76, "D"), (66, 76, "E")), ((0, 1, "7"), (0, 4, "1"), (1, 4, "8"), (1, 2, "1"), (2, 3, "2"), (3, 4, "2")), 88pt, nw: 22pt)],
[#block(above: 5pt, below: 2pt, text(weight: "bold", fill: blue)[Dijkstra from A #h(1fr) #guide(exercise-page("5.2"))[Ex 5.2, p. #exercise-page("5.2")]])
#tab((.6fr, 1fr, 1fr, 1fr, 1fr, 1fr), size: 1em, pad: 2.6pt, [*Step*], [*Finished*], [*B*], [*C*], [*D*], [*E*],
[0], [A], [7, A], [∞], [∞], [*1, A*],
[1], [AE], [7, A], [∞], [*3, E*], [],
[2], [AED], [7, A], [*5, D*], [], [],
[3], [AEDC], [*6, C*], [], [], [])])
#rows("Distance vector (DV)",
r("5.3")[each node knows only its neighbors; same time][Round 0: direct costs, others ∞. Each round: #work($D_x (y) &= min_v {c_(x,v) + D_v (y)}$) with values of the *previous* round. Stop when nothing changes.][A to C: round 1 = #work($7 + 1 &= 8 thin "via B"$); round 2 = #work($1 + 4 &= 5 thin "via E"$)],
r("5.4")[one Bellman-Ford step][For each neighbor: link cost + its advertised cost. Take the minimum. That neighbor is the next hop.][#work($min(2 + 5, 1 + 3, 5 + 3) &= 4 thin "via x"$)],
r(24)[link cost decreases][Good news travels fast.][Few rounds until convergence],
r("5.5")[link cost increases; count-to-infinity][Two routers use each other’s old estimate: routing loop. Costs grow slowly.][x–y from 4 to 60: 6, 7, 8, …, *z = 50, y = 51*])
#if not draft { v(1fr) }
#block(above: 7pt, below: 2pt, text(10.2pt, weight: "bold", fill: blue)[Same network with DV: costs that change in each round #h(1fr) #guide(exercise-page("5.3"))[Ex 5.3, p. #exercise-page("5.3")]])
#tab((.8fr, .8fr, .8fr, .8fr, .8fr, .8fr, .8fr, 2.5fr), size: 1em, pad: 2.6pt, [*Round*], [*A–B*], [*A–C*], [*A–D*], [*B–D*], [*B–E*], [*C–E*], [*Why?*],
[0], [7], [∞], [∞], [∞], [8], [∞], [direct links only],
[1], [7], [*8*], [*3*], [*3*], [8], [*4*], [paths with at most 2 links],
[2], [7], [*5*], [3], [3], [*5*], [4], [A–E–D–C; B–C–D–E],
[3], [*6*], [5], [3], [3], [5], [4], [A–E–D–C–B],
[4], [6], [5], [3], [3], [5], [4], [no change: *converged*])
#rows("Compare protocols",
r(24)[link state or distance vector?][LS: complete topology, messages to all, Dijkstra. DV: only neighbors, Bellman-Ford, count-to-infinity.][LS: *OSPF*. DV: *RIP*.],
r(24)[route oscillation][Link state with costs that depend on traffic: all traffic moves to the cheap path, then back.][Two paths become cheap and expensive in turn.],
r(25)[RIP, OSPF, BGP][RIP: distance vector, intra-AS. OSPF: link state, intra-AS. BGP: path vector + policy, inter-AS.][BGP runs over *TCP*. OSPF runs directly over *IP*.],
r(25)[eBGP or iBGP?][eBGP: between neighboring ASes. iBGP: inside one AS.][Gateway tells internal routers: *iBGP*])
#rows("BGP and ICMP",
r("5.6")[which BGP route?][(1) highest local preference, (2) shortest AS-PATH, (3) closest NEXT-HOP (hot potato)][B and C: 120, 3 ASes. Intra-AS cost 8 and 4: *choose C*],
r(25)[BGP policy][An AS does not advertise a route if it does not want the traffic.][Customer x does not tell B about C.],
r("5.7")[traceroute][UDP with TTL = 1, 2, 3, … Router: TTL expired (11, 0). Destination: port unreachable (3, 3).][3 routers: TTL 1–3 → *11, 0*; TTL 4 → *3, 3*],
r(25)[ping][Echo request (8, 0), echo reply (0, 0). ICMP is carried in IP datagrams.][No TCP or UDP port])
#trap[In DV, do not use a value that changed in the *same* round. Two equal costs are a tie: both next hops are correct.]
]

#pg(6)[
#rows("Error detection",
r("6.1")[generator G, data D, find R][G has r + 1 bits. Add r zeros to D. XOR with G under the first 1. Repeat. R = last r bits. Send D and R.][G = 10111, D = 1010101: *R = 0110*, send *1010101 0110*],
r("6.1")[is the received frame correct?][Divide *all* received bits by G. Do not add zeros. Remainder 0 = no error detected.][Binary CRC division: #work($frac(mono("1010101 0110"), mono("10111"))$) Remainder *0000*],
r(29)[single bit parity][Even parity: the total number of 1s is even. It detects an odd number of bit errors.][1011 → parity bit *1*],
r("6.3")[two-dimensional parity][Find the row and the column with wrong parity. The wrong bit is where they cross.][Row 2 and column 3: *flip this bit*])
#block(above: 7pt, below: 2pt, text(10.2pt, weight: "bold", fill: blue)[CRC division: D = 101110, G = 1001, r = 3 #h(1fr) #guide(exercise-page("6.2"))[Ex 6.2, p. #exercise-page("6.2")]])
#block(above: 4pt, below: 4pt, inset: (x: 5pt), grid(columns: (1fr, 1fr, 1fr, 1fr), gutter: 8pt, row-gutter: 5pt,
[*1.* Add 3 zeros], [*2.* XOR with G], [*3.* Move to the next 1], [*4.* Repeat],
raw("101110000"), raw("101110000\n1001\n001010000"), raw("001010000\n  1001\n000011000"), raw("000011000\n    1001\n000001010\n     1001\n000000011")))
Last 3 bits: *R = 011*. Transmit *101110 011*.
]

#pg(6, continued: true)[
#rows("Shared channel",
r("6.4")[ALOHA, N nodes, probability p][One given node: #work($p(1 - p)^(N - 1)$) Any node: #work($N p (1 - p)^(N - 1)$) Empty slot: #work($(1 - p)^N$) Collision: the rest.][N = 4, p = 0.25: *0.105, 0.422, 0.316, 0.262*],
r(29, continued: true)[maximum efficiency][Slotted ALOHA: #work($1/e &= 0.37$) Best: #work($p &= 1/N$) Pure ALOHA: #work($1/(2e) &= 0.18$)][Slotted is *two times* better.],
r("6.5")[after the m-th collision, backoff][Choose K from 0 to #work($2^m - 1$) Wait #work($K times 512 / R$)][m = 3: 0 to 7. K = 4, 100 Mb/s: *20.48 µs*],
r("6.5")[smallest frame for collision detection][#work($L_"min" &= 2 t_"prop" times R$)][2 km, 100 Mb/s: #work($20 thin "µs" times 10^8 &= "2,000" thin "b" \ &= 250 thin "B"$)],
r("6.5")[CSMA/CD efficiency][#work($1 / (1 + 5 t_"prop" / t_"trans")$)][#work($1/(1 + 5 times 10/120) &= 0.706$)],
r(29, continued: true)[why do collisions still occur?][Propagation delay: two nodes sense an idle channel and both start.][CSMA/CD: stop and send a *jam signal*.])
#rows("ARP, switch, VLAN",
r(30)[ARP, same subnet][Broadcast the query to FF-FF-FF-FF-FF-FF. The owner of the IP address replies to A only.][A gets the MAC address of *B*.],
r("6.6")[destination in another subnet][Ask for the MAC address of the *first-hop router*. The router makes a new frame.][A asks for *111.111.111.110* (R left)],
r("6.6")[IP and MAC addresses on each link][IP source and destination stay the same. MAC source and destination change on every link.][A → R: MAC A → R left. R → B: MAC *R right → B*],
r("6.7")[fill in the switch table][Learn the *source* and its interface. Destination unknown: flood. Known: forward. Same interface: drop.][A → D, empty table: learn *A: 1*, flood to *2, 3, 4*],
r(30)[switch or router?][Switch: layer 2, self-learning, forwards broadcasts. Router: layer 3, routing algorithms, stops broadcasts.][MAC addresses change only at a *router*.],
r("6.8")[VLAN, trunk][Each VLAN is one broadcast domain. A trunk carries several VLANs (802.1Q). VLAN to VLAN: use a router.][VLAN 10 broadcast: only *VLAN 10 ports* receive it],
r("6.9")[new laptop opens a Web page][DHCP → ARP (router) → DNS → TCP → HTTP][ARP first: the DNS query must leave the LAN.],
r(30)[Ethernet frame][Preamble 8, destination MAC 6, source MAC 6, type 2, data 46–1500, CRC 4 (bytes)][20 B of data: add *26 B* of padding])
#if not draft { v(1fr) }
#tab((1fr, 1fr, 1.25fr, 1.9fr, .9fr), size: 1em, pad: 2.8pt, [*ARP table*], [*Switch table*], [*Forwarding table*], [*NAT table*], [*DNS cache*],
[IP → MAC], [MAC → interface], [IP prefix → interface], [public IP, port → private IP, port], [name → IP])
#trap[R always has r bits: write 0110, not 110. A switch never learns from the destination address.]
]
