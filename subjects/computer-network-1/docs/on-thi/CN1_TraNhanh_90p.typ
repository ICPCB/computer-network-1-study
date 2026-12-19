#import "style.typ": blue
#set document(title: "Computer Network 1: 90-Minute Quick Reference")
#set page(paper: "a4", margin: (x: 37pt, top: 34pt, bottom: 39pt), footer: context [
  #text(9pt, fill: blue)[Computer Network 1 · 90-Minute Quick Reference #h(1fr) #counter(page).display() / 6]
])
#set text(font: "Arial", size: 11.4pt, lang: "en")
#set par(leading: .51em, spacing: 7pt)
#show math.equation: set text(font: "New Computer Modern Math", size: 12.2pt)
#show math.equation.where(block: true): set block(above: 5pt, below: 5pt)
#let top(n, title, guide, study) = {
  if n > 1 { pagebreak() }
  block(width: 100%, below: 8pt)[
    #text(10pt, weight: "bold", fill: blue)[FIND BY QUESTION]
    #v(3pt)
    #grid(columns: (1fr,) * 6, gutter: 2pt, ..("1  TCP", "2  IP", "3  Reno / RDT", "4  HTTP / units", "5  Routing", "6  LAN").enumerate().map(((i, item)) => link(
      label("q" + str(i + 1)),
      block(width: 100%, inset: (y: 6pt), fill: if i + 1 == n { blue } else { rgb("#e6eef8") }, align(center, text(9.5pt, weight: "bold", fill: if i + 1 == n { white } else { black }, item))),
    )))
  ]
  [#block(width: 100%, below: 5pt)[#text(17.5pt, weight: "bold", title)]#label("q" + str(n))]
  text(9.5pt, fill: blue)[Exam Guide pp. #guide #h(1fr) Full Study Guide pp. #study]
}
#let sub(t) = block(width: 100%, above: 9pt, below: 5pt, fill: rgb("#e6eef8"), inset: (x: 6pt, y: 4pt), text(11.6pt, weight: "bold", t))
#let tip(t) = block(above: 5pt, below: 6pt, stroke: (left: 1.5pt + blue), inset: (left: 6pt), text(10.8pt, fill: blue, t))
#let tb(columns, ..cells) = table(columns: columns, inset: (x: 4pt, y: 3.5pt), stroke: (bottom: .4pt + luma(180)), fill: (_, y) => if y == 0 { luma(94%) }, ..cells)

#top(1, "TCP: trace sequence numbers, ACKs and loss", "9, 12–13", "34–39, 45–50, 54–55")
#sub[01  Start two columns: what each side will send next and what it still needs]
*Seq* names the first data byte in this segment. At Seq S with L data bytes, the range is S through S + L − 1. *ACK* names the next byte expected from the other side. Process arrivals in arrival order.
#tb((1.1fr, 1.15fr, 1.9fr), [*Event*], [*Sender’s next Seq*], [*Receiver’s ACK*],
  [New data], [S + L], [Advance through contiguous bytes.],
  [Loss or late arrival], [The first send still used L bytes.], [Stay at the first gap.],
  [Pure ACK], [Unchanged.], [Do not ACK an ACK.],
  [Retransmission], [Reuse the original Seq.], [Fill the gap, then check buffered bytes.],
  [SYN or FIN], [Add one per flag.], [Acknowledge the flag as one position.])
#tip[If the question gives an initial SYN number, add one for the first data byte. If it gives the first data Seq, use it directly. Headers do not count toward L.]
#sub[02  Out-of-order example: B expects 600 and buffers arrivals after a gap]
#tb((1.45fr, 1.05fr, .9fr, 1.6fr), [*B receives*], [*Bytes*], [*B sends*], [*Why*],
  [A3: Seq 660, Len 80], [660–739], [*ACK 600*], [600–659 are missing.],
  [A2: Seq 600, Len 60], [600–659], [*ACK 740*], [All bytes through 739 are present.],
  [A4: Seq 740, Len 20], [740–759], [*ACK 760*], [760 is next.])
If B’s next Seq is 1250, a pure ACK leaves it at 1250. A reply carrying 40 new bytes takes it to 1290. If B discards A3 instead of buffering it, A2 alone advances the ACK only to 660.
#sub[03  Fast retransmit, timeout and delayed ACK]
ACK 100 → 100 → 100 → 100: the first is the original and the next three are duplicates in the slide model. On duplicate 3, retransmit the lowest unacknowledged Seq. With fewer repeats, that rule does not fire; a timer can still expire.

In the slide model, an in-order segment can wait up to 500 ms for an ACK. If the next in-order segment arrives first, ACK both. A gap or a segment filling the start of a gap calls for an immediate ACK.
#sub[04  Connection setup and closing]
A → B: SYN x. B → A: SYN y, ACK x + 1. A → B: ACK y + 1, Seq x + 1. Each side closes its own send direction with a FIN; a FIN can share a segment with an ACK.
#tip[Short answer: “B ACKs 600 because bytes 600–659 are missing. A cumulative ACK advances only after the gap is filled.” State whether the receiver buffers later bytes.]

#top(2, "IP: find the subnet, assign VLSM, split a packet", "16–22", "62–63, 67–74, 100–101")
#sub[01  Pick the smallest block with enough usable addresses]
#tb((.7fr, 1.25fr, .9fr, .85fr, .7fr, 1.25fr, .9fr, .85fr), [*CIDR*], [*Mask end*], [*Block*], [*Usable*], [*CIDR*], [*Mask end*], [*Block*], [*Usable*],
  [/30], [255.252], [4], [2], [/25], [255.128], [128], [126],
  [/29], [255.248], [8], [6], [/24], [255.0], [256], [254],
  [/28], [255.240], [16], [14], [/23], [254.0], [512], [510],
  [/27], [255.224], [32], [30], [/22], [252.0], [1024], [1022],
  [/26], [255.192], [64], [62], [/21], [248.0], [2048], [2046])
#tip[Add 255.255. before each mask end. With h = 32 − prefix, the block has $2^h$ addresses and normally $2^h-2$ usable. A /30 fits two WAN interfaces. Borrow b bits for $2^b$ equal-size subnets.]
#sub[02  Find network, broadcast and host range]
Find the first mask octet below 255. Its step is 256 minus that octet. Round the corresponding IP octet down to a multiple of the step and zero the later octets. The broadcast is one address before the next network. Usable addresses fall between network and broadcast.

*172.16.20.45/28:* step 16, network .32, hosts .33–.46, broadcast .47. *172.16.37.211/20:* step 16 in octet three, network 172.16.32.0, broadcast 172.16.47.255. To test locality, AND each IP with the checking host’s mask; repeat at the other host if masks differ.
#sub[03  VLSM: sort requirements largest first, including router links]
#tb((.85fr, 1.35fr, 1.55fr, 1fr), [*Hosts*], [*Network after 172.16*], [*Usable range*], [*Broadcast*],
  [500], [0.0/23], [0.1–1.254], [1.255], [200], [2.0/24], [2.1–2.254], [2.255],
  [100], [3.0/25], [3.1–3.126], [3.127], [50], [3.128/26], [3.129–3.190], [3.191],
  [4 WANs], [3.192, .196, .200, .204 /30], [Network + 1 and + 2], [Network + 3])
#tip[Keep every block aligned, inside its parent, and disjoint. For forwarding, choose the longest matching prefix. /0 is the fallback.]
#sub[04  IPv4 fragmentation: compute offset from payload only]
$ P = "original total" - H quad M = 8 floor(("MTU"-H)/8) quad "offset" = ("prior payload bytes")/8 $
For 4,000 B total, MTU 1,500 B and H = 20 B: payloads 1480 / 1480 / 1020, lengths 1500 / 1500 / 1040, offsets 0 / 185 / 370, MF 1 / 1 / 0. Fragments share an ID and are reassembled at the destination. Only the last payload may be a nonmultiple of 8.
#tip[Do not divide the MTU or the total length by 8 to get an offset. IPv6 routers do not fragment; the addresses are 128 bits and the base header is 40 B.]

#top(3, "Reno and RDT: read windows and calculate a timeout", "8, 10–11, 14–15", "25–33, 36–44, 51–53")
#sub[01  Read a congestion window graph in MSS]
#tb((1.2fr, 1.6fr, 1.65fr), [*Pattern or event*], [*Window change*], [*Phase*],
  [1, 2, 4, 8], [+1 MSS per new ACK], [Slow start: about ×2 per RTT],
  [8, 9, 10], [+MSS²/cwnd per ACK], [Avoidance: about +1 MSS per RTT],
  [Timeout], [cwnd = 1 MSS], [Slow start],
  [Reno: third duplicate ACK], [cwnd = ssthresh + 3 MSS], [Fast recovery],
  [More duplicates], [+1 MSS each], [Stay in fast recovery],
  [New ACK covers the gap], [cwnd = ssthresh], [Congestion avoidance])
#tip[In the slide model, set ssthresh to half of cwnd just before loss. Reno at 12 MSS goes to 9 on duplicate 3, to 10 on another duplicate, then to 6 when the gap is acknowledged. Tahoe returns to 1 MSS on either loss signal.]
#sub[02  Receive window, congestion window and flight size]
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
$ "Flight" = "LastByteSent" - "LastByteAcked" quad "new bytes" = max(0,min("rwnd","cwnd") - "Flight") $
Example: rwnd 6,000 B, cwnd 4 MSS of 1,000 B, flight 2,500 B. Send at most 1,500 more bytes. If cwnd limits the rate, use roughly cwnd / RTT with RTT in seconds.
#sub[03  Timeout from a sample: estimate E, deviation D and sample S]
$ E' = (7 E+S)/8 quad D' = (3 D + abs(S - E'))/4 quad T = E' + 4 D' $
E = 100 ms, D = 10 ms, S = 140 ms gives E′ = 105 ms, D′ = 16.25 ms, T = 170 ms. Use the updated E for this model and skip samples from retransmissions.
#sub[04  Go-Back-N, Selective Repeat and utilization]
Sender window: base through base + N − 1. If packet 2 is lost and 3–5 arrive, *GBN* discards 3–5, repeats ACK 1, and resends 2–5 on timeout. *SR* buffers and ACKs 3–5 individually; only 2 is resent. After ACK 2, SR base moves to 6. SR needs a sequence space of at least 2N.
$ U = min(1,(N L/R)/("RTT"+L/R)) quad "stop-and-wait:" N=1 $
#sub[05  Reliable transfer and checksum]
rdt1.0 assumes a perfect channel. rdt2.0 uses checksum and ACK/NAK; rdt2.1 adds Seq 0/1; rdt2.2 repeats the last ACK in place of NAK; rdt3.0 adds a timer. If the wrong ACK arrives, rdt2.2 resends; rdt3.0 waits for timeout.

In the slide model, UDP demultiplexes by destination port and has an 8 B header. TCP selects a connected socket by two IPs and two ports. For checksum, add 16-bit words, wrap the carry, then flip the bits.

#top(4, "HTTP, DNS and delay: count RTTs and convert units", "2–7, 32", "2–21, 96–99")
#sub[01  Byte and rate conversions]
#tb((1.08fr, 1.1fr, 1.1fr), [*Decimal size*], [*Binary size*], [*Decimal link rate*],
  [1 kB = 10³ B], [1 KiB = 2¹⁰ B], [1 kb/s = 10³ bit/s],
  [1 MB = 10⁶ B], [1 MiB = 2²⁰ B], [1 Mb/s = 10⁶ bit/s],
  [1 GB = 10⁹ B], [1 GiB = 2³⁰ B], [1 Gb/s = 10⁹ bit/s])
#tip[1 B = 8 bits. 1 Mb is already in bits. 1 MB = 8 Mb, so 15 MB over 6 Mb/s takes 20 s. 1 s = 1,000 ms; 1 ms = 1,000 µs.]
#sub[02  Delay, throughput and packet overlap]
$ d_"nodal" = d_"proc" + d_"queue" + L/R + d/s quad rho = (L a)/R $
L in bits, R in bit/s, d in meters, s in m/s, a in packets/s. The bottleneck limits throughput. For P equal packets across K equal-rate links, use $(K+P-1)L/R$ if all other delays are ignored. A full buffer can drop packets.
#sub[03  HTTP: one HTML page, then n objects from the same server]
#tb((1.85fr, .68fr, 1fr, 1.1fr), [*Cold TCP; omit DNS, TLS, L/R*], [*TCPs*], [*RTTs*], [*n = 5, 40 ms*],
  [Non-persistent, serial], [1 + n], [2(1 + n)], [480 ms],
  [Persistent, serial], [1], [2 + n], [280 ms],
  [Persistent, pipelined (n > 0)], [1], [2 + 1], [120 ms],
  [Non-persistent, k in parallel], [1 + n], [2 + 2⌈n/k⌉], [k = 3: 240 ms])
#tip[Count connections, then round trips, then time. The HTML takes 2 RTT on fresh TCP. For one object with DNS and transmission included, use DNS + 2 RTT + L/R (no TLS). HTTP/2 mixes streams but TCP loss can stall them; HTTP/3 uses QUIC over UDP.]
#sub[04  Cache, DNS, email and file sharing]
For hit ratio h and fully local hits, access-link load is $(1-h)a L/R$. Mean delay is $h T_"hit"+(1-h)T_"miss"$. With If-Modified-Since, 304 means reuse the cached body. 200 OK, 301 moved, 400 bad request, 404 not found, 505 version. Set-Cookie is in the response; Cookie is in later requests.

Resolver → root → TLD → authoritative. An iterative reply can point to the next server; recursive service finds the answer for the caller. A = IPv4, NS = authoritative name, CNAME = alias target, MX = mail server name. DNS 53; SMTP TCP 25 pushes mail, IMAP reads the mailbox.

For F bits and N peers, rarest first chooses chunks; tit-for-tat chooses peers. File distribution bounds (server upload $u_s$, peer upload $u_i$, slowest download $d_"min"$):
$ D_"CS" >= max((N F)/u_s,F/d_"min") quad D_"P2P" >= max(F/u_s,F/d_"min",(N F)/(u_s+sum_i u_i)) $
#tip[Encapsulation order: message → segment → datagram → frame → bits. Transport serves processes, the network layer serves hosts, and one link serves adjacent nodes.]

#top(5, "Routing: run Dijkstra, update DV or choose a BGP exit", "17–18, 23–25", "59–66, 75–83, 102–103")
#sub[01  Link state: Dijkstra]
Start with the source as the finalized set N′. Record direct link costs and infinity for other nodes. Pick the unfinalized node a with the lowest tentative cost; add it to N′ and relax each unfinalized neighbor b. Record a as predecessor if the cost improves.
$ D(b) <- min(D(b),D(a)+c(a,b)) $
Example: A–B 6, A–C 2, C–B 1, B–D 2, C–D 7. Each entry is cost and predecessor.
#tb((1fr, 1fr, 1fr, 1fr), [*N′*], [*B*], [*C*], [*D*], [A], [6,A], [2,A], [∞], [AC], [3,C], [—], [9,C], [ACB], [—], [—], [5,B])
#tip[Trace D ← B ← C ← A, then reverse it. The next hop from A is C and the total cost is 5.]
#sub[02  Distance vector: Bellman–Ford]
$ D_x(y) = min_(v in N(x)) { c(x,v)+D_v(y) } $
Add each direct neighbor cost to that neighbor’s advertised cost. Round 0 uses 0 to self, direct cost to neighbors and infinity elsewhere. For *synchronous* rounds, use only the previous round’s vectors and stop when no vector changes.

A–B = 2, B–C = 3, A–C = 8: A’s cost to C is 8 in round 0, then 5 via B in round 1, and remains 5 in round 2. A cost increase can make outdated vectors feed each other and cause count-to-infinity.
#sub[03  OSPF, BGP and hot potato routing]
*OSPF* is link state inside an AS. It runs directly over IP and organizes areas around a backbone. *BGP* uses TCP; eBGP learns routes from other ASes, and iBGP distributes them within the AS. Messages: OPEN, UPDATE, KEEPALIVE and NOTIFICATION.
#tip[Use higher local preference, then shorter AS-PATH, then lower internal cost to NEXT-HOP in the slide model. Move on only if candidates tie. Hot potato chooses the nearest eligible exit.]
#sub[04  Forwarding, router queues, DHCP, NAT and ICMP]
Forwarding chooses an output locally; routing computes paths. A blocked first packet can hold up another packet behind it (HOL blocking). FCFS uses arrival order; priority uses class; RR takes turns; WFQ shares capacity by weight. In the slide model, buffer size is about RTT × C or RTT × C / $sqrt(N)$ for N flows.

*DHCP:* Discover → Offer → Request → ACK, UDP client 68 and server 67. It supplies IP, mask, gateway and DNS. *NAT:* rewrite source IP and port on the way out; restore the destination using the saved binding on the way back.

*ICMP:* ping uses Echo Request type 8 and Echo Reply type 0. UDP traceroute increases TTL. Transit routers return 11/0 on expiry; a closed port at the destination returns 3/3. Measurements are RTTs.

#top(6, "LAN: divide CRC, compute backoff or trace a frame", "26–31", "84–95, 104–105")
#sub[01  CRC: divide with XOR and keep leading zeros]
For generator G of r + 1 bits, append r zeros to D. Align G’s leading 1 with the dividend’s leading 1, then XOR until fewer than r + 1 significant bits remain. Keep an r-bit remainder and append it to the original D.

*Example: D = 1010101, G = 10111, r = 4.*
#tb((1fr, 1fr, 1fr), [*Before*], [*Shifted G*], [*After*],
  [`10101010000`], [`10111000000`], [`00010010000`],
  [`00010010000`], [`00010111000`], [`00000101000`],
  [`00000101000`], [`00000101110`], [`00000000110`])
#tip[Send 10101010110 for remainder 0110. At the receiver, divide the full codeword without appending zeros. A zero remainder means no error was detected. Single parity detects an odd number of flips; two-dimensional parity can locate one flip.]
#sub[02  Shared media: ALOHA and CSMA/CD]
TDMA divides time, FDMA divides frequency, polling asks each station, and a token grants permission to transmit. For N stations and send probability p in slotted ALOHA:
$ P_"named station" = p(1-p)^(N-1) quad P_"any one" = N p(1-p)^(N-1) quad p_"best" = 1/N $
Slotted ALOHA approaches 0.37 at large N; pure ALOHA approaches 0.18. Carrier sensing cannot prevent collisions if signals have not arrived. On a shared half-duplex link, collision detection stops the transmission, sends a jam signal and picks a backoff K from 0 to $2^m-1$ in the slide model.
$ T_"wait" = (K times 512)/R quad "Example: K = 4, R = 100 Mb/s" => 20.48 "µs" $
#tip[512 is in bit times. Switched full-duplex Ethernet does not use collision detection.]
#sub[03  ARP and Ethernet: follow IP and MAC separately]
*ARP* maps the local next-hop IPv4 address to a MAC. Broadcast the request; the owner replies directly. Use the destination MAC on the same subnet, or the gateway MAC for a remote subnet. Without NAT, IP endpoints stay the same and MAC addresses change at each router. Ethernet fields: destination 6 B, source 6 B, type 2 B, data and padding 46–1500 B, CRC 4 B (untagged).
#sub[04  Switch and VLAN: learn from the source, look up the destination]
Record the source MAC on the ingress port. For an unknown destination, flood within its VLAN except ingress. A known destination on another port goes only there; a destination on the same port is filtered. Trunks carry multiple VLANs with 802.1Q; routing connects different VLANs.
#tip[A on port 1 sends to unknown B: learn A:1, then flood. B replies on port 2: learn B:2 and forward only to port 1. Do not learn B from A’s first frame.]
