// Shared layout and page map for CN1_ExamGuide.typ and CN1_TraNhanh_90p.typ.
// The guide asserts this map while compiling, so a moved page or exercise stops the build.
#let ink = rgb("#16202b")
#let blue = rgb("#1d4f91")
#let pale = rgb("#e8eff8")
#let amber = rgb("#8a4b00")
#let grey = luma(95)

// Keep worked equations together in prose and in table cells.
#let work(eq) = block(above: 1pt, below: 1pt, breakable: false, {
  set align(left)
  show math.equation.where(block: true): set block(spacing: 0pt)
  math.equation(block: true, eq.body)
})

#let chapters = ("Network basics", "Application layer", "Transport layer", "Network layer: data plane", "Network layer: control plane", "Link layer and LANs")

// page, chapter, kind (T = theory, E = exercises), title, words to look for in the question
#let plan = (
  (2, 1, "T", "Layers, delay, throughput, byte conversion", "protocol, encapsulation, packet switching, kB, MB"),
  (3, 1, "E", "Delay and throughput", "store-and-forward, propagation, how long, shared link"),
  (4, 2, "T", "HTTP, cookies, Web cache, email", "stateless, persistent, Set-cookie, 304, SMTP, IMAP"),
  (5, 2, "T", "DNS, P2P, application protocols", "root, TLD, authoritative, NS, CNAME, BitTorrent, port"),
  (6, 2, "E", "Count connections, RTTs and DNS time", "HTML with n objects, RTT, parallel, iterated query"),
  (7, 2, "E", "Caching and file distribution", "why / where / how caching, hit rate, N peers"),
  (8, 3, "T", "TCP and UDP, sockets, headers, checksum", "compare TCP and UDP, demultiplexing, 4-tuple"),
  (9, 3, "T", "Reliable data transfer, GBN, Selective Repeat", "rdt, ACK, NAK, timer, pipelining, window N, utilization"),
  (10, 3, "T", "TCP: Seq, ACK, retransmission, handshake", "next byte expected, duplicate ACK, timeout, SYN, FIN"),
  (11, 3, "T", "TCP: timeout, flow and congestion control", "EstimatedRTT, rwnd, cwnd, ssthresh, slow start"),
  (12, 3, "E", "TCP: lost ACK, lost segment, ports", "back to back, first ACK is lost, timing diagram"),
  (13, 3, "E", "TCP: two-way data exchange", "out of order, buffers, fill in Seq, ACK and data size"),
  (14, 3, "E", "TCP: fast retransmit, handshake numbers", "three duplicate ACKs, initial sequence number, SYNACK"),
  (15, 3, "E", "GBN, Selective Repeat, utilization, checksum", "N = 4, packet 2 is lost, sender window, stop-and-wait"),
  (16, 3, "E", "Reno graph, timeout value, send window", "transmission round, SampleRTT, more bytes"),
  (17, 4, "T", "Router, queues, scheduling, longest prefix", "forwarding, routing, HOL blocking, priority, WFQ"),
  (18, 4, "T", "IPv4 addresses, masks and subnets", "prefix, mask, broadcast, usable hosts, VLSM, CIDR"),
  (19, 4, "T", "DHCP, NAT, IPv6, fragmentation", "lease, discover, private address, tunneling, MTU"),
  (20, 4, "E", "Find network, broadcast and hosts", "given IP / prefix, first usable host, same subnet?"),
  (21, 4, "E", "IP planning with VLSM and WAN links", "A has 500 hosts, assign IP addresses, topology"),
  (22, 4, "E", "Equal subnets, longest prefix, aggregation", "20 subnets, outgoing interface, one route"),
  (23, 4, "E", "Fragmentation, NAT, tunnel, WFQ", "4000-byte datagram, MTU 1500, translation, weights"),
  (24, 5, "T", "Link state and distance vector", "Dijkstra, Bellman-Ford, compare LS and DV, oscillation"),
  (25, 5, "T", "AS, OSPF, RIP, BGP, ICMP", "intra-AS, inter-AS, eBGP, iBGP, policy, traceroute"),
  (26, 5, "E", "Dijkstra and the forwarding table", "least-cost path from u, predecessor, next hop"),
  (27, 5, "E", "Distance vector, round by round", "synchronous, knows only its neighbors, convergence"),
  (28, 5, "E", "Count-to-infinity, BGP choice, traceroute", "link cost changes, local preference, hot potato"),
  (29, 6, "T", "Link services, parity, CRC, shared channel", "error detection, ALOHA, CSMA/CD, collision, token"),
  (30, 6, "T", "MAC, ARP, Ethernet, switch, VLAN", "IP to MAC, frame, self-learning, flood, trunk"),
  (31, 6, "E", "CRC, parity, ALOHA, backoff", "generator G, remainder R, probability p, bit times"),
  (32, 6, "E", "ARP across a router, switch table, VLAN", "which MAC address, which ports, Web request"),
)

// Exercise number -> guide section (section IDs remain stable as pages are added).
#let ex-section = (
  "1.1": 3, "1.2": 3, "1.3": 3, "1.4": 3,
  "2.1": 6, "2.2": 6, "2.3": 6, "2.4": 7, "2.5": 7, "2.6": 7, "2.7": 7,
  "3.1": 12, "3.2": 12, "3.3": 13, "3.4": 13, "3.5": 14, "3.6": 14, "3.7": 15, "3.8": 15, "3.9": 15, "3.10": 15, "3.11": 16, "3.12": 16, "3.13": 16,
  "4.1": 20, "4.2": 20, "4.3": 20, "4.4": 20, "4.5": 21, "4.6": 21, "4.7": 22, "4.8": 22, "4.9": 22, "4.10": 23, "4.11": 23, "4.12": 23, "4.13": 23,
  "5.1": 26, "5.2": 26, "5.3": 27, "5.4": 28, "5.5": 28, "5.6": 28, "5.7": 28,
  "6.1": 31, "6.2": 31, "6.3": 31, "6.4": 31, "6.5": 31, "6.6": 32, "6.7": 32, "6.8": 32, "6.9": 32,
)

#let tab(cols, size: .945em, pad: 3.8pt, al: left + horizon, ..cells) = block(above: 6pt, below: 7pt, breakable: false, {
  set text(size)
  set par(leading: .48em, spacing: 5pt)
  table(columns: cols, align: al, inset: (x: 5pt, y: pad),
    stroke: (_, y) => (bottom: if y == 0 { .9pt + blue } else { .4pt + luma(185) }),
    fill: (_, y) => if y == 0 { pale }, ..cells)
})

// Section IDs with a continuation, and the first exercise on that continuation.
#let continuations = (
  (2, none), (3, "1.2"), (6, "2.3"), (7, "2.6"), (11, none),
  (15, "3.9"), (16, "3.12"), (22, "4.9"), (23, "4.11"), (29, none), (31, "6.4"),
)
#let guide-page(n, continued: false) = n + continuations.filter(x => x.first() < n).len() + if continued { 1 } else { 0 }
#let guide-section(page) = range(2, 33).rev().find(n => guide-page(n) <= page)
#let guide-page-count = guide-page(32)
#let exercise-page(id) = {
  let n = ex-section.at(id)
  let first = continuations.find(x => x.first() == n)
  let ids = ex-section.keys()
  guide-page(n, continued: first != none and first.last() != none and ids.position(x => x == id) >= ids.position(x => x == first.last()))
}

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
