// Shared layout and page map for CN1_ExamGuide.typ and CN1_TraNhanh_90p.typ.
// The guide asserts this map while compiling, so a moved page or exercise stops the build.
#let ink = rgb("#16202b")
#let blue = rgb("#1d4f91")
#let pale = rgb("#e8eff8")
#let amber = rgb("#8a4b00")
#let grey = luma(95)

// Keep worked equations together in prose and in table cells.
#let work(eq) = block(above: 0.8pt, below: 0.8pt, breakable: false, {
  set align(left)
  show math.equation.where(block: true): set block(spacing: 0pt)
  math.equation(block: true, eq.body)
})

#let chapters = ("Network basics", "Application layer", "Transport layer", "Network layer: data plane", "Network layer: control plane", "Link layer and LANs")

// page, chapter, kind (T = theory, E = exercises, M = mixed), title, words to look for in the question
#let plan = (
  (2, 1, "T", "Layers, delay, throughput, byte conversion", "protocol, encapsulation, packet switching, kB, MB"),
  (3, 1, "E", "Packet timing and total delay", "store-and-forward, propagation, how long"),
  (4, 1, "M", "Throughput, circuit switching and security", "bottleneck, user count, security defenses"),
  (5, 2, "M", "HTTP, cookies, Web cache, email", "status codes, Conditional GET, HTTP versions, SMTP, IMAP"),
  (6, 2, "M", "DNS, file distribution and caching", "NS, CNAME, P2P, proxy, TTL"),
  (7, 2, "E", "Count connections, RTTs and DNS time", "HTML objects, parallel, iterated query"),
  (8, 2, "M", "Application ports, cache and distribution calculations", "ports, hit rate, access link, N peers"),
  (9, 3, "M", "TCP and UDP, sockets, headers, checksum", "compare TCP and UDP, demultiplexing, 4-tuple"),
  (10, 3, "M", "Reliable transfer, GBN, SR and TCP data size", "rdt, ACK, timer, pipelining, window N"),
  (11, 3, "M", "TCP sequence numbers and handshake", "next byte expected, duplicate ACK, timeout, SYN, FIN"),
  (12, 3, "T", "TCP timeout, flow and congestion control", "EstimatedRTT, rwnd, cwnd, ssthresh, slow start"),
  (13, 3, "E", "TCP segment timing and Go-Back-N", "lost ACK, timing diagram, N = 4, lost packet"),
  (14, 3, "E", "Selective Repeat, Reno and RTO", "sender window, transmission round, SampleRTT"),
  (15, 3, "E", "TCP two-way exchange and send window", "out of order, buffers, Seq, ACK, more bytes"),
  (16, 3, "E", "Fast retransmit and sender utilization", "three duplicate ACKs, stop-and-wait, pipelining"),
  (17, 4, "M", "Router, queues, scheduling, longest prefix", "forwarding, routing, HOL blocking, priority, WFQ"),
  (18, 4, "T", "IPv4 addresses, masks and subnets", "prefix, mask, broadcast, usable hosts, VLSM, CIDR"),
  (19, 4, "T", "DHCP, NAT, IPv6, fragmentation", "lease, discover, private address, tunneling, MTU"),
  (20, 4, "E", "Find network, broadcast and hosts", "given IP / prefix, first usable host, same subnet?"),
  (21, 4, "E", "IP planning with VLSM and WAN links", "A has 500 hosts, assign IP addresses, topology"),
  (22, 4, "E", "Equal subnets, longest prefix, aggregation", "20 subnets, outgoing interface, one route"),
  (23, 4, "E", "Fragmentation, NAT and tunneling", "4000-byte datagram, MTU 1500, translation"),
  (24, 5, "T", "Link state and distance vector", "Dijkstra, Bellman-Ford, compare LS and DV, oscillation"),
  (25, 5, "T", "AS, OSPF, RIP, BGP, ICMP", "intra-AS, inter-AS, eBGP, iBGP, policy, traceroute"),
  (26, 5, "E", "Dijkstra and the forwarding table", "least-cost path from u, predecessor, next hop"),
  (27, 5, "E", "Distance vector, round by round", "synchronous, knows only its neighbors, convergence"),
  (28, 5, "E", "Count-to-infinity, BGP choice, traceroute", "link cost changes, local preference, hot potato"),
  (29, 6, "T", "Link services, error detection, ARP and switches", "parity, CRC, MAC addresses, switch learning, flood"),
  (30, 6, "T", "Shared media, Ethernet and VLANs", "ALOHA, CSMA/CD, collision, token, trunk"),
  (31, 6, "E", "CRC, parity and CSMA/CD", "generator G, remainder R, backoff, bit times"),
  (32, 6, "E", "ALOHA, ARP, switch tables and VLANs", "probability p, MAC, flooding, Web request"),
)

// Exercise number -> printed guide page.
#let exercise-pages = (
  "1.1": 3, "1.2": 3, "1.3": 4, "1.4": 4,
  "2.1": 7, "2.2": 7, "2.3": 7, "2.4": 6, "2.5": 8, "2.6": 8, "2.7": 5,
  "3.1": 13, "3.2": 10, "3.3": 15, "3.4": 15, "3.5": 16, "3.6": 11, "3.7": 13, "3.8": 14, "3.9": 16, "3.10": 9, "3.11": 14, "3.12": 14, "3.13": 15,
  "4.1": 20, "4.2": 20, "4.3": 20, "4.4": 20, "4.5": 21, "4.6": 21, "4.7": 22, "4.8": 22, "4.9": 22, "4.10": 23, "4.11": 23, "4.12": 23, "4.13": 17,
  "5.1": 26, "5.2": 26, "5.3": 27, "5.4": 28, "5.5": 28, "5.6": 28, "5.7": 28,
  "6.1": 31, "6.2": 31, "6.3": 31, "6.4": 32, "6.5": 31, "6.6": 32, "6.7": 32, "6.8": 32, "6.9": 32,
)

#let tab(cols, size: .945em, pad: 2.25pt, al: left + horizon, ..cells) = block(above: 4pt, below: 4pt, breakable: false, {
  set text(size)
  set par(leading: .42em, spacing: 3pt)
  table(columns: cols, align: al, inset: (x: 5pt, y: pad),
    stroke: (_, y) => (bottom: if y == 0 { .9pt + blue } else { .4pt + luma(185) }),
    fill: (_, y) => if y == 0 { pale }, ..cells)
})

#let guide-page-count = plan.len() + 1
#let exercise-page(id) = exercise-pages.at(id)

// network drawing: nodes (x, y, name), edges (from, to, label)
#let net(nodes, edges, h, w: 100%, nw: 26pt) = block(width: w, height: h, above: 5pt, below: 5pt, breakable: false, {
  for (i, j, v) in edges {
    let (x, y, _) = nodes.at(i)
    let (a, b, _) = nodes.at(j)
    place(line(start: (x * 1pt, y * 1pt), end: (a * 1pt, b * 1pt), stroke: 1.1pt + blue))
    if v != "" { place(dx: (x + a) / 2 * 1pt - 12pt, dy: (y + b) / 2 * 1pt - 7pt, box(width: 24pt, align(center, box(fill: white, inset: 2pt, text(9.5pt, weight: "bold", v))))) }
  }
  for (x, y, v) in nodes {
    place(dx: x * 1pt - nw / 2, dy: y * 1pt - 9.5pt, box(width: nw, height: 19pt, radius: 4pt, fill: pale, stroke: .8pt + blue, align(center + horizon, text(9.5pt, weight: "bold", v))))
  }
})
