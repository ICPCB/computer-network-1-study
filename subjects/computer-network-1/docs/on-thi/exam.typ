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
  (2, 1, "T", "Layers, delays, bytes and security", "protocol, encapsulation, delay, kB, switching"),
  (3, 1, "E", "Packet timing and total delay", "store-and-forward, propagation, how long"),
  (4, 1, "E", "Shared throughput and circuit capacity", "bottleneck, packet switching, active users"),
  (5, 2, "T", "HTTP, cookies, Web cache and email", "status codes, cookies, Conditional GET, SMTP"),
  (6, 2, "T", "DNS, file distribution and ports", "NS, CNAME, P2P, protocol and port"),
  (7, 2, "E", "Count HTTP connections and RTTs", "HTML objects, parallel requests, DNS delay"),
  (8, 2, "E", "Iterated DNS and Web caching", "DNS messages, cache hit rate, access link"),
  (9, 2, "E", "File distribution and HTTP short answers", "client–server, P2P, stateless, HTTP/2"),
  (10, 3, "T", "TCP and UDP, sockets, headers, checksum", "compare TCP and UDP, 4-tuple, checksums"),
  (11, 3, "T", "Reliable transfer, GBN and Selective Repeat", "rdt, ACK, timer, pipelining, window N"),
  (12, 3, "T", "TCP sequences, ACKs and handshake", "missing bytes, duplicate ACK, SYN, FIN"),
  (13, 3, "T", "TCP timeout, flow and congestion control", "EstimatedRTT, rwnd, cwnd, ssthresh"),
  (14, 3, "E", "TCP segment timing and loss", "Seq/ACK, ports, lost ACK, timing diagram"),
  (15, 3, "E", "Go-Back-N and Internet checksum", "sender window N = 4, lost packet, end-around carry"),
  (16, 3, "E", "Selective Repeat and sender utilization", "buffered packets, retransmission, stop-and-wait"),
  (17, 3, "E", "TCP sequencing, handshake and flow control", "out-of-order data, SYN, FIN, rwnd"),
  (18, 3, "E", "TCP bursts and loss recovery", "lost A5, last ACK, repeated ACKs"),
  (19, 3, "E", "TCP Reno graph and timeout", "round, ssthresh, SampleRTT, DevRTT"),
  (20, 4, "T", "Router, queues, scheduling and longest prefix", "forwarding, routing, HOL blocking, WFQ"),
  (21, 4, "T", "IPv4 addresses, masks and subnets", "prefix, mask, usable hosts, VLSM, CIDR"),
  (22, 4, "T", "DHCP, NAT, IPv6 and fragmentation", "lease, discover, private address, MTU"),
  (23, 4, "E", "Find subnets and divide link capacity", "network, broadcast, usable hosts, WFQ"),
  (24, 4, "E", "IP planning with VLSM and WAN links", "A has 500 hosts, city branches, topology"),
  (25, 4, "E", "Equal subnets, longest prefix and aggregation", "prefix, interface, one route"),
  (26, 4, "E", "Fragmentation, NAT and IPv6 tunnels", "MTU, fragment offset, address translation"),
  (27, 5, "T", "Link state and distance vector", "Dijkstra, Bellman-Ford, LS vs DV, oscillation"),
  (28, 5, "T", "AS, OSPF, RIP, BGP and ICMP", "intra-AS, inter-AS, BGP policy, traceroute"),
  (29, 5, "E", "Dijkstra and the forwarding table", "least-cost path, predecessor, next hop"),
  (30, 5, "E", "Distance vector, round by round", "synchronous updates, convergence"),
  (31, 5, "E", "Count-to-infinity, BGP and traceroute", "Bellman-Ford, hot potato, link cost changes"),
  (32, 6, "T", "Link services, error detection, ARP and switches", "parity, CRC, MAC, switch learning, flooding"),
  (33, 6, "T", "Shared media, Ethernet and VLANs", "ALOHA, collision, CSMA/CD, 802.1Q"),
  (34, 6, "E", "CRC and parity", "generator G, remainder R, XOR, column parity"),
  (35, 6, "E", "ALOHA, CSMA/CD and VLANs", "probability, backoff, bit times, broadcast, trunk"),
  (36, 6, "E", "ARP, switch learning and Web startup", "MAC addresses, switch table, DHCP, DNS"),
)

// Exercise number -> printed guide page.
#let exercise-pages = (
  "1.1": 3, "1.2": 3, "1.3": 4, "1.4": 4,
  "2.1": 7, "2.2": 7, "2.3": 8, "2.4": 8, "2.5": 8, "2.6": 9, "2.7": 9,
  "3.1": 14, "3.2": 14, "3.3": 17, "3.4": 18, "3.5": 18, "3.6": 17, "3.7": 15, "3.8": 16, "3.9": 16, "3.10": 15, "3.11": 19, "3.12": 19, "3.13": 17,
  "4.1": 23, "4.2": 23, "4.3": 23, "4.4": 23, "4.5": 24, "4.6": 24, "4.7": 25, "4.8": 25, "4.9": 25, "4.10": 26, "4.11": 26, "4.12": 26, "4.13": 23,
  "5.1": 29, "5.2": 29, "5.3": 30, "5.4": 31, "5.5": 31, "5.6": 31, "5.7": 31,
  "6.1": 34, "6.2": 34, "6.3": 34, "6.4": 35, "6.5": 35, "6.6": 36, "6.7": 36, "6.8": 35, "6.9": 36,
)

#let tab(cols, size: .945em, pad: 2.45pt, al: left + horizon, ..cells) = block(above: 4pt, below: 4pt, breakable: false, {
  set text(size)
  set par(leading: .5em, spacing: 3.5pt)
  table(columns: cols, align: al, inset: (x: 5pt, y: pad),
    stroke: (_, y) => (bottom: if y == 0 { .9pt + blue } else { .4pt + luma(185) }),
    fill: (_, y) => if y == 0 { pale } else if calc.even(y) { luma(248) }, ..cells)
})

#let guide-page-count = plan.len() + 1
#let exercise-page(id) = exercise-pages.at(id)

// network drawing: nodes (x, y, name), edges (from, to, label)
#let net(nodes, edges, h, w: 100%, nw: 26pt) = block(width: w, height: h, above: 5pt, below: 5pt, breakable: false, {
  for (i, j, v) in edges {
    let (x, y, _) = nodes.at(i)
    let (a, b, _) = nodes.at(j)
    place(line(start: (x * 1pt, y * 1pt), end: (a * 1pt, b * 1pt), stroke: 1.1pt + ink))
    if v != "" { place(dx: (x + a) / 2 * 1pt - 12pt, dy: (y + b) / 2 * 1pt - 7pt, box(width: 24pt, align(center, box(fill: white, inset: 2pt, text(9.5pt, weight: "bold", v))))) }
  }
  for (x, y, v) in nodes {
    place(dx: x * 1pt - nw / 2, dy: y * 1pt - 9.5pt, box(width: nw, height: 19pt, radius: 4pt, fill: luma(244), stroke: .8pt + ink, align(center + horizon, text(9.5pt, weight: "bold", v))))
  }
})
