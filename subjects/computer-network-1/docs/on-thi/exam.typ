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
  (3, 1, "E", "Delay, throughput and link sharing", "packet timing, bottleneck, circuit capacity"),
  (4, 2, "T", "HTTP, cookies, Web cache and email", "status codes, cookies, Conditional GET, SMTP"),
  (5, 2, "T", "DNS, file distribution and ports", "NS, CNAME, P2P, protocol and port"),
  (6, 2, "E", "Count HTTP connections and RTTs", "HTML objects, parallel requests, DNS delay"),
  (7, 2, "E", "Iterated DNS and Web caching", "DNS messages, cache hit rate, access link"),
  (8, 2, "E", "File distribution and HTTP short answers", "client–server, P2P, stateless, HTTP/2"),
  (9, 3, "T", "TCP and UDP, sockets, headers, checksum", "compare TCP and UDP, 4-tuple, checksums"),
  (10, 3, "T", "Reliable transfer, GBN and Selective Repeat", "rdt, ACK, timer, pipelining, window N"),
  (11, 3, "T", "TCP sequences, ACKs and handshake", "missing bytes, duplicate ACK, SYN, FIN"),
  (12, 3, "T", "TCP timeout, flow and congestion control", "EstimatedRTT, rwnd, cwnd, ssthresh"),
  (13, 3, "E", "TCP segment timing and loss", "Seq/ACK, ports, lost ACK, timing diagram"),
  (14, 3, "E", "Go-Back-N and Internet checksum", "sender window N = 4, lost packet, end-around carry"),
  (15, 3, "E", "Selective Repeat and sender utilization", "buffered packets, retransmission, stop-and-wait"),
  (16, 3, "E", "TCP sequencing, handshake and flow control", "out-of-order data, SYN, FIN, rwnd"),
  (17, 3, "E", "TCP bursts and loss recovery", "lost A5, last ACK, repeated ACKs"),
  (18, 3, "E", "TCP Reno graph and timeout", "round, ssthresh, SampleRTT, DevRTT"),
  (19, 4, "T", "Router, queues, scheduling and longest prefix", "forwarding, routing, HOL blocking, WFQ"),
  (20, 4, "T", "IPv4 addresses, masks and subnets", "prefix, mask, usable hosts, VLSM, CIDR"),
  (21, 4, "T", "DHCP, NAT, IPv6 and fragmentation", "lease, discover, private address, MTU"),
  (22, 4, "E", "Find subnets and divide link capacity", "network, broadcast, usable hosts, WFQ"),
  (23, 4, "E", "IP planning with VLSM and WAN links", "A has 500 hosts, city branches, topology"),
  (24, 4, "E", "Equal subnets, longest prefix and aggregation", "prefix, interface, one route"),
  (25, 4, "E", "Fragmentation, NAT and IPv6 tunnels", "MTU, fragment offset, address translation"),
  (26, 5, "T", "Link state and distance vector", "Dijkstra, Bellman-Ford, LS vs DV, oscillation"),
  (27, 5, "T", "AS, OSPF, RIP, BGP and ICMP", "intra-AS, inter-AS, BGP policy, traceroute"),
  (28, 5, "E", "Dijkstra and the forwarding table", "least-cost path, predecessor, next hop"),
  (29, 5, "E", "Distance vector, round by round", "synchronous updates, convergence"),
  (30, 5, "E", "Count-to-infinity, BGP and traceroute", "Bellman-Ford, hot potato, link cost changes"),
  (31, 6, "T", "Link services, error detection, ARP and switches", "parity, CRC, MAC, switch learning, flooding"),
  (32, 6, "T", "Shared media, Ethernet and VLANs", "ALOHA, collision, CSMA/CD, 802.1Q"),
  (33, 6, "E", "Error detection, ALOHA and switch learning", "CRC, parity, probability, forwarding table"),
  (34, 6, "E", "CSMA/CD, ARP, VLANs and Web startup", "backoff, MAC addresses, trunk, DHCP, DNS"),
)

// Exercise number -> printed guide page.
#let exercise-pages = (
  "1.1": 3, "1.2": 3, "1.3": 3, "1.4": 3,
  "2.1": 6, "2.2": 6, "2.3": 7, "2.4": 7, "2.5": 7, "2.6": 8, "2.7": 8,
  "3.1": 13, "3.2": 13, "3.3": 16, "3.4": 17, "3.5": 17, "3.6": 16, "3.7": 14, "3.8": 15, "3.9": 15, "3.10": 14, "3.11": 18, "3.12": 18, "3.13": 16,
  "4.1": 22, "4.2": 22, "4.3": 22, "4.4": 22, "4.5": 23, "4.6": 23, "4.7": 24, "4.8": 24, "4.9": 24, "4.10": 25, "4.11": 25, "4.12": 25, "4.13": 22,
  "5.1": 28, "5.2": 28, "5.3": 29, "5.4": 30, "5.5": 30, "5.6": 30, "5.7": 30,
  "6.1": 33, "6.2": 33, "6.3": 33, "6.4": 33, "6.5": 34, "6.6": 34, "6.7": 33, "6.8": 34, "6.9": 34,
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
