#import "exam.typ": *
#set document(title: "Computer Network 1: Exam Guide")
#set text(font: "Arial", size: 11pt, fill: ink, lang: "en")
#set par(leading: .55em, spacing: 3.8pt)
#set list(indent: 2pt, body-indent: 5pt, spacing: 5pt)
#show math.equation: set text(font: "New Computer Modern Math", size: 12pt)

#let info(n) = plan.find(r => r.at(0) == n)
#let tabmark(c, on: true) = box(width: 25pt, height: 92pt, fill: if on { blue } else { pale }, align(center + horizon, text(15pt, weight: "bold", fill: if on { white } else { blue }, str(c))))
#set page(width: 595.28pt, height: if "draft" in sys.inputs { 1600pt } else { 841.89pt }, margin: (x: 36pt, top: 20pt, bottom: 27pt),
  background: context {
    let n = here().page()
    let side = if calc.odd(n) { right } else { left }
    let dx = if side == right { -6pt } else { 6pt }
    if n == 1 { for c in range(1, 7) { place(top + side, dx: dx, dy: 112pt + (c - 1) * 104pt, tabmark(c)) } } else {
      let c = info(n).at(1)
      place(top + side, dx: dx, dy: 112pt + (c - 1) * 104pt, tabmark(c))
    }
  },
  footer: context {
    let n = here().page()
    set text(8.8pt, fill: grey)
    if n > 1 { grid(columns: (1fr, auto, 1fr), link(<contents>)[← Contents, page 1], [Chapter #info(n).at(1) · #chapters.at(info(n).at(1) - 1)], align(right)[Exam Guide · #n / #guide-page-count]) }
  })

// ---------- page building blocks ----------
#let draft = "draft" in sys.inputs
#let first = state("first", true)
// shares the free space of a page between its sections
#let spread = context {
  if first.get() { first.update(false) }
  else if not draft { v(1fr) }
}
#let dense-text(body) = { set text(10.5pt); body }
#let pg(n, dense: false, body) = {
  let page = n
  pagebreak()
  first.update(true)
  context assert.eq(here().page(), page, message: "guide page " + str(page) + " moved")
  let (_, c, kind, title, _) = info(n)
  [#block(width: 100%, below: 7pt, inset: (bottom: 4pt), stroke: (bottom: 1.4pt + blue), grid(columns: (1fr, auto), align: (left + bottom, right + bottom), gutter: 8pt,
    [#box(inset: (x: 6pt, y: 3pt), fill: if kind == "E" { blue } else { white }, stroke: 1pt + blue, text(9.2pt, weight: "bold", fill: if kind == "E" { white } else { blue }, if kind == "E" { "EXERCISES" } else if kind == "M" { "MIXED" } else { "THEORY" }))
      #h(5pt) #text(9.6pt, fill: grey)[Chapter #c · #chapters.at(c - 1)] #v(2pt) #text(17pt, weight: "bold", title)],
    text(25pt, weight: "bold", fill: blue, str(page)))) #label("p" + str(n))]
  if dense { dense-text(body) } else { body }
  context assert.eq(here().page(), page, message: "guide page " + str(page) + " is too long")
  if not draft { v(1.5fr) }
}
#let hd(t, ref: none) = spread + block(width: 100%, above: 5pt, below: 4pt, sticky: true, grid(columns: (1fr, auto), align: bottom, text(12.4pt, weight: "bold", fill: blue, t), if ref != none { text(8.8pt, fill: grey)[Slide #ref] }))
#let bx(name, col, x, fill: none, stroke: none) = block(width: 100%, above: 3pt, below: 3pt, breakable: false, inset: (x: 7pt, y: 3.5pt), fill: fill, stroke: stroke, [#text(9pt, weight: "bold", fill: col, name) #h(4pt) #x])
#let say(q, x) = bx("WRITE THIS", blue, [*#q* #x], fill: pale)
#let trap(x) = bx("WATCH OUT", amber, x, stroke: (left: 2.6pt + amber))
#let ans(x) = bx("ANSWER", blue, x, stroke: 1.1pt + blue)
#let vary(x) = bx("NEW NUMBERS", grey, x, stroke: (left: 2.6pt + luma(170)))
#let figure-credit(body) = block(above: 4pt, below: 5pt, text(9.2pt, fill: grey, body))
#let slide-figure(file, slide, width: 100%) = block(above: 5pt, below: 5pt, breakable: false)[
  #align(center, image("figures/" + file, width: width))
  #figure-credit([Original diagram, cropped for print: #link("https://gaia.cs.umass.edu/kurose_ross/ppt.php")[Kurose & Ross, 8e slide #slide]; © 1996–2025 J. F. Kurose and K. W. Ross.])
]
#let ex(id, title, src: none, kind: "Adapted", grouped: false, narrow: false, q) = {
  context assert.eq(here().page(), exercise-page(id), message: "exercise " + id + " moved")
  if not grouped { spread }
  let number = text(12pt, weight: "bold", fill: white, id)
  let heading = text(11.6pt, weight: "bold", fill: white, title)
  let source = text(8.8pt, fill: white, kind + if src == none { "" } else { " · " + src })
  let banner = if narrow {
    grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 2pt, number, heading, [], source)
  } else { grid(columns: (auto, 1fr, auto), gutter: 8pt, align: horizon, number, heading, source) }
  [#block(width: 100%, above: 5pt, below: 0pt, sticky: true, fill: blue, inset: (x: 7pt, y: 3.4pt), banner) #label("ex" + id)]
  block(width: 100%, above: 0pt, below: 4pt, sticky: true, fill: luma(243), inset: (x: 7pt, y: 4.5pt), [*Question.* #q])
}
#let step-math(clue, eq) = grid(columns: (142pt, 1fr), gutter: 8pt, align: top, clue, work(eq))
#let steps(start: 1, ..s) = block(above: 4pt, below: 4pt, grid(columns: (15pt, 1fr), align: top, row-gutter: 3pt, ..s.pos().enumerate(start: start).map(((i, x)) => (text(weight: "bold", fill: blue, str(i) + "."), x)).flatten()))
#let see(id) = link(label("ex" + id))[Ex #id, p. #exercise-page(id)]

// time diagram: arrows (y1, y2, "r" | "l", label, position 0-1, arrives?)
#let tl(h, arrows, left, right, xa: 168, xb: 350) = block(width: 100%, height: h * 1pt, above: 6pt, below: 6pt, breakable: false, {
  for (x, n) in ((xa, "Host A"), (xb, "Host B")) {
    place(dx: x * 1pt - 25pt, dy: 0pt, box(width: 50pt, align(center, strong(n))))
    place(line(start: (x * 1pt, 13pt), end: (x * 1pt, h * 1pt), stroke: 1.1pt))
  }
  for (y1, y2, d, t, f, ok) in arrows {
    let (a, b) = if d == "r" { (xa, xb) } else { (xb, xa) }
    let (e, g) = if ok { (b, y2) } else { (a + (b - a) * .45, y1 + (y2 - y1) * .45) }
    place(line(start: (a * 1pt, y1 * 1pt), end: (e * 1pt, g * 1pt), stroke: 1.1pt + blue))
    if ok {
      let s = if d == "r" { -1 } else { 1 }
      place(polygon(fill: blue, (e * 1pt, g * 1pt), ((e + s * 7) * 1pt, (g - 4) * 1pt), ((e + s * 7) * 1pt, (g + 2) * 1pt)))
    } else { place(dx: e * 1pt - 5pt, dy: g * 1pt - 6pt, text(12pt, weight: "bold", fill: amber)[✕]) }
    let mx = a + (b - a) * f
    let my = y1 + (y2 - y1) * f
    place(dx: mx * 1pt - 60pt, dy: my * 1pt - 6pt, box(width: 120pt, align(center, box(fill: white, inset: (x: 3pt, y: 1.5pt), text(9.2pt, t)))))
  }
  for (y, t) in left { place(dx: 0pt, dy: y * 1pt - 5pt, box(width: xa * 1pt - 8pt, align(std.right, text(9.2pt, t)))) }
  for (y, t) in right { place(dx: xb * 1pt + 8pt, dy: y * 1pt - 5pt, box(width: 155pt, text(9.2pt, t))) }
})

// ---------- page 1: contents ----------
#block(below: 5pt)[#text(22pt, weight: "bold")[Computer Network 1] #h(6pt) #text(14pt, fill: blue, weight: "bold")[Exam Guide] #h(1fr) #text(9.6pt, fill: grey)[90 minutes · open book, printed] #h(8pt) <contents>]
#block(above: 12pt, below: 6pt, width: 100% - 8pt, text(10pt)[*How to find a page.* Find your key word in the right column, then turn to that page. The numbers on the page edge are chapters. *T* = theory; *E* = worked exercises. *Course* = source-matched data in our own words; *Adapted* = changed inputs or tasks; *Practice* = self-authored. These are practice materials, not authenticated exam papers. Exercise 3.4 is the fourth exercise of Chapter 3. *Slide 3-45* means Chapter 3 slides, PDF page 45 (3c = Congestion Control, 4a = Data Plane, 4b = IP addressing).])
#for (c, name) in chapters.enumerate(start: 1) {
  block(width: 100% - 8pt, above: 5pt, below: 1pt, inset: (x: 5pt, y: 2.8pt), fill: blue, text(10.2pt, weight: "bold", fill: white)[Chapter #c · #name])
  for (n, _, kind, title, words) in plan.filter(r => r.at(1) == c) {
    link(label("p" + str(n)), block(width: 100% - 8pt, above: 0pt, below: 0pt, inset: (x: 5pt, y: 3.3pt), stroke: (bottom: .35pt + luma(200)), grid(columns: (24pt, 14pt, 218pt, 1fr), gutter: 4pt, align: horizon,
      text(11.4pt, weight: "bold", fill: blue, str(n)), text(9.2pt, weight: "bold", fill: if kind == "E" { blue } else { grey }, kind), text(10pt, weight: "bold", title), text(9pt, words))))
  }
}

// ---------- chapter 1 ----------

#pg(2)[
#hd("Internet protocol stack and encapsulation", ref: "1-37 to 1-40")
#tab((.85fr, 2.15fr, .8fr, 1.1fr, 1.35fr), [*Layer*], [*What it does*], [*Data unit*], [*Address*], [*Examples*],
[Application], [supporting network applications], [*message*], [name, URL], [HTTP, SMTP, IMAP, DNS],
[Transport], [*process-process* data transfer], [*segment*], [port number], [TCP, UDP],
[Network], [routing of datagrams from source to destination], [*datagram*], [IP address], [IP, routing protocols],
[Link], [data transfer between *neighboring* network elements], [*frame*], [MAC address], [Ethernet, WiFi],
[Physical], [bits “on the wire”], [bits], [none], [cable, radio])
*Encapsulation:* each layer adds its own header to the data from the layer above. A switch reads up to the link layer. A router reads up to the network layer. Only hosts run the transport and application layers.
#say("What is a protocol?")[A protocol defines the *format* and *order* of messages sent and received among network entities, and the *actions taken* on message transmission and receipt. #text(8.6pt, fill: grey)[Slide 1-6]]

#hd("Packet switching and circuit switching", ref: "1-16 to 1-19")
#tab((1fr, 2.1fr, 2.1fr), [], [*Packet switching*], [*Circuit switching*],
[Resources], [shared, used on demand], [reserved for each call (FDM or TDM)],
[Good for], [bursty data; more users; no call setup], [guaranteed performance],
[Problem], [queueing delay and packet loss], [a circuit is idle if its user is silent])
*Store-and-forward:* the entire packet must arrive at a router before it can be transmitted on the next link.

#hd("Four sources of packet delay", ref: "1-25 to 1-27")
#work($d_"nodal" &= d_"proc" + d_"queue" + d_"trans" + d_"prop" \ d_"trans" &= L/R \ d_"prop" &= d/s$)
#tab((1fr, 2.6fr, 1.9fr), [*Delay*], [*Meaning*], [*It depends on*],
[Processing], [check bit errors, determine output link], [router (usually very small)],
[Queueing], [wait at the output link for transmission], [traffic intensity #work($frac(L a, R)$)],
[Transmission], [push all $L$ bits into the link], [packet length $L$, link rate $R$],
[Propagation], [one bit travels along the link], [distance $d$, speed #work($s &approx 2 times 10^8 thin "m/s"$)])
*Traffic intensity* #work($frac(L a, R)$) (a = packets/s): near 0, small delay; near 1, large delay; above 1, the queue grows without limit. *Packet loss:* a packet arrives at a full buffer. *Throughput* = rate (bits/s) from sender to receiver = rate of the *bottleneck link*.

#hd("Byte, bit and rate conversion")
#tab((.8fr, 1.15fr, 1.15fr, .8fr, 1.75fr, 1.45fr), [*Decimal*], [*Bytes*], [*Bits*], [*Binary*], [*Bytes*], [*Rate and time*],
[1 kB], [#work($10^3 thin "B"$)], [#work($8 times 10^3 thin "b"$)], [1 KiB], [#work($2^10 &= "1,024" thin "B"$)], [#work($1 thin "Mb/s" &= 10^6 thin "b/s"$)],
[1 MB], [#work($10^6 thin "B"$)], [#work($8 times 10^6 thin "b"$)], [1 MiB], [#work($2^20 &= "1,048,576" thin "B"$)], [#work($1 thin "MB/s" &= 8 thin "Mb/s"$)],
[1 GB], [#work($10^9 thin "B"$)], [#work($8 times 10^9 thin "b"$)], [1 GiB], [#work($2^30 \ &= "1,073,741,824" thin "B"$)], [#work($1 thin "s" &= 10^3 thin "ms" \ &= 10^6 thin "µs"$)])
#trap[File sizes are usually in bytes (B). Link rates are in bits (b). Multiply bytes by 8 before you divide by $R$.]

#hd("Security words", ref: "1-32 to 1-34")
#tab((1.15fr, 2.3fr, 1.1fr, 1.6fr), [*Attack*], [*Meaning*], [*Defense*], [*Meaning*],
[packet sniffing], [read all packets on a shared medium], [confidentiality], [encryption],
[IP spoofing], [send packets with a false source address], [authentication], [prove who you are],
[denial of service (DoS)], [false traffic makes a resource unavailable], [firewall], [filter incoming packets])
]

#pg(3)[
#let step-math(clue, eq) = [#clue #work(eq)]
#grid(columns: (1.32fr, 1fr), gutter: 14pt, align: top, [
#ex("1.1", "Two packets cross one router", src: "1-16", grouped: true)[At time zero, A starts sending two 1,000-byte packets back to back to B via store-and-forward router R. The A–R link runs at 8 Mb/s; R–B runs at 4 Mb/s. Ignore processing and propagation. (a) When does B receive the last bit of packet 2? (b) How long does packet 2 wait at R?]
#steps([#step-math([Change bytes to bits:], $L &= 1000 times 8 \ &= 8000 thin "bits"$)],
[Transmission time on each link: #work($t_1 &= 8000 / (8 times 10^6) \ &= 1 thin "ms" \ t_2 &= 8000 / (4 times 10^6) \ &= 2 thin "ms"$)],
[Draw a time table. R sends a packet only after it has the whole packet *and* the link is free.])
#let c1 = rgb("#cfe0f5")
#let c2 = rgb("#d9d9d9")
#block(above: 3pt, below: 6pt, grid(columns: (70pt, 1fr, 1fr, 1fr, 1fr, 1fr), gutter: 2pt, ..("Time (ms)", "0–1", "1–2", "2–3", "3–4", "4–5", "Link A–R", "P1", "P2", "", "", "", "Link R–B", "", "P1", "P1", "P2", "P2").map(s => block(width: 100%, inset: 4.5pt, fill: if s == "P1" { c1 } else if s == "P2" { c2 } else { luma(247) }, align(center, text(9.6pt, weight: if s.starts-with("P") { "bold" } else { "regular" }, s + " "))))))
#ans[Packet 2 reaches R at 2 ms and waits 1 ms. It reaches B at *5 ms*. The 4 Mb/s link is the bottleneck.]
#vary[For $P$ equal packets over $K$ links with the *same* rate: #work($"total time" &= frac((K + P - 1) L, R) + "all propagation delays"$) Example: 3 packets, 2 links, #work($L/R &= 4 thin "ms"$) gives #work($4 times 4 &= 16 thin "ms"$)]
#v(8pt, weak: true)
#ex("1.4", "How many users can share the link?", kind: "Course", src: "Ch. 1 PDF p. 19", grouped: true)[A 1 Gb/s link serves users needing 100 Mb/s each when active. Each is active independently 10% of the time. (a) How many reserved circuits fit? (b) For 35 packet-switching users, when is the link overloaded, and why can it still serve more than the circuit limit?]
#ans[Circuit switching reserves a circuit even when a user is silent. #work($1000 / 100 &= 10 thin "users"$) With packet switching, overload requires at least 11 of the 35 users to be active together. #work($X ~ "Binomial"(35, 0.1) \ P(X >= 11) &= sum_(k=11)^35 binom(35,k) 0.1^k 0.9^(35-k) \ &approx 0.000424$)]
], [
#ex("1.2", "Total delay on one link", src: "1-26", grouped: true)[A 1,500-byte packet crosses a 200 km link at 10 Mb/s. Propagation speed is #work($2 times 10^8 thin "m/s"$) Processing takes 0.1 ms and queueing takes 2 ms. Find the total delay (a) at 200 km and (b) when only the distance doubles.]
#steps([#step-math([Transmission:], $d_"trans" &= (1500 times 8) / 10^7 \ &= 1.2 thin "ms"$)],
[#step-math([Propagation:], $d_"prop" &= (200 times 10^3) / (2 times 10^8) \ &= 1 thin "ms"$)],
[#step-math([Add all four:], $0.1 + 2 + 1.2 + 1 &= 4.3 thin "ms"$)])
#ans[Total = *4.3 ms*. With a link twice as long, only propagation doubles: #work($0.1 + 2 + 1.2 + 2 &= 5.3 thin "ms"$)]
#trap[A faster link makes *transmission* shorter. It does not change *propagation*.]
#v(8pt, weak: true)
#ex("1.3", "Throughput on a shared link", src: "1-30", grouped: true)[Ten active transfers share a 60 Mb/s link equally. One transfer uses a 20 Mb/s server access link and a 12 Mb/s client access link. (a) Find its end-to-end throughput. (b) How long does a 15 MB file take at this rate? Use decimal units and ignore overhead.]
#steps([Share of the backbone for one connection: #work($60 / 10 &= 6 thin "Mb/s"$)],
[#work($"Throughput" &= min(R_s, R_c, R/10) \ &= min(20, 12, 6) \ &= 6 thin "Mb/s"$)],
[File size in bits: #work($15 times 8 &= 120 thin "Mb"$) #work($"Time" &= 120 / 6 \ &= 20 thin "s"$)])
#ans[Throughput *6 Mb/s*, time *20 s*. The shared backbone is the bottleneck, so a faster server link does not help.]
])
]

#pg(4)[
#hd("HTTP connections", ref: "2-10 to 2-13")
HTTP uses a *client/server* model over *TCP, port 80*. HTTP is *stateless*: the server maintains no information about past client requests. *RTT* = time for a small packet to travel from client to server and back.
#tab((1.5fr, 1.7fr, 1.15fr, 1.5fr), [*Type (1 HTML + n objects)*], [*What happens*], [*TCP connections*], [*Total RTTs*],
[Non-persistent, one by one], [one object per TCP connection], [#work($1 + n$)], [#work($2(1 + n)$)],
[Non-persistent, k parallel], [k connections at the same time], [#work($1 + n$)], [#work($2 + 2 ceil(n / k)$)],
[Persistent (HTTP/1.1)], [connection stays open], [1], [#work($2 + n$)],
[Persistent with pipelining], [send all requests at once], [1], [#work($2 + 1$) when there are referenced objects])
One object on a new connection: *1 RTT* to open TCP + *1 RTT* for request and response + file transmission time.

#hd("Methods and status codes", ref: "2-14, 2-15")
#tab((.75fr, 2.1fr, .5fr, 1.5fr, 1.7fr), [*Method*], [*Use*], [*Code*], [*Phrase*], [*Meaning*],
[GET], [ask for an object; data can be in the URL], [200], [OK], [object is in this message],
[POST], [send form input in the entity body], [301], [Moved Permanently], [use the new URL],
[HEAD], [ask for headers only], [304], [Not Modified], [cached copy is still good],
[PUT], [upload or replace an object], [400], [Bad Request], [server cannot read it],
[], [], [404], [Not Found], [object is not on this server],
[], [], [505], [HTTP Version Not Supported], [version is not supported])

#hd("Cookies: keep state between requests", ref: "2-17")
Four parts: (1) *Set-cookie* header line in the HTTP *response*, (2) *cookie* header line in the next HTTP *request*, (3) cookie file on the user’s host, managed by the browser, (4) *back-end database* at the Web site.
#say("How does a site remember my cart?")[The site creates a unique ID and stores the cart in its back-end database. The response carries Set-cookie with the ID. Later requests carry the cookie, and the site uses the ID to find the cart.]

#hd("Web cache (proxy server) and Conditional GET", ref: "2-22 to 2-24")
A Web cache acts as a *server* for the browser and as a *client* to the origin server. *Conditional GET:* the cache sends *If-modified-since*. The server answers *304 Not Modified* (no object) or *200 OK* (new object).
#work($"access link utilization" &= ((1 - h) a L)/R \ "average delay" &= h T_"hit" + (1 - h) T_"miss" \ (h = "hit rate")$)

#dense-text[
#hd("HTTP versions and email", ref: "2-25 to 2-31")
#tab((.8fr, 3.6fr), [*Protocol*], [*Key point*],
[HTTP/1.1], [Server responds in order. A small object waits behind a large one: *head-of-line (HOL) blocking*.],
[HTTP/2], [Objects are divided into *frames*; frames are interleaved. One lost TCP segment still stalls all objects.],
[HTTP/3], [Runs over *UDP*. Adds security and error and congestion control for each object.],
[SMTP], [*Pushes* mail from sending server to receiving server. TCP port 25. Persistent connection.],
[IMAP], [Lets the user *read* mail stored on the server. Webmail uses HTTP between browser and server.])
]
]

#pg(5)[
#hd("DNS: Domain Name System", ref: "2-32 to 2-38")
DNS is a *distributed database* implemented in a *hierarchy* of name servers. It translates a *hostname* to an *IP address*. Other services: host aliasing, mail server aliasing, load distribution.
#tab((1.1fr, 2.1fr, 2.1fr), [*DNS server*], [*Job*], [*Reply in an iterated query*],
[Local DNS server], [receives the host’s query; keeps a cache], [the final answer, to the host],
[Root], [contact of last resort], [name of the TLD server],
[Top-level domain (TLD)], [responsible for .com, .org, .edu, .vn], [name of the authoritative server],
[Authoritative], [holds the records of one organization], [the IP address])
#tab((1fr, 2.5fr, 2.1fr), [*Query type*], [*Meaning*], [*Who does the work?*],
[Iterated], [“I don’t know this name, but ask this server.”], [the local DNS server asks each server],
[Recursive], [the contacted server must find the answer], [root and TLD servers: heavy load])
#tab((.7fr, 1.4fr, 2.2fr, 2.1fr), [*Type*], [*Name*], [*Value*], [*Example value*],
[A], [hostname], [IP address], [192.0.2.8],
[NS], [domain], [hostname of the authoritative name server], [dns.example.com],
[CNAME], [alias name], [canonical (real) name], [server1.example.com],
[MX], [domain], [name of the mail server], [mail.example.com])
*DNS caching.* A name server caches each mapping it learns. The entry disappears after its *TTL* (time to live). TLD servers are usually cached in local DNS servers, so root servers are not often visited.
#say("Why not centralize DNS?")[A single point of failure, too much traffic volume, a distant database, and hard maintenance. It does not scale.]

#dense-text[
#hd("Client-server and P2P file distribution", ref: "2-43 to 2-47")
$F$ = file size, $N$ = number of peers, $u_s$ = server upload rate, $u_i$ = upload rate of peer $i$, $d_"min"$ = slowest download rate.
#work($D_"c-s" &>= max((N F)/u_s, F/d_"min") \ D_"P2P" &>= max(F/u_s, F/d_"min", (N F)/(u_s + sum u_i))$)
Client-server time grows linearly with $N$. P2P is *self-scalable*: new peers bring new demand *and* new upload capacity.
#tab((1.15fr, 3.5fr), [*BitTorrent word*], [*Meaning*],
[tracker], [tracks the peers that take part in the torrent],
[chunk], [the file is divided into 256 kb chunks],
[rarest first], [how to choose *which chunk* to request first],
[tit-for-tat], [send chunks to the *four* peers that send to me at the highest rate; check again every 10 s],
[optimistically unchoke], [every 30 s, choose one more peer at random and send to it])
]

#dense-text[
#hd("Which transport protocol and port?", ref: "2-8, 2-10, 2-29")
#tab((1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1.15fr, 1fr), size: .9em, [*HTTP*], [*HTTPS*], [*SMTP*], [*IMAP*], [*DNS*], [*HTTP/3*], [*DHCP*], [*BGP*],
[TCP 80], [TCP 443], [TCP 25], [TCP 143], [UDP 53], [UDP 443], [UDP 67, 68], [TCP 179])
File transfer, email and Web need *no data loss*. Audio, video and games accept some loss but are *time sensitive*.
#trap[An MX record gives a *name*, not an IP address. The local DNS server is not part of the hierarchy (root, TLD, authoritative).]
]
]

#pg(6)[
#ex("2.1", "One HTML file and 5 images", src: "2-11 to 2-13")[One HTML file references five images on the same server. RTT is 40 ms; ignore transmission time and DNS. Images are requested only after the HTML arrives. Find TCP connection count, elapsed RTTs and delay for (a) serial non-persistent, (b) non-persistent with at most three image requests in parallel, (c) persistent without pipelining and (d) persistent with pipelining.]
#steps([Count the objects: #work($1 thin "HTML" + 5 thin "images" &= 6$) The browser must read the HTML first to learn the image URLs.],
[HTML on a new connection: 1 RTT to open TCP and 1 RTT for request and response. #work($1 thin "RTT" + 1 thin "RTT" &= 2 thin "RTTs"$)],
[Add the images with the rule for each type, then multiply by 40 ms.])
#tab((1.9fr, 1.2fr, 2.1fr, 1fr), [*HTTP type*], [*Connections*], [*RTTs*], [*Time*],
[Non-persistent, one by one], [#work($1 + 5 &= 6$)], [#work($2 times 6 &= 12$)], [*480 ms*],
[Non-persistent, 3 parallel], [#work($1 + 5 &= 6$)], [#work($2 + 2 times ceil(5/3) &= 2 + 4 \ &= 6$)], [*240 ms*],
[Persistent, one by one], [*1*], [#work($2 + 5 &= 7$)], [*280 ms*],
[Persistent with pipelining], [*1*], [#work($2 + 1 &= 3$)], [*120 ms*])
#trap[“How many connections?”, “how many RTTs?” and “how long?” are three different questions. If the text says “6 objects *including* the HTML file”, do not add 1 again.]

#ex("2.2", "DNS lookup, then a page with 8 objects", kind: "Practice")[A cold DNS lookup takes three successive RTTs of 10, 20 and 30 ms. Then a client retrieves one HTML file and eight referenced objects, all on one server with RTT 40 ms. Ignore file transmission time. Find total time, including DNS, for serial non-persistent, non-persistent with batches of up to six objects, persistent serial and persistent pipelined HTTP.]
#steps([DNS time: #work($10 + 20 + 30 &= 60 thin "ms"$) Count it once.],
[HTML: #work($2 times 40 &= 80 thin "ms"$) So every case starts with #work($60 + 80 &= 140 thin "ms"$)],
[Add the 8 objects.])
#tab((1.9fr, 2.6fr, 1.6fr), [*HTTP type*], [*8 objects*], [*Total*],
[Non-persistent, one by one], [#work($8 times 2 times 40 &= 640 thin "ms"$)], [#work($140 + 640 &= 780 thin "ms"$)],
[Non-persistent, 6 parallel], [#work($ceil(8/6) &= 2$) groups: #work($2 times 2 times 40 &= 160 thin "ms"$)], [#work($140 + 160 &= 300 thin "ms"$)],
[Persistent, one by one], [#work($8 times 40 &= 320 thin "ms"$)], [#work($140 + 320 &= 460 thin "ms"$)],
[Persistent with pipelining], [#work($1 times 40 &= 40 thin "ms"$)], [#work($140 + 40 &= 180 thin "ms"$)])
#vary[If one object has size $L$ and the link rate $R$ is given, also add #work($L/R$) Example: DNS 20 ms, RTT 50 ms, 600 kb, 20 Mb/s gives #work($20 + 2 times 50 + 30 &= 150 thin "ms"$) If the size is in kB, multiply by 8 first.]
]

#pg(7)[
#ex("2.3", "Iterated DNS query: messages and time", src: "2-37")[All DNS caches are empty. The client asks its local resolver for www.example.com. The resolver uses iterative queries: root, .com TLD, then the authoritative example.com server. RTTs are 2 ms (client–local), 30 ms (local–root), 20 ms (local–TLD) and 15 ms (local–authoritative). (a) List and count the messages. (b) Find total delay. (c) Repeat for mail.example.com while the delegation remains cached but the host record is not.]
#tab((.35fr, 2.4fr, .35fr, 3fr), [], [*Query*], [], [*Reply*],
[1], [host → local DNS server], [8], [local DNS server → host: the IP address],
[2], [local → root], [3], [root → local: “ask the .com TLD server”],
[4], [local → TLD], [5], [TLD → local: “ask the example.com server”],
[6], [local → authoritative], [7], [authoritative → local: the IP address])
#ans[First lookup: *8 messages*. #work($2 + 30 + 20 + 15 &= 67 thin "ms"$) The cached delegation lets the resolver ask the authoritative server directly for mail.example.com: *4 messages*. #work($2 + 15 &= 17 thin "ms"$)]
#say("Why is this query iterated?")[The root server only replies with the next server to contact (message 3). The local DNS server itself sends messages 2, 4 and 6.]

#dense-text[
#ex("2.4", "Two protocols that use caching", kind: "Practice")[Give two application-layer protocols that use caching. For each one, explain *why* caching is used, *where* the cache is, and *how* it works.]
#tab((.65fr, 2.4fr, 2.4fr), [], [*HTTP (Web cache)*], [*DNS*],
[Why], [Reduce response time. Reduce traffic on the access link. Reduce load on the origin server.], [Reduce lookup time. Reduce load on root and TLD servers.],
[Where], [In the browser and in a *proxy server* of the institution or ISP.], [In the *local DNS server* and in the host.],
[How], [If the object is in the cache, return it. If not, get it from the origin server, store it and return it. Check old copies with a *Conditional GET* (If-modified-since → *304 Not Modified*).], [Store each learned name-to-address mapping. Answer later queries from the cache. Delete the entry when its *TTL* ends.])
#trap[Write all three parts (why, where, how) for *both* protocols. A DNS cache stores addresses. It does not store Web pages.]
]

#dense-text[
#ex("2.5", "Access link with a Web cache", src: "2-22 to 2-24")[A cache handles 15 requests/s for 100,000-bit objects. The access link runs at 1.54 Mb/s. With the cache, end-to-end delay is 0.01 s on a hit and 2.01 s on a miss; the hit fraction is 0.4. Find utilization (a) without and (b) with the cache, and (c) mean delay with the cache.]
#steps([Without cache: #work($(15 times 100000) / (1.54 times 10^6) &= 1.50 / 1.54 \ &approx 0.97$) The queueing delay is very large.],
[With cache: only misses use the link. #work($"Miss rate" &= 1 - 0.4 \ &= 0.6$) #work($"Utilization" &= 0.6 times 1.50 / 1.54 \ &approx 0.58$)],
[#work($"Average delay" &= 0.4 times 0.01 + 0.6 times 2.01 \ &= 0.004 + 1.206 \ &= 1.21 thin "s"$)])
#ans[Utilization falls from *0.97* to *0.58*. Average delay is about *1.21 s*. A cache is also cheaper than a faster access link.]
]
]

#pg(8)[
#dense-text[
#ex("2.6", "Client-server or P2P: minimum distribution time", src: "2-44")[Distribute a 1 Gb file (1,000 Mb) from one server uploading at 20 Mb/s. Each peer can download at 5 Mb/s and upload at 1 Mb/s. For both 10 and 100 peers, compute the ideal distribution-time lower bound for (a) client–server and (b) P2P.]
#steps([#step-math([Server sends one copy:], $F/u_s &= 1000/20 \ &= 50 thin "s"$)
#step-math([Slowest peer downloads:], $F/d_"min" &= 1000/5 \ &= 200 thin "s"$)],
[#step-math([Client-server: compare with 200 s.], $N F/u_s$)],
[#step-math([P2P: also compute], $N F / (u_s + N u_i)$)
#step-math([For $N = 10$:], $10000 / (20 + 10) &= 333.3 thin "s"$)
#step-math([For $N = 100$:], $100000 / (20 + 100) &= 833.3 thin "s"$)])
#tab((.6fr, 2fr, 2.6fr), [*N*], [*Client-server*], [*P2P*],
[10], [#work($max(500, 200) &= 500 thin "s"$)], [#work($max(50, 200, 333.3) &= 333.3 thin "s"$)],
[100], [#work($max(5000, 200) &= 5000 thin "s"$)], [#work($max(50, 200, 833.3) &= 833.3 thin "s"$)])
#trap[Take the *largest* value. Do not add the values, because the transfers happen at the same time.]
]

#ex("2.7", "Short answers on HTTP", src: "2-17, 2-25 to 2-27")[(a) HTTP is stateless. Where is the user’s state kept? (b) What does HTTP/2 improve, and what problem is left? (c) Why can live video use UDP?]
#steps([The state is kept in the *back-end database* of the Web site. The cookie only carries an ID in the header lines of requests and responses.],
[HTTP/2 divides objects into frames and interleaves them, so small objects do not wait behind a large one. But it uses one TCP connection, so a lost segment still stalls all objects. HTTP/3 over UDP solves this.],
[Live video is time sensitive and loss tolerant. With UDP it does not wait for a handshake or for retransmissions.])
]

#pg(9)[
#hd("What the transport layer does", ref: "3-2, 3-3")
Transport protocols provide *logical communication between application processes running on different hosts*. The network layer gives communication between *hosts*. The transport layer gives communication between *processes*.

#hd("Compare TCP and UDP", ref: "3-5, 3-13, 3-40")
#tab((1.2fr, 2.2fr, 2.2fr), [], [*TCP*], [*UDP*],
[Connection], [connection-oriented: 3-way handshake], [connectionless: no handshake],
[Delivery], [reliable, in-order byte stream], [“best effort”: can be lost or out of order],
[Flow control], [yes (rwnd)], [no],
[Congestion control], [yes (cwnd)], [no: can send as fast as desired],
[Header], [20 bytes without options], [8 bytes],
[Used by], [HTTP/1.1, HTTP/2, SMTP, IMAP, BGP], [DNS, SNMP, DHCP, streaming, HTTP/3])
Neither protocol guarantees delay or bandwidth.
#say("Compare TCP and UDP.")[TCP is connection-oriented. It gives reliable, in-order delivery, flow control and congestion control. UDP is connectionless. It sends independent segments that can be lost or out of order. Both use port numbers and a checksum.]
#say("Why use UDP?")[No connection establishment, so no extra RTT. No connection state. A small header. No congestion control, so the application can send at the rate it wants.]

#hd("Multiplexing and demultiplexing", ref: "3-6 to 3-12")
*Multiplexing* at the sender: take data from many sockets and add a transport header. *Demultiplexing* at the receiver: use header information to deliver each segment to the correct *socket*.
#tab((.6fr, 2.7fr, 2.6fr), [], [*Socket is identified by*], [*Example: A and C both send to B, port 80*],
[UDP], [destination port number (and destination IP)], [same destination port → *same socket*],
[TCP], [*4-tuple*: source IP, source port, destination IP, destination port], [different source IP → *different sockets*])
#trap[A reply swaps the ports. If A sends 302 → 80, then B answers 80 → 302.]

#hd("Segment headers", ref: "3-16, 3-40")
#let cell(x, s: 1, f: white) = grid.cell(colspan: s, fill: f, inset: 4pt, align: center, text(8.8pt, x))
#grid(columns: (1fr, 1.5fr), gutter: 12pt,
 [*UDP header: 8 bytes* #v(-2pt) #grid(columns: (1fr, 1fr), stroke: .6pt + blue, cell([source port]), cell([dest port]), cell([length (header + data)]), cell([checksum]), cell(s: 2, f: pale)[application data]) #v(1pt) #text(9.2pt)[Each field is 16 bits. Ports: 0 to 65,535.]],
 [*TCP header: 20 bytes + options* #v(-2pt) #grid(columns: (1fr, 1.1fr, 2fr), stroke: .6pt + blue, cell(s: 2)[source port (16)], cell([dest port (16)]), cell(s: 3)[*sequence number* (32)], cell(s: 3)[*acknowledgement number* (32)], cell([head. length]), cell([flags A, R, S, F …]), cell([receive window *rwnd* (16)]), cell(s: 2)[checksum (16)], cell([urgent pointer (16)]), cell(s: 3, f: pale)[options (variable), then application data])])
Flags: *A* = ACK number is valid, *S* = SYN, *F* = FIN, *R* = reset.

#hd("Internet checksum", ref: "3-17, 3-18")
*Sender:* add all 16-bit words. Add each carry back to the result (*wraparound*). Flip all bits. *Receiver:* add all words *and* the checksum. If the result is all ones, no error is detected. Example: #see("3.10").
#trap[The checksum is weak. Two bit flips can cancel each other, so an error may stay hidden.]
]

#pg(10)[
#hd("Reliable data transfer: one new tool for each problem", ref: "3-23 to 3-32")
#tab((.5fr, 1.5fr, 2.5fr, 2.1fr), [*rdt*], [*Channel problem*], [*New tool*], [*Remember*],
[1.0], [none (perfect channel)], [none], [send and receive only],
[2.0], [bit errors in data], [*checksum*, *ACK* and *NAK*, retransmission], [fails if the ACK or NAK is corrupted],
[2.1], [corrupted ACK or NAK], [*sequence number* 0 and 1], [receiver can detect a duplicate],
[2.2], [same as 2.1], [no NAK: ACK the last packet received OK], [duplicate ACK = NAK: resend],
[3.0], [bit errors *and loss*], [*countdown timer*], [no ACK in time: resend])
All rdt protocols are *stop-and-wait*: the sender sends one packet, then waits for the receiver’s response.
#say("Why do we need sequence numbers and a timer?")[Sequence numbers let the receiver detect duplicates, which appear when the sender retransmits after a lost or corrupted ACK. The timer lets the sender recover when a data packet or an ACK is lost.]
*How to read a state diagram (FSM):* start at the current state. Text *above* the line is the event. Text *below* the line is the action. The arrow points to the next state.

#hd("Utilization and pipelining", ref: "3-32 to 3-34")
*Pipelining:* the sender allows multiple “in-flight”, yet-to-be-acknowledged packets. It improves *utilization*. It does not change RTT.
#work($U_"sender" &= (N times L / R)/("RTT" + L / R) \ "stop-and-wait: " N &= 1 \ "maximum value: " U &= 1$)

#hd("Compare Go-Back-N, Selective Repeat and TCP", ref: "3-35 to 3-39")
#tab((1.25fr, 1.85fr, 1.85fr, 1.85fr), [], [*Go-Back-N (GBN)*], [*Selective Repeat (SR)*], [*TCP (slides)*],
[Meaning of ACK $n$], [*cumulative*: all packets up to $n$ are OK], [*individual*: only packet $n$ is OK], [*cumulative*: next byte expected is $n$],
[Out-of-order data], [discard; resend ACK of the last in-order packet], [buffer it and ACK it], [usually buffer it; send a duplicate ACK],
[Timer], [one, for the oldest unACKed packet], [one for each unACKed packet], [one, for the oldest unACKed segment],
[Timeout], [resend packet $n$ and all higher packets in the window], [resend only packet $n$], [resend only the oldest segment],
[Window size, k-bit numbers], [#work($N &<= 2^k - 1$)], [#work($N &<= 2^(k-1)$)], [limited by rwnd and cwnd])
*Sender window:* from base to #work($"base" + N - 1$) Base is the oldest unACKed packet. The window moves only when base is ACKed.
#tab((2.2fr, 2fr, 2fr), [*Event (N = 4, window 2–5)*], [*GBN*], [*SR*],
[ACK 2 arrives], [window 3–6], [window 3–6],
[ACK 3 arrives first, ACK 2 is missing], [window 4–7 (ACK 3 covers 2)], [window stays 2–5; mark 3],
[Packet 2 is lost; 3, 4, 5 arrive], [resend 2, 3, 4, 5], [resend 2 only])
#trap[The window moves when an *ACK reaches the sender*, not when a packet reaches the receiver.]
#say("Why must SR use N ≤ half of the sequence numbers?")[If the window is larger, the receiver cannot tell a retransmitted old packet from a new packet with the same number.]
]

#pg(11)[
#hd("Sequence number and ACK number", ref: "3-41")
#tab((1fr, 3.1fr, 2.2fr), [*Field*], [*Meaning*], [*How to compute*],
[*Seq*], [byte-stream number of the *first byte* in this segment’s data], [#work($"next Seq" &= "Seq" + "data length"$)],
[*ACK*], [number of the *next byte expected* from the other side (cumulative)], [first byte that is still missing])
A segment with Seq $S$ and $L$ data bytes carries the following byte range.
#work($S " to " S + L - 1$)
A and B have two separate number streams.
#tab((1.5fr, 2.7fr, 2.2fr), [*What is sent*], [*Change of the sender’s next Seq*], [*Example (next Seq = 500)*],
[$L$ bytes of new data], [#work($+ L$)], [100 bytes: 500 → 600],
[ACK without data], [no change], [stays 500],
[SYN or FIN], [#work($+ 1$)], [SYN: 500 → 501],
[Retransmission], [no change; use the *old* Seq], [send Seq 500 again])

#hd("What the receiver does", ref: "3-44")
#tab((2.9fr, 3fr), [*Event at the receiver*], [*Action*],
[In-order segment, everything before it is ACKed], [*delayed ACK*: wait up to 500 ms for the next segment, then ACK],
[In-order segment, one other segment waits for an ACK], [immediately send *one cumulative ACK* for both],
[Out-of-order segment: a *gap* is detected], [immediately send a *duplicate ACK* = next expected byte],
[Segment that fills the start of the gap], [immediately send an ACK for all in-order data])

#hd("What the sender does after a loss", ref: "3-43 to 3-45")
#tab((1.35fr, 2.2fr, 2.5fr), [*Event at the sender*], [*Action*], [*Remember*],
[Timeout], [resend the segment that caused the timeout; restart the timer], [only the oldest unACKed segment],
[*3 duplicate ACKs*], [*fast retransmit*: resend the unACKed segment with the smallest Seq], [1 original ACK + 3 more with the same number],
[New ACK], [move SendBase; restart the timer if data is still unACKed], [a later ACK covers an earlier lost ACK])
#say("What does a duplicate ACK mean?")[The receiver got an out-of-order segment, so there is a gap. It repeats the number of the first missing byte. After three duplicate ACKs, the sender retransmits that segment before the timer expires.]

#hd("3-way handshake and closing", ref: "3-49 to 3-53")
#tab((.6fr, 1.7fr, 1.1fr, 1.3fr, 2fr), [*Step*], [*Segment*], [*Seq*], [*ACK number*], [*Meaning*],
[1], [client → server: SYN], [$x$], [none], [client chooses its initial Seq],
[2], [server → client: SYNACK], [$y$], [#work($x + 1$)], [server is live; chooses its own Seq],
[3], [client → server: ACK], [#work($x + 1$)], [#work($y + 1$)], [client is live; can carry data])
*Closing:* each side sends a segment with *FIN* = 1 and the other side ACKs it. An ACK can be combined with a FIN.
#say("Why 3-way and not 2-way?")[Both sides must know that the other side is live and must learn its initial sequence number. With two steps, an old retransmitted request can create a *half-open connection* (no client) or make the server accept duplicate data.]
#trap[Read the question: is 500 the Seq of the *SYN* or of the *first data byte*? After SYN 500, the first data byte is 501. If the first data segment has Seq 500, do not add 1.]
]

#pg(12, dense: true)[
#hd("Timeout value", ref: "3-42, 3-43")
*SampleRTT:* measured time from segment transmission until ACK receipt. Ignore retransmitted segments. Usual values: #work($alpha &= 1/8 \ beta &= 1/4$)
#work($"EstimatedRTT"_"new" &= 7/8 "EstimatedRTT"_"old" + 1/8 "SampleRTT"$)
#work($"DevRTT"_"new" &= 3/4 "DevRTT"_"old" + 1/4 |"SampleRTT" - "EstimatedRTT"_"new"|$)
#work($"TimeoutInterval" &= "EstimatedRTT"_"new" + 4 "DevRTT"_"new"$)
Timeout too short: unnecessary retransmissions. Timeout too long: slow reaction to segment loss.

#hd("Flow control and congestion control", ref: "3-48, 3c-2, 3c-9")
#tab((1fr, 2.9fr, 2.6fr), [], [*Flow control*], [*Congestion control*],
[Protects], [the *receiver’s buffer*], [the *network*],
[Problem], [one sender is too fast for one receiver], [too many sources send too much data too fast],
[Window], [*rwnd*, sent by the receiver in the TCP header], [*cwnd*, computed by the sender],
[Signal], [free buffer space], [timeout or 3 duplicate ACKs])
#work($"rwnd" &= "RcvBuffer" - ("LastByteRcvd" - "LastByteRead")$)
#work($"in flight" &= "LastByteSent" - "LastByteAcked" \ &<= min("cwnd", "rwnd") \ "rate" &approx "cwnd"/"RTT"$)

#hd("TCP congestion control", ref: "3c-10 to 3c-12")
#tab((1.35fr, 2.5fr, 2.5fr), [*Phase*], [*Change of cwnd*], [*When does it end?*],
[*Slow start*], [starts at 1 MSS; +1 MSS per new ACK; *doubles every RTT*], [cwnd ≥ ssthresh, or a loss],
[*Congestion avoidance*], [*+1 MSS every RTT* Per ACK: #work($+frac("MSS" times "MSS", "cwnd")$)], [a loss],
[*Fast recovery* (Reno)], [+1 MSS for each more duplicate ACK], [new ACK: cwnd = ssthresh])
#tab((1.6fr, 1.4fr, 2.4fr, 1.8fr), [*Loss event*], [*ssthresh*], [*Reno*], [*Tahoe*],
[Timeout], [#work($"cwnd"/2$)], [#work($"cwnd" &= 1 thin "MSS"$) Slow start], [#work($"cwnd" &= 1 thin "MSS"$) Slow start],
[3 duplicate ACKs], [#work($"cwnd"/2$)], [#work($"cwnd" &= "ssthresh" + 3 thin "MSS"$) Fast recovery], [#work($"cwnd" &= 1 thin "MSS"$) Slow start])
#block(width: 100%, height: 112pt, above: 8pt, below: 5pt, {
  let pts = (1, 2, 4, 8, 9, 10, 11, 12, 9, 6, 7, 8, 1, 2, 4)
  let X(i) = (45 + 29 * i) * 1pt
  let Y(v) = (98 - v * 6.6) * 1pt
  for v in (1, 4, 6, 8, 12) { place(dx: 18pt, dy: Y(v) - 4pt, box(width: 16pt, align(right, text(8.4pt, str(v))))); place(line(start: (38pt, Y(v)), end: (468pt, Y(v)), stroke: .35pt + luma(200))) }
  place(dx: 0pt, dy: 0pt, text(8.4pt)[cwnd (MSS)])
  for (i, v) in pts.enumerate() { if i > 0 { place(line(start: (X(i - 1), Y(pts.at(i - 1))), end: (X(i), Y(v)), stroke: 1.5pt + blue)) }; place(dx: X(i) - 2pt, dy: Y(v) - 2pt, circle(radius: 2pt, fill: blue)) }
  let note(x, y, t) = place(dx: x * 1pt, dy: y * 1pt, box(fill: white, inset: 1.5pt, text(8.8pt, t)))
  note(84, 72, [slow start]); note(128, 12, [congestion avoidance]); note(262, 3, [3 dup ACKs: 12 → 6 + 3 = 9]); note(288, 62, [new ACK: 6]); note(368, 26, [timeout: 8 → 1])
  place(dx: 400pt, dy: 102pt, text(8.4pt)[time (RTT) →])
})
*AIMD* = additive increase (+1 MSS per RTT), multiplicative decrease (cut in half at loss).
#say("How does Reno react to a loss?")[A timeout means serious congestion, so Reno sets cwnd to 1 MSS and starts slow start. Three duplicate ACKs show that some segments still arrive, so Reno only cuts cwnd to about half and continues with linear growth.]
#say("What is the relation between cwnd and rwnd?")[The sender keeps unACKed data at or below min(cwnd, rwnd). rwnd protects the receiver and cwnd protects the network. The smaller one is the limit. #text(8.6pt, fill: grey)[Homework, slide 3c-13]]
#trap[Use the same unit for both windows. If cwnd is in MSS, change it to bytes before you compare.]
]

#pg(13)[
#ex("3.1", "Two segments back to back; the first ACK is lost", kind: "Practice")[B has received all bytes up to byte 126. A sends two segments back to back with 80 and 40 bytes of data. The first has Seq 127, source port 302, destination port 80. B buffers out-of-order data and sends an ACK for every segment it receives.\
(a) Seq and ports of the second segment? (b) If the first segment arrives first: ACK number and ports of its ACK? (c) If the second segment arrives first: ACK number? (d) Both arrive in order. The first ACK is lost. The second ACK arrives after the first timeout. Draw the timing diagram.]
#steps([Write the byte range of each segment.])
#tab((1.2fr, 1.2fr, .8fr, 1.4fr, 2.1fr), [*Segment*], [*Seq*], [*Data*], [*Bytes*], [*Ports*],
[first], [127], [80 B], [127–206], [302 → 80], [second], [#work($127 + 80 \ &= 207$)], [40 B], [207–246], [302 → 80 (same direction, same ports)])
#block(above: 5pt, below: 6pt, grid(columns: (15pt, 1fr), row-gutter: 5.5pt, text(weight: "bold", fill: blue)[2.], [*(a)* Seq *207*, source port *302*, destination port *80*.],
text(weight: "bold", fill: blue)[3.], [*(b)* Bytes up to 206 are complete, so ACK *207*. The ACK travels from B to A: source port *80*, destination port *302*.],
text(weight: "bold", fill: blue)[4.], [*(c)* Bytes 127–206 are missing, so ACK *127*. B buffers bytes 207–246.],
text(weight: "bold", fill: blue)[5.], [*(d)* Draw each arrow from its send time to its arrival time:]))
#tl(212, (
  (24, 46, "r", [Seq 127, 80 B], .5, true), (60, 82, "r", [Seq 207, 40 B], .4, true),
  (48, 62, "l", [ACK 207], .22, false), (86, 162, "l", [ACK 247], .3, true),
  (130, 152, "r", [Seq 127, 80 B], .62, true), (160, 190, "l", [ACK 247], .4, true)),
  ((24, [send Seq 127, start timer]), (130, [*timeout:* resend only Seq 127]), (162, [ACK 247 covers both segments: do *not* resend Seq 207]), (194, [duplicate ACK: ignore])),
  ((46, [bytes 127–206 OK → ACK 207]), (84, [bytes 207–246 OK → ACK 247]), (152, [duplicate data: discard it, send ACK 247 again])))
#ans[A retransmits only *Seq 127, 80 bytes*. The late ACK 247 is cumulative, so it also covers the lost ACK 207.]
#trap[ACK 247 is sent *before* the timeout but arrives *after* it. Draw one long arrow. Do not draw a retransmission of Seq 207.]
#vary[First byte $S$, lengths $x$ and $y$: second Seq $= S + x$; second arrives first → ACK $S$; all data received → ACK #work($S + x + y$)]

#ex("3.2", "First segment is lost, second arrives", kind: "Course", src: "Exercises.docx Q2")[A sends two consecutive TCP segments to B, with Seq 90 and 110. Before either arrives, B expects byte 90. (a) Find the first segment’s payload size in bytes. (b) If only the second reaches B, give the ACK it returns.]
#steps([The second Seq is the first Seq plus its data length: #work($110 - 90 &= 20$)], [B still waits for byte 90. The gap is bytes 90–109.])
#ans[(a) *20 bytes*. (b) *ACK 90*. After A resends Seq 90 and B has buffered the second segment, the ACK jumps over both segments.]
]

#pg(14)[
#ex("3.7", "Go-Back-N with N = 4; packet 2 is lost", src: "Exercises.docx Q1; Transport p. 36")[Start with a Go-Back-N sender window [0, 1, 2, 3] and a backlogged sender. Only the first transmission of packet 2 is lost. ACKs for 0 and 1 open slots before the first timeout, and later arrivals do not fill the gap. Trace sends, ACK numbers and inclusive sender-window boundaries through the timeout and receipt of ACK 5.]
#figure-credit[Exercises.docx Q1 has a blank timing figure; that course figure is not reproduced. The public 8e solution figure below ends before the last window advances.]
#tab((2.3fr, 2.5fr, 1.6fr), [*Event at the sender*], [*At the receiver*], [*Sender window*],
[send 0, 1, 2 ✕, 3], [0 → ACK 0; 1 → ACK 1; 3 → discard, ACK 1], [[0, 1, 2, 3]],
[ACK 0 arrives → send 4], [4 → discard, ACK 1], [[1, 2, 3, 4]],
[ACK 1 arrives → send 5], [5 → discard, ACK 1], [[2, 3, 4, 5]],
[three more ACK 1 arrive → ignore], [], [[2, 3, 4, 5]],
[*timeout for packet 2* → resend 2, 3, 4, 5], [deliver 2, 3, 4, 5 → ACK 2, 3, 4, 5], [[2, 3, 4, 5]],
[ACK 2 → send 6; ACK 3 → send 7], [], [[3, 4, 5, 6] → [4, 5, 6, 7]],
[ACK 4 → send 8; ACK 5 → send 9], [], [[5, 6, 7, 8] → [6, 7, 8, 9]])
#trap[GBN has no fast retransmit. It ignores duplicate ACKs and waits for the timeout. If ACK 1 is lost but ACK 2 arrives, nothing is resent, because ACK 2 is cumulative.]
#slide-figure("gbn.png", "3-74", width: 79%)

#ex("3.10", "Internet checksum", src: "3-18")[Compute the Internet checksum for `1110 0110 0110 0110` and `1101 0101 0101 0101`. Add the 16-bit words with end-around carry, complement the sum, then state the receiver’s check for an unchanged segment.]
#tab((1.9fr, 2.6fr, 2.3fr), [*Step*], [*Bits*], [*Action*],
[Word 1], [`  1110 0110 0110 0110`], [],
[Word 2], [`  1101 0101 0101 0101`], [add in binary],
[Sum], [`1 1011 1011 1011 1011`], [there is a carry of 1 on the left],
[Wraparound], [`  1011 1011 1011 1100`], [add the carry on the right],
[*Checksum*], [`  0100 0100 0100 0011`], [flip all bits])
#ans[*0100 0100 0100 0011*. At the receiver, word 1 + word 2 + checksum = all ones, so no error is detected.]


]

#pg(15)[
#ex("3.8", "The same loss with Selective Repeat", src: "Transport p. 38; KR8 slide 3-78")[Selective Repeat starts with both windows [0, 1, 2, 3]. Only the first transmission of packet 2 is lost; ACKs for 0 and 1 allow 4 and 5 to be sent. ACKs for 3, 4 and 5 reach the sender before the ACK for retransmitted packet 2. (a) Which packets are buffered? (b) Which are retransmitted? (c) What is the sender window after ACK 2?]
#steps([Packets 3, 4 and 5 arrive out of order. The receiver *buffers* them and sends ACK 3, ACK 4, ACK 5.],
[The sender marks 3, 4 and 5 as received. The window stays [2, 3, 4, 5], because base 2 has no ACK.],
[Timeout for packet 2: resend *only packet 2*. The receiver delivers 2, 3, 4, 5 and sends ACK 2.])
#ans[When ACK 2 arrives, the window moves from [2, 3, 4, 5] directly to *[6, 7, 8, 9]*.]
#slide-figure("sr.png", "3-78", width: 79%)

#ex("3.9", "Utilization of stop-and-wait and pipelining", src: "3-33, 3-34")[A lossless 1 Gb/s link has RTT 30 ms and 8,000-bit packets. Ignore ACK serialization. Find utilization (a) for stop-and-wait and (b) for a window of three packets. (c) What smallest integer window yields at least 80% utilization?]
#steps([Transmission time: #work($L/R &= 8000 / 10^9 \ &= 8 "µs" \ &= 0.008 thin "ms"$)],
[#step-math([Stop-and-wait:], $U &= 0.008 / (30 + 0.008) \ &= 0.00027$)],
[#step-math([Three packets:], $U &= 3 times 0.008 / 30.008 \ &= 0.0008$)],
[For 80%: #work($N &>= 0.8 times 30.008 / 0.008 \ &= 3000.8$) Round *up*.])
#ans[*0.00027*, *0.0008* (three times better), and *N = 3001* packets.]
#trap[Use the same time unit for RTT and #work($L/R$) Here both are in ms.]
]

#pg(16)[
#block(above: 2pt, below: 4pt)[*Method for every two-way exchange.* Use one row for each segment. Keep two numbers for each host: *next Seq* (the next byte it will send) and *ACK* (the next byte it expects). Update the ACK in the order of *arrival*.]
#ex("3.3", "Segment A3 arrives before A2", kind: "Course", src: "Exercises.docx Q4")[The handshake is complete; first data Seq is 500 at A and 1200 at B. In order: (1) A1 (100 B); (2) B1 (50 B); (3) A2 (60 B) and A3 (80 B) back to back; (4) A3 arrives first: B buffers it and sends an ACK only; (5) A2 arrives, B sends B2 (40 B); (6) A sends A4 (120 B) after B2; (7) B sends B3 (60 B) after A4. (a) What ACK does B send in step 4? (b) Draw the timing trace with Seq, ACK and payload bytes for each segment.]
#tab((1.25fr, .65fr, .7fr, .6fr, 3.3fr), [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why?*],
[A → B: A1], [500], [1200], [100], [carries bytes 500–599],
[B → A: B1], [1200], [600], [50], [B has all bytes up to 599; B1 carries 1200–1249],
[A → B: A2], [600], [1250], [60], [carries 600–659; it is slow],
[A → B: A3], [660], [1250], [80], [carries 660–739; it arrives *first*],
[B → A: ACK only], [1250], [*600*], [0], [gap: 600–659 is missing, so repeat ACK 600],
[B → A: B2], [*1250*], [*740*], [40], [A2 fills the gap; 600–739 is complete. An ACK without data did not use any Seq],
[A → B: A4], [740], [1290], [120], [carries 740–859],
[B → A: B3], [1290], [860], [60], [carries 1290–1349])
#ans[When A3 arrives out of order, B sends *ACK 600*. After A2 arrives, B sends *ACK 740*, because A3 was in the buffer.]
#trap[If the question says that B *discards* out-of-order data, B would send ACK 660 after A2, and A must send A3 again.]
#vary[If 500 and 1200 are the numbers of the *SYN* segments, add 1 to every Seq and ACK in the table.]

#ex("3.6", "Numbers in the handshake, data and closing", src: "3-52, 3-53")[A client sends SYN with Seq 500; the server uses Seq 1200. Complete the three-way handshake with no piggybacked data. The client then sends 100 bytes, receives an ACK, sends FIN and receives an ACK. The server sends no data and keeps its side open. Give flags, Seq and ACK for all seven segments.]
#tab((2.1fr, 1fr, .9fr, 1fr, 2.7fr), [*Segment*], [*Flags*], [*Seq*], [*ACK*], [*Why?*],
[client → server], [SYN], [500], [none], [SYN uses one number],
[server → client], [SYN, ACK], [1200], [*501*], [#work($500 + 1$)],
[client → server], [ACK], [*501*], [*1201*], [#work($1200 + 1$) No data: next Seq stays 501.],
[client → server, 100 B], [ACK], [*501*], [1201], [carries bytes 501–600],
[server → client], [ACK], [1201], [*601*], [next expected byte],
[client → server], [FIN, ACK], [601], [1201], [FIN uses one number],
[server → client], [ACK], [1201], [*602*], [#work($601 + 1$)])

#ex("3.13", "How many more bytes can A send?", src: "3-48, 3c-9")[At B: RcvBuffer = 9,000 B, LastByteRcvd = 8,500 and LastByteRead = 3,000. At A: cwnd = 4 MSS, MSS = 1,000 B, LastByteSent = 12,500 and LastByteAcked = 10,000. Find rwnd, bytes already in flight and how many more bytes A may send now.]
#steps([#step-math([Receive window:], $"rwnd" &= 9000 - (8500 - 3000) \ &= 3500 thin "B"$)],
[#step-math([Congestion window in bytes:], $"cwnd" &= 4 times 1000 \ &= 4000 thin "B"$)],
[Limit: #work($min(3500, 4000) &= 3500 thin "B"$) Already in flight: #work($12500 - 10000 &= 2500 thin "B"$)],
[#step-math([New data:], $3500 - 2500 &= 1000 thin "B"$)])
#ans[A can send *1,000 more bytes*. rwnd is smaller, so the *receiver* (flow control) is the limit. If the result is negative, the answer is 0.]


]

#pg(17)[
#ex("3.4", "A burst of segments; A5 is lost", kind: "Course", src: "Exercises.docx Q5")[First data Seq is 100 at A and 300 at B. (1) A1 is 40 B. (2) B1 is 30 B. (3) A sends A2/A3/A4 (50/50/100 B), all delivered. (4) B returns a single cumulative ACK in B2 (40 B). (5) A sends A5 and A6 (80 B each). (6) A5 is lost; B buffers A6 and sends an ACK only. (7) A retransmits A5. (a) Find B’s ACK in step 6. (b) Trace Seq, ACK and payload bytes for steps 1–7; then show the ACK after A5 fills the gap.]
#tab((1.25fr, .65fr, .7fr, .6fr, 3.3fr), [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why?*],
[A → B: A1], [100], [300], [40], [carries 100–139],
[B → A: B1], [300], [140], [30], [carries 300–329],
[A → B: A2], [140], [330], [50], [carries 140–189],
[A → B: A3], [190], [330], [50], [carries 190–239],
[A → B: A4], [240], [330], [100], [carries 240–339],
[B → A: B2], [330], [*340*], [40], [one ACK for A2, A3 and A4; carries 330–369],
[A → B: A5 ✕], [340], [370], [80], [carries 340–419; *lost*],
[A → B: A6], [420], [370], [80], [carries 420–499; arrives, B buffers it],
[B → A: ACK only], [370], [*340*], [0], [gap: 340–419 is missing],
[A → B: A5 again], [*340*], [370], [80], [retransmission uses the *old* Seq],
[B → A: next ACK], [370], [*500*], [0], [A5 fills the gap; 420–499 was in the buffer])
#ans[After only A6 arrives, B sends *ACK 340*. After the retransmission of A5, B sends *ACK 500*.]
#trap[This is only *one* duplicate ACK. Fast retransmit needs three. Without more duplicates, A resends A5 after a timeout. The exercise simply tells you that A resends it.]

#ex("3.5", "Which segment does B send immediately?", kind: "Course", src: "Exercises.docx Q3")[Both hosts start with first data Seq 0. (1) A1: 20 B; (2) B1: 10 B; (3) A2/A3: 30 B each; (4) B2/B3: 20 B each, but B3 is lost; (5) A4: 40 B; (6) B4: 30 B; (7) A5/A6/A7: 20 B each; (8) B sends immediately after all three arrive. For this classroom trace, count repeated piggybacked ACK values toward the fast-retransmit trigger. (a) Identify B’s last transmission. (b) Draw the eight steps with Seq, ACK and payload bytes.]
#tab((.5fr, 1.35fr, .65fr, .7fr, .6fr, 3.2fr), [*Step*], [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why?*],
[1], [A → B: A1], [0], [0], [20], [carries 0–19],
[2], [B → A: B1], [0], [20], [10], [carries 0–9],
[3], [A → B: A2], [20], [10], [30], [carries 20–49],
[3], [A → B: A3], [50], [10], [30], [carries 50–79],
[4], [B → A: B2], [10], [80], [20], [carries 10–29],
[4], [B → A: B3 ✕], [30], [80], [20], [carries 30–49; *lost*],
[5], [A → B: A4], [80], [*30*], [40], [first ACK 30 (the original); carries 80–119],
[6], [B → A: B4], [50], [120], [30], [carries 50–79; A sees a gap at 30–49],
[7], [A → B: A5], [120], [*30*], [20], [duplicate ACK 1; carries 120–139],
[7], [A → B: A6], [140], [*30*], [20], [duplicate ACK 2; carries 140–159],
[7], [A → B: A7], [160], [*30*], [20], [duplicate ACK 3; carries 160–179],
[8], [B → A: B3 again], [*30*], [*180*], [20], [old Seq 30, new ACK 180])
#steps([Find the first ACK with the same number: A4 has ACK 30. This is the original. Do not count it as a duplicate.],
[Count the next ones: A5, A6, A7. That is three duplicate ACKs.],
[Resend the unACKed segment with the *smallest* Seq: Seq 30.],
[The ACK field must be up to date: B has all bytes up to 179, so ACK 180.])
#ans[B sends *B3 again: Seq 30, ACK 180, 20 bytes*. This is the exercise’s *fast-retransmit* outcome: it counts three repeated ACK values before timeout.]
#trap[B4 uses Seq 50, not 30. B3 was lost, but B had already used the numbers 30–49.]
#vary[What does A send next? If A buffered B4, it now has bytes 0–79 and sends ACK 80. If A discarded B4, it sends ACK 50.]
#text(9.2pt, fill: grey)[Standards note: RFC 5681 §2 does not count these data-bearing segments as duplicate ACKs; do not infer an actual RFC 5681 fast retransmit from this trace alone.]


]

#pg(18)[
#ex("3.11", "Read a TCP Reno graph", kind: "Course", src: "TCP Congestion Control p. 13, HW2")[The graph gives TCP Reno’s congestion window at the start of each round. Explain: (a) the slow-start intervals, (b) the congestion-avoidance intervals, (c) what detects the loss after round 16 and (d) after round 22. (e) For extra practice, give ssthresh in rounds 1, 18 and 24; use integer segments.]
#block(width: 100%, height: 144pt, above: 5pt, below: 2pt, breakable: false, {
  let points = (1, 2, 4, 8, 16, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 24, 25, 26, 27, 28, 29, 1, 2, 4, 8)
  let x(r) = (36 + 17.2 * r) * 1pt
  let y(v) = (119 - v * 2.23) * 1pt
  for v in range(0, 46, step: 5) {
    place(dx: 6pt, dy: y(v) - 4pt, box(width: 23pt, align(right, text(9.2pt, str(v)))))
    place(line(start: (x(0), y(v)), end: (x(26), y(v)), stroke: .4pt + luma(190)))
  }
  place(line(start: (x(0), y(45)), end: (x(0), y(0)), stroke: .8pt + black))
  place(line(start: (x(0), y(0)), end: (x(26), y(0)), stroke: .8pt + black))
  place(dx: x(0), dy: 0pt, text(9.8pt, weight: "bold")[Congestion window (segments)])
  for r in range(0, 27, step: 2) {
    place(dx: x(r) - 8pt, dy: 121pt, box(width: 16pt, align(center, text(9.2pt, str(r)))))
  }
  place(dx: 361pt, dy: 133pt, text(9.8pt, weight: "bold")[Transmission round])
  for (i, v) in points.enumerate() {
    let r = i + 1
    if i > 0 { place(line(start: (x(r - 1), y(points.at(i - 1))), end: (x(r), y(v)), stroke: 1.2pt + black)) }
    place(dx: x(r) - 1.8pt, dy: y(v) - 1.8pt, circle(radius: 1.8pt, fill: black))
  }
})
#figure-credit[Redrawn from course TCP Congestion Control PDF p. 13 (Homework 2); source image not reproduced.]
#steps([*Doubles* each round = slow start. *Grows by 1* each round = congestion avoidance.],
[*Falls to about half* = 3 duplicate ACKs. *Falls to 1* = timeout.],
[New ssthresh = half of cwnd just before the loss.])
#ans[(a) Rounds *1–6* and *23–26*. (b) Rounds *6–16* and *17–22* (round 6 is the transition point). (c) *Triple duplicate ACK*: cwnd does not go to 1. (d) *Timeout*: cwnd goes to 1. (e) Round 1: *32*, the first slow-start threshold.
#step-math([(c) New cwnd:], $42/2 + 3 &= 24$)
#step-math([(e) Round 18:], $42 / 2 &= 21$)
#step-math([(e) Round 24: *14* (rounded down).], $29/2 &= 14.5$)]
#vary[In which round is segment 70 sent? Add the windows: #work($1 + 2 + 4 + 8 + 16 + 32 &= 63$) Round 7 sends segments 64–96, so the answer is *round 7*. If 3 duplicate ACKs arrive after round 26 (cwnd = 8): ssthresh = 4 and cwnd = 4 + 3 = 7.]

#ex("3.12", "Compute the new timeout", src: "3-42, 3-43")[Old EstimatedRTT is 100 ms, old DevRTT is 10 ms and SampleRTT is 140 ms. Use #work($alpha &= 1/8 \ beta &= 1/4$) Calculate the updated estimate, deviation (using the new estimate), and timeout.]
#steps([#work($"EstimatedRTT" &= 7/8 times 100 + 1/8 times 140 \ &= 87.5 + 17.5 \ &= 105 thin "ms"$)],
[#work($"DevRTT" &= 3/4 times 10 + 1/4 times |140 - 105| \ &= 7.5 + 8.75 \ &= 16.25 thin "ms"$)],
[#work($"TimeoutInterval" &= 105 + 4 times 16.25 \ &= 170 thin "ms"$)])
#ans[*170 ms*.]
#trap[Write which EstimatedRTT you use in step 2. Here it is the *new* value (105). With the old value (100), DevRTT = 17.5 ms and the timeout is 175 ms.]
]

#pg(19)[
#hd("Two key functions of the network layer", ref: "4a-3, 4a-4, 1-15")
#tab((1.1fr, 2.6fr, 2.6fr), [], [*Forwarding (data plane)*], [*Routing (control plane)*],
[What], [move a packet from a router’s input link to the appropriate output link], [determine the route from source to destination],
[Where], [*local*, in each router], [*network-wide* logic],
[Time], [nanoseconds, in hardware], [milliseconds, in software],
[Uses], [the forwarding table], [a routing algorithm that fills the table])
*Traditional control plane:* a routing algorithm runs in every router. *SDN* (software-defined networking): a remote controller computes the forwarding tables and installs them in the routers.
The Internet service model is *best effort*: no guarantee of delivery, order, timing or bandwidth.

#hd("Inside a router", ref: "4a-7 to 4a-14")
#block(above: 5pt, below: 6pt, align(center, grid(columns: 7, gutter: 5pt, align: horizon, ..("input port: lookup, queue", "→", "switching fabric", "→", "output port: queue, scheduling", "→", "link").map(s => if s == "→" { text(12pt, fill: blue, s) } else { box(inset: (x: 8pt, y: 6pt), radius: 4pt, fill: pale, stroke: .8pt + blue, text(9.6pt, weight: "bold", s)) }))))
#tab((1.35fr, 3.9fr), [*Place*], [*What can happen*],
[Input port], [Queue if the fabric is slower than all input ports together. *Head-of-the-line (HOL) blocking:* the datagram at the front of the queue prevents others in the queue from moving forward.],
[Switching fabric], [Three types: via *memory*, via a *bus*, via an *interconnection network* (crossbar).],
[Output port], [Queue if datagrams arrive from the fabric faster than the link rate. *Delay and loss* if the buffer is full.])
*Buffer size:* #work($"RTT" times C$) Example: #work($250 thin "ms" times 10 thin "Gb/s" &= 2.5 thin "Gb"$) With $N$ flows: #work($frac("RTT" times C, sqrt(N))$) *Tail drop:* drop the arriving packet when the buffer is full.

#hd("Packet scheduling: which packet is sent next?", ref: "4a-15 to 4a-17")
#tab((1.5fr, 2.7fr, 2.2fr), [*Policy*], [*Rule*], [*Remember*],
[FCFS (FIFO)], [send in order of arrival], [simple; no classes],
[Priority], [send from the highest priority queue that has packets], [low priority may wait a long time],
[Round robin (RR)], [visit each class in turn; send one packet from each], [skip an empty class],
[Weighted fair queueing (WFQ)], [class $i$ gets the share #work($w_i / sum w_j$)], [minimum bandwidth guarantee])
Small example: packets 1, 2, 3 arrive together. Packet 2 has high priority. FCFS sends 1, 2, 3. Priority sends 2, 1, 3.

#dense-text[
#hd("Longest prefix match", ref: "4b-30")
#steps([Write the destination address. Keep only the table entries whose prefix matches its first bits.],
[From these, choose the entry with the *longest* prefix (largest number after “/”).],
[If nothing matches, use the default route 0.0.0.0/0.])
#say("What is longest prefix match?")[When several entries in the forwarding table match the destination address, the router uses the entry with the longest matching prefix, because it is the most specific. Example: #see("4.8").]
#trap[The router compares *bits*, not decimal numbers. The order of the rows in the table does not matter.]
]
]

#pg(20)[
#hd("IPv4 address words", ref: "4b-3, 4b-4, 4b-7, 4b-8")
An IPv4 address has *32 bits* and belongs to an *interface*, not to a whole device. A router has one address for each interface.
#tab((1.4fr, 4.2fr), [*Word*], [*Meaning*],
[Prefix /p], [the first $p$ bits are the network part; the other #work($h &= 32 - p thin "bits"$) are the host part],
[Network address], [all host bits are 0. It is the *first* address. Do not give it to a host.],
[Broadcast address], [all host bits are 1. It is the *last* address. Do not give it to a host.],
[Usable hosts], [#work($2^h - 2$): from network address + 1 to broadcast address − 1],
[Subnet], [interfaces that can reach each other *without passing through a router*])

#hd("Mask table")
#tab((.5fr, 1.5fr, .7fr, .85fr, .85fr, .25fr, .5fr, 1.5fr, .7fr, .85fr, .85fr), size: .9em, pad: 3pt, [*\/p*], [*Mask*], [*Block*], [*Total*], [*Usable*], [], [*\/p*], [*Mask*], [*Block*], [*Total*], [*Usable*],
[*\/30*], [255.255.255.252], [4], [4], [2], [], [*\/23*], [255.255.254.0], [2], [512], [510],
[*\/29*], [255.255.255.248], [8], [8], [6], [], [*\/22*], [255.255.252.0], [4], [1024], [1022],
[*\/28*], [255.255.255.240], [16], [16], [14], [], [*\/21*], [255.255.248.0], [8], [2048], [2046],
[*\/27*], [255.255.255.224], [32], [32], [30], [], [*\/20*], [255.255.240.0], [16], [4096], [4094],
[*\/26*], [255.255.255.192], [64], [64], [62], [], [*\/19*], [255.255.224.0], [32], [8192], [8190],
[*\/25*], [255.255.255.128], [128], [128], [126], [], [*\/18*], [255.255.192.0], [64], [16384], [16382],
[*\/24*], [255.255.255.0], [1], [256], [254], [], [*\/17*], [255.255.128.0], [128], [32768], [32766])
*Block* is the step between two networks. For /25 to /30 count it in the 4th number. For /24 to /17 count it in the 3rd number. /16 has mask 255.255.0.0 and 65,534 usable hosts.
#tab((1.2fr,) + (1fr,) * 13, size: .9em, al: center + horizon, pad: 3pt, [$h$], ..range(2, 15).map(i => strong(str(i))), [#work($2^h$)], ..range(2, 15).map(i => str(calc.pow(2, i))))

#hd("Find the network and broadcast address", ref: "4b-17 to 4b-22")
#steps([Find the first mask number below 255. #work($"Block size" &= 256 - "that number"$)],
[In the same place of the IP address, round *down* to a multiple of the block size. Set all later numbers to 0. This is the network address.],
[#work($"Broadcast" &= "next network" - 1 \ "First host" &= "network" + 1 \ "Last host" &= "broadcast" - 1$)])
In binary: network address = IP address *AND* mask. Example: #see("4.1").

#hd("Plan addresses: FLSM and VLSM", ref: "4b-23 to 4b-28")
#tab((.8fr, 2.5fr, 2.7fr), [], [*Equal subnets (FLSM)*], [*Variable length subnet mask (VLSM)*],
[Use], [divide into $n$ equal subnets], [each subnet has a different number of hosts],
[How], [borrow $b$ bits so that #work($2^b &>= n$); new prefix = #work($p + b$)], [sort from *largest to smallest*; for each, choose the smallest block with #work($2^h - 2 &>= "hosts"$)])
*Count the subnets first:* every LAN is one subnet, and every *router–router link* (WAN) is one subnet, usually /30. A switch does not create a new subnet.

#hd("CIDR, aggregation and special addresses", ref: "4b-5, 4b-15, 4b-29, 4b-30")
*Aggregation:* one shorter prefix replaces several neighbor prefixes. The group must have #work($2^k$) equal blocks and start at a multiple of its total size.
#tab((1.15fr, 1.6fr, 1.6fr, 1.7fr), [*Old classes*], [*Class A: /8, 0–127*], [*Class B: /16, 128–191*], [*Class C: /24, 192–223*],
[*Private*], [10.0.0.0/8], [172.16.0.0/12 (172.16–172.31)], [192.168.0.0/16])
#trap[Check if the host number already includes the router’s LAN interface. 62 computers + 1 router interface = 63 addresses, so /26 (62 usable) is too small. Use /25.]
]

#pg(21)[
#hd("DHCP: how does a host get an IP address?", ref: "4a-21 to 4a-23")
*Dynamic Host Configuration Protocol.* A host dynamically obtains an address when it joins the network. The address is a *lease*: it can be renewed and reused.
#tab((.4fr, 1.2fr, 2.4fr, 2.6fr), [], [*Message*], [*Source → destination*], [*Meaning*],
[1], [*discover*], [0.0.0.0, 68 → 255.255.255.255, 67], [Is there a DHCP server?],
[2], [*offer*], [server IP, 67 → 255.255.255.255, 68], [Here is an address you can use.],
[3], [*request*], [0.0.0.0, 68 → 255.255.255.255, 67], [I would like to use this address.],
[4], [*ACK*], [server IP, 67 → 255.255.255.255, 68], [OK, you have this address.])
DHCP uses *UDP*. It gives four things: IP address, subnet mask, *first-hop router* (gateway), *DNS server*.

#hd("NAT: Network Address Translation", ref: "4a-25 to 4a-27")
All devices in a local network share *one public IPv4 address*. Inside, they use private addresses.
#tab((1.1fr, 4.4fr), [*Direction*], [*What the NAT router does*],
[Outgoing], [replace (source IP, source port) with (NAT IP, new port) and save the pair in the *NAT translation table*],
[Incoming], [look up (NAT IP, port) in the table and replace the destination with the private (IP, port)])
#say("What is good and bad about NAT?")[Good: one public address is enough for many devices, and inside devices are not directly reachable from outside. Bad: a router should only process up to layer 3, NAT violates the end-to-end argument, and a client outside cannot easily connect to a server behind NAT. IPv6 should solve the address shortage.]

#hd("IPv4 datagram and fragmentation", ref: "4a-19, 4a-20")
Important IPv4 header fields (20 bytes without options): version, header length, total length, *identifier, flags, fragment offset*, *TTL* (decremented at each router), upper-layer protocol, header checksum, source and destination address.
*MTU* = largest datagram that a link can carry, header included. $H$ = header length, usually 20 bytes.
#work($"data in original" &= "total length" - H \ "max data per fragment" &= 8 times floor(("MTU" - H)/8)$)
#tab((1.1fr, 4.4fr), [*Field*], [*Rule for each fragment*],
[ID], [the same in all fragments],
[Length], [data in this fragment + $H$],
[Offset], [number of data bytes *before* this fragment, divided by 8],
[Fragment flag], [1 if more fragments follow; 0 in the last fragment])
Only the *destination host* reassembles the fragments. Example: #see("4.10").

#hd("IPv6", ref: "4a-27 to 4a-30")
#tab((1.3fr, 2.1fr, 2.6fr), [], [*IPv4*], [*IPv6*],
[Address], [32 bits], [*128 bits*],
[Header], [20 bytes + options], [*fixed 40 bytes*; options use “next header”],
[Checksum in header], [yes], [*no*: faster processing at routers],
[Fragmentation by routers], [yes], [*no*],
[Other], [TTL], [hop limit, flow label, priority])
*Tunneling:* an IPv6 datagram is carried as *payload* inside an IPv4 datagram between two IPv6/v4 routers. It is needed because not all routers can be upgraded at the same time.
#trap[MTU includes the IP header. Offset does not. Use only the *data* bytes to compute the offset.]
]

#pg(22)[
#ex("4.1", "Network, first host, last host, broadcast", kind: "Course", src: "IP Addressing p. 31, HW1")[Given IP 172.16.20.45/28. Find the network address, first usable host, last usable host and broadcast address.]
#steps([/28 means mask 255.255.255.240. #work($"Block size" &= 256 - 240 \ &= 16$) in the 4th number.],
[Round 45 down to a multiple of 16: 0, 16, *32*, 48. So the network is .32.],
[Next network is .48, so the broadcast is .47. Hosts are between them.])
#ans[Network *172.16.20.32*, first host *172.16.20.33*, last host *172.16.20.46*, broadcast *172.16.20.47*. Usable hosts: #work($2^4 - 2 &= 14$)]

#ex("4.2", "The same question in binary (AND)", src: "4b-17 to 4b-22")[Given 172.16.2.160 with mask 255.255.255.192. Find the subnet address, broadcast address and host range.]
#tab((2fr, 1.5fr, 1fr, 2.6fr), [*4th number*], [*Bits*], [*Decimal*], [*How*],
[Address], [`10 100000`], [160], [], [Mask], [`11 000000`], [192], [two network bits, six host bits],
[Subnet], [`10 000000`], [*128*], [address AND mask], [Broadcast], [`10 111111`], [*191*], [set all host bits to 1])
#ans[Subnet *172.16.2.128/26*, broadcast *172.16.2.191*, hosts *172.16.2.129 – 172.16.2.190* (62 hosts).]

#ex("4.3", "The block is in the third number", kind: "Practice")[For 132.239.47.87/20, find the subnet address, broadcast address, first and last usable hosts, and number of usable addresses.]
#steps([/20 means mask 255.255.240.0. Block size = 16 in the *3rd* number.],
[Round 47 down to a multiple of 16: *32*. Set the 4th number to 0. Network: 132.239.32.0.],
[Next network is 132.239.48.0. The address just before it is 132.239.47.255.])
#ans[Network *132.239.32.0/20*, broadcast *132.239.47.255*, hosts *132.239.32.1 – 132.239.47.254*, #work($2^12 - 2 &= 4094 thin "hosts"$)]
#trap[The last host is .47.254, not .47.14. For /20, the whole 4th number belongs to the host part.]
#vary[More practice, same method:]
#tab((1.7fr, 1.3fr, 1.5fr, 2.6fr, 1.5fr, .8fr), size: .9em, [*Address*], [*Block*], [*Network*], [*Hosts*], [*Broadcast*], [*Usable*],
[192.168.20.121/29], [8 (4th)], [192.168.20.120], [.121 – .126], [.127], [6],
[192.168.77.190/27], [32 (4th)], [192.168.77.160], [.161 – .190], [.191], [30],
[172.16.37.211/20], [16 (3rd)], [172.16.32.0], [.32.1 – .47.254], [.47.255], [4094],
[10.45.200.17/21], [8 (3rd)], [10.45.200.0], [.200.1 – .207.254], [.207.255], [2046])
#text(9.2pt, fill: grey)[Slide 4b-22 writes “192.168.20.121/248”. 248 is the last number of the mask 255.255.255.248, so the prefix is /29.]

#ex("4.4", "Are two hosts in the same subnet?", kind: "Course", src: "IP Addressing p. 31, HW2")[Are 10.0.0.5/24 and 10.0.0.250/25 in the same subnet?]
#steps([Host 1 with /24: network 10.0.0.0, range .0 – .255. It thinks .250 is in its subnet.],
[Host 2 with /25: block 128, network 10.0.0.128, range .128 – .255. It thinks .5 is *not* in its subnet.],
[The network addresses are different: 10.0.0.0/24 and 10.0.0.128/25.])
#ans[*No.* The two hosts have different masks and different network addresses.]
#vary[With the *same* mask: 172.16.5.100/22 and 172.16.6.200/22 are both in 172.16.4.0/22, so *yes*. 192.168.1.130/25 and 192.168.1.120/25 are in .128 and .0, so *no*.]

#ex("4.13", "Share of a link with WFQ", src: "4a-17")[Three classes always have packets waiting. Their weights are 1, 2 and 3. The link rate is 12 Mb/s. What rate does each class get?]
#grid(columns: (1.3fr, 1fr), gutter: 12pt, align: top,
  steps([#grid(columns: (85pt, 1fr), gutter: 8pt, align: top, [Sum of weights:], work($1 + 2 + 3 &= 6$))], [Share of class $i$: #work($12 times w_i / 6$)]),
  ans[*2, 4 and 6 Mb/s*. With round robin and equal packet sizes, each class gets 4 Mb/s.])


]

#pg(23, dense: true)[
#block(above: 2pt, below: 4pt)[*Method for every plan.* (1) Count LANs *and* router–router links. (2) Sort from largest to smallest. (3) Give each LAN the smallest block that is large enough. (4) Give each WAN link a /30. (5) Check: no overlap.]
#ex("4.5", "Four LANs and four WAN links", kind: "Course", src: "IP Addressing p. 31, HW3")[From 172.16.0.0/12, allocate LANs A (500 hosts), B (200), C (100) and D (50) plus every router-to-router link shown (two usable addresses each; use /30). For each subnet, list its prefix, network, usable range and broadcast. Use non-overlapping blocks and allocate largest first.]
#net(((60, 22, "A"), (160, 22, "R1"), (340, 22, "R2"), (440, 22, "C"), (60, 78, "B"), (160, 78, "R3"), (340, 78, "R4"), (440, 78, "D")), ((0, 1, "500"), (1, 2, "WAN"), (2, 3, "100"), (1, 5, "WAN"), (2, 6, "WAN"), (4, 5, "200"), (5, 6, "WAN"), (6, 7, "50")), 90pt)
#figure-credit[Redrawn topology; IP Addressing PDF p. 31, Homework 3. Router IDs added for this solution; edge numbers are LAN host counts.]
#steps([Four LANs and four router-to-router links require *eight subnets*. Size the LANs first, largest to smallest. For LAN A (500 hosts):
#step-math([8 host bits are too few:], $2^8 - 2 &= 254$)
#step-math([9 host bits are enough:], $2^9 - 2 &= 510$)
#step-math([Prefix length (/23):], $32 - 9 &= 23$)],
[Each new network starts right after the last broadcast address.])
#tab((1.15fr, .62fr, .95fr, 1.4fr, 2.6fr, 1.4fr), [*Subnet*], [*Hosts*], [*Prefix*], [*Network*], [*Usable range*], [*Broadcast*],
[LAN A], [500], [/23 (510)], [172.16.0.0], [172.16.0.1 – 172.16.1.254], [172.16.1.255],
[LAN B], [200], [/24 (254)], [172.16.2.0], [172.16.2.1 – 172.16.2.254], [172.16.2.255],
[LAN C], [100], [/25 (126)], [172.16.3.0], [172.16.3.1 – 172.16.3.126], [172.16.3.127],
[LAN D], [50], [/26 (62)], [172.16.3.128], [172.16.3.129 – 172.16.3.190], [172.16.3.191],
[WAN R1–R3], [2], [/30 (2)], [172.16.3.192], [172.16.3.193 – 172.16.3.194], [172.16.3.195],
[WAN R3–R4], [2], [/30 (2)], [172.16.3.196], [172.16.3.197 – 172.16.3.198], [172.16.3.199],
[WAN R4–R2], [2], [/30 (2)], [172.16.3.200], [172.16.3.201 – 172.16.3.202], [172.16.3.203],
[WAN R2–R1], [2], [/30 (2)], [172.16.3.204], [172.16.3.205 – 172.16.3.206], [172.16.3.207])
#grid(columns: (1.15fr, 1fr), gutter: 12pt, align: top,
  ans[One correct plan. It uses #work($512 + 256 + 128 + 64 + 4 times 4 &= 976$) addresses. Next free: 172.16.3.208.],
  trap[LAN A uses *two* values of the 3rd number: 172.16.0.x and 172.16.1.x. LAN B cannot start at 172.16.1.0.])

#ex("4.6", "One center router and three branch routers", kind: "Course", src: "IP Addressing p. 28")[From 192.168.10.0/24, allocate LANs for Perth (60 hosts), Kuala Lumpur (28), Sydney (12) and Singapore (12). Perth, Sydney and Singapore each have one point-to-point WAN link to Kuala Lumpur. Use /30 for each WAN link. Give prefix, network, usable range and broadcast for every LAN and WAN.]
#net(((254, 13, "Kuala Lumpur"), (86, 49, "Perth"), (254, 49, "Sydney"), (422, 49, "Singapore")), ((0, 1, "WAN"), (0, 2, "WAN"), (0, 3, "WAN")), 60pt, nw: 96pt)
#figure-credit[Redrawn hub-and-spoke topology; IP Addressing PDF p. 28. Each router also has its own LAN, sized in the question.]
#steps([Count: 4 LANs + 3 WAN links = *7 subnets*. Sort: 60, 28, 12, 12, then the WAN links.],
[12 hosts need #work($2^4 - 2 &= 14$) usable addresses, so /28.])
#tab((1.75fr, .65fr, 1.1fr, 1.65fr, 1.9fr, 1fr), [*Subnet*], [*Hosts*], [*Prefix*], [*Network*], [*Usable range*], [*Broadcast*],
[Perth], [60], [/26 (62)], [192.168.10.0], [.1 – .62], [.63],
[Kuala Lumpur], [28], [/27 (30)], [192.168.10.64], [.65 – .94], [.95],
[Sydney], [12], [/28 (14)], [192.168.10.96], [.97 – .110], [.111],
[Singapore], [12], [/28 (14)], [192.168.10.112], [.113 – .126], [.127],
[WAN Singapore–KL], [2], [/30 (2)], [192.168.10.128], [.129 – .130], [.131],
[WAN Sydney–KL], [2], [/30 (2)], [192.168.10.132], [.133 – .134], [.135],
[WAN Perth–KL], [2], [/30 (2)], [192.168.10.136], [.137 – .138], [.139])
#vary[Hosts ≤ 2 → /30, ≤ 6 → /29, ≤ 14 → /28, ≤ 30 → /27, ≤ 62 → /26, ≤ 126 → /25, ≤ 254 → /24, ≤ 510 → /23.]
]

#pg(24)[
#ex("4.7", "Divide a network into 20 equal subnets", src: "4b-23")[Given 192.168.5.0/24. Divide it into 20 equal subnets. Give the first, second and 20th subnet. Can each subnet have 10 hosts?]
#steps([#step-math([Subnet bits: borrow *5*.], $2^4 &= 16 < 20 \ 2^5 &= 32 >= 20$)],
[#step-math([Prefix length (/29) and host bits:], $24 + 5 &= 29 \ 32 - 29 &= 3$)
#step-math([Addresses and usable hosts:], $2^3 &= 8 \ 8 - 2 &= 6$)],
[#step-math([Subnet number $n$ starts at:], $8 times (n - 1)$)])
#tab((1fr, 1.8fr, 2.2fr, 1.8fr), [*Subnet*], [*Network*], [*Usable range*], [*Broadcast*],
[1st], [192.168.5.0/29], [.1 – .6], [192.168.5.7],
[2nd], [192.168.5.8/29], [.9 – .14], [192.168.5.15],
[20th], [192.168.5.152/29], [.153 – .158], [192.168.5.159])
#ans[20 subnets of *\/29* with *6* hosts each (12 subnets are left). *No*, 10 hosts are not possible: they need /28, but a /24 has only #work($2^4 &= 16$) subnets of size /28.]
#trap[*Borrowed* bits decide the number of subnets. *Remaining* bits decide the number of hosts. Check both.]

#ex("4.8", "Which outgoing interface?", src: "4b-30")[A forwarding table lists 128.0.0.0/4 → interface 5; 128.128.0.0/9 → interface 2; 128.143.128.0/17 → interface 1. For destination 128.143.137.144, identify every matching entry and the outgoing interface.]
#tab((1.6fr, 1fr, 3.4fr, .8fr), [*Prefix*], [*Interface*], [*Does it match 128.143.137.144?*], [*Match*],
[128.0.0.0/4], [5], [first 4 bits: `1000` = `1000`], [yes],
[128.128.0.0/9], [2], [first number 128; 143 = `1`0001111 begins with `1`], [yes],
[128.143.128.0/17], [1], [first numbers 128.143; 137 = `1`0001001 begins with `1`], [yes])
#ans[All three match. The longest prefix is /17, so the router uses *interface 1*.]
#vary[Table: 11.1.0.0/16 → A, 11.1.2.0/24 → B, 11.1.2.128/25 → C, default → D.]
#tab((1.5fr, 3.4fr, 1.2fr), [*Destination*], [*Matching entries*], [*Interface*],
[11.1.2.200], [/16, /24 and /25 (.128 – .255)], [*C*],
[11.1.2.5], [/16 and /24; not /25, because 5 < 128], [*B*],
[11.1.3.9], [/16 only], [*A*],
[11.2.0.1], [none], [*D* (default)])

#ex("4.9", "Can several networks become one route?", src: "4a-24, 4b-30")[(a) Aggregate 200.10.4.0/24, 200.10.5.0/24, 200.10.6.0/24 and 200.10.7.0/24. (b) Can 200.10.5.0/24 to 200.10.8.0/24 also become one route? (c) Divide 200.23.16.0/20 into 8 equal blocks.]
#steps([Write the numbers that change in binary: 4 = `000001 00`, 5 = `000001 01`, 6 = `000001 10`, 7 = `000001 11`.],
[(a) The first 6 bits are the same. Common prefix: #work($8 + 8 + 6 &= 22 thin "bits"$)],
[(b) 5 = `0000 0101` and 8 = `0000 1000`. The group does not start at a multiple of 4, so one /22 is not possible.],
[(c) #work($8 &= 2^3$), so borrow 3 bits: #work($20 + 3 &= 23$) Each /23 moves the 3rd number by 2.])
#ans[(a) *200.10.4.0/22*. (b) *No*, not as one exact route. (c) 200.23.16.0/23, 200.23.18.0/23, 200.23.20.0/23, …, 200.23.30.0/23.]
#trap[Slide 4b-30 joins 128.143.0.0/16 and 128.144.0.0/16 into 128.142.0.0/15. This is not exact: 128.142.0.0/15 contains only 128.142.x.x and 128.143.x.x. Two /16 networks make one /15 only if the first one has an *even* second number.]


]

#pg(25)[
#dense-text[
#ex("4.10", "Fragment a datagram", src: "4a-20")[A 4,000-byte IPv4 datagram (including a 20-byte header with no options) encounters a 1,500-byte MTU. Fragmentation is allowed. Use the largest valid payload for each non-final fragment. Give payload size, total length, offset (in 8-byte units) and More Fragments flag for each fragment.]
#steps([#step-math([Data in the original:], $4000 - 20 &= 3980 thin "bytes"$)],
[#step-math([Maximum data per fragment:], $8 times floor((1500 - 20)/8) &= 8 times 185 \ &= 1480 thin "bytes"$)],
[#step-math([Split the data:], $1480 + 1480 + 1020 &= 3980$)],
[#work($"Length" &= "data" + 20 \ "Offset" &= frac("data bytes before this fragment", 8)$)])
#tab((.9fr, 1.5fr, 1.2fr, 1.5fr, 1.8fr, .9fr), [*Fragment*], [*Data bytes*], [*Data*], [*Length*], [*Offset*], [*Flag*],
[1], [0 – 1479], [1480], [*1500*], [#work($0 / 8 &= 0$)], [*1*],
[2], [1480 – 2959], [1480], [*1500*], [#work($1480 / 8 &= 185$)], [*1*],
[3], [2960 – 3979], [1020], [*1040*], [#work($2960 / 8 &= 370$)], [*0*])
#trap[The sum of the lengths is 4,040, not 4,000, because there are two more headers of 20 bytes.]
#vary[2,400-byte datagram, MTU = 700: data 2380; maximum #work($8 times 85 &= 680$) Data 680, 680, 680, 340. Length 700, 700, 700, 360. Offset 0, 85, 170, 255. Flag 1, 1, 1, 0.\
If (MTU − 20) is not a multiple of 8, round down. MTU = 1,000: #work($980 / 8 &= 122.5$), so use #work($8 times 122 &= 976 thin "bytes"$)]
]
#dense-text[
#ex("4.11", "NAT in both directions", src: "4a-26")[Host 10.0.0.1, port 3345, sends a request to Web server 128.119.40.186, port 80. The NAT router has public address 138.76.29.7 and chooses port 5001. Write the addresses of the request and the reply before and after NAT.]
#tab((2fr, 2.1fr, 2.1fr), [*Datagram*], [*Source*], [*Destination*],
[Request, inside], [10.0.0.1 : 3345], [128.119.40.186 : 80],
[Request, after NAT], [*138.76.29.7 : 5001*], [128.119.40.186 : 80],
[Reply, before NAT], [128.119.40.186 : 80], [138.76.29.7 : 5001],
[Reply, inside], [128.119.40.186 : 80], [*10.0.0.1 : 3345*])
#ans[NAT changes the *source* of outgoing datagrams and the *destination* of incoming datagrams. Table entry: 138.76.29.7 : 5001 ↔ 10.0.0.1 : 3345.]

#ex("4.12", "IPv6 through an IPv4 tunnel", src: "4a-29, 4a-30")[A sends an IPv6 datagram with a 1,200-byte payload to F. The path is shown below. B and E are the endpoints of an IPv4 tunnel. Assume base headers only: IPv6 40 B; IPv4 20 B. On the tunnel, give the source, destination and total length for the inner and outer packets.]
#net(((45, 14, "A"), (130, 14, "B"), (225, 14, "C"), (320, 14, "D"), (415, 14, "E"), (490, 14, "F")), ((0, 1, "v6"), (1, 2, "v4"), (2, 3, "v4"), (3, 4, "v4"), (4, 5, "v6")), 28pt)
#figure-credit[Redrawn from Data Plane PDF pp. 29–30; B and E are dual-stack endpoints.]
#tab((1.6fr, 1.5fr, 1.5fr, 2.6fr), [*Header*], [*Source*], [*Destination*], [*Length*],
[IPv6 (inside)], [A], [F], [#work($1200 + 40 &= 1240 thin "bytes"$)],
[IPv4 (outside)], [*B*], [*E*], [#work($1240 + 20 &= 1260 thin "bytes"$)])
#ans[The IPv6 datagram does not change its addresses. B adds an IPv4 header (B → E). E removes it.]
]
]

#pg(26)[
#hd("Goal of a routing protocol", ref: "5-4, 5-5")
Find “good” paths (routes) from sending hosts to the receiving host through the network of routers. *Good* = least cost, fastest, or least congested. $c_(a,b)$ is the cost of the direct link between $a$ and $b$. If there is no direct link, #work($c_(a,b) &= infinity$)

#hd("Compare link state and distance vector", ref: "5-5, 5-26")
#tab((1.3fr, 2.6fr, 2.6fr), [], [*Link state (LS)*], [*Distance vector (DV)*],
[Knowledge], [*global*: all routers have the complete topology and link costs], [*decentralized*: a router knows only its neighbors at first],
[Algorithm], [*Dijkstra*], [*Bellman-Ford*],
[Messages], [each router sends its link costs to *all* routers: $O(n^2)$ messages], [each router sends its vector to its *neighbors* only],
[Convergence], [$O(n^2)$ algorithm; may have *oscillations*], [time varies; *routing loops*, *count-to-infinity*],
[A router is wrong], [it can send a wrong *link* cost; each router computes only its own table], [it can send a wrong *path* cost; the error spreads through the network],
[Example], [OSPF], [RIP])

#hd("Dijkstra’s algorithm", ref: "5-6 to 5-14")
$D(v)$ = current cost of the path to $v$. $p(v)$ = predecessor (the node just before $v$ on the path). $N'$ = set of finished nodes.
#steps([Start: #work($N' &= {u}$) Write direct costs for the neighbors of $u$ and $infinity$ for the other nodes.],
[Find the node $a$ that is not in $N'$ with the *smallest* $D(a)$. Add it to $N'$.],
[Update each neighbor $b$ of $a$ that is not in $N'$: #work($D(b) &= min(D(b), D(a) + c_(a,b))$) If the cost gets smaller, write $a$ as the new predecessor.],
[Repeat until all nodes are in $N'$. Then trace the predecessors back to find each path.])
Dijkstra gives the *forwarding table* of one node: for each destination, the *first* link on the path.

#hd("Distance vector algorithm", ref: "5-16 to 5-21")
#work($D_x (y) &= min_v {c_(x,v) + D_v (y)} \ (v = "each neighbor of" x)$)
#steps([Round 0: 0 to itself, the link cost to each neighbor, $infinity$ to the others.],
[Each node sends its vector to its neighbors.],
[Each node computes the equation again, using only the vectors of the *previous* round.],
[Stop when no vector changes in a full round. The algorithm has *converged*.])
The neighbor $v$ that gives the minimum is the *next hop*. DV is iterative, asynchronous and distributed.

#hd("Problems after link cost changes", ref: "5-15, 5-25")
#say("What is count-to-infinity?")[After a link cost increases, two routers can use each other’s old estimate. This creates a routing loop, and their costs grow step by step. *Bad news travels slow.* A cost decrease is different: *good news travels fast*.]
#say("When can link-state routes oscillate?")[When link costs depend on the amount of traffic. All routers move traffic to the cheapest path, this path becomes expensive, and then they all move the traffic back.]
#trap[Dijkstra starts from *one* source and finishes one node in each step. DV updates *all* nodes in each round.]
]

#pg(27)[
#hd("Autonomous systems: why two kinds of routing?", ref: "5-27, 5-28, 5-38")
An *autonomous system (AS)* is a group of routers under one administration. *Intra-AS* routing works inside one AS. *Inter-AS* routing works between ASes. *Gateway routers* connect to other ASes and run both.
#tab((.9fr, 2.7fr, 2.7fr), [*Reason*], [*Intra-AS*], [*Inter-AS*],
[Policy], [one administrator, so policy is less important], [the administrator controls who sends traffic through the network],
[Scale], [only routes of its own AS], [hierarchy makes routing tables smaller and reduces update traffic],
[Performance], [can focus on performance], [policy is more important than performance])

#hd("RIP, OSPF and BGP", ref: "5-29 to 5-33")
#tab((1fr, 1.8fr, 2.1fr, 2.3fr), [], [*RIP*], [*OSPF*], [*BGP*],
[Used], [intra-AS], [intra-AS], [inter-AS],
[Type], [*distance vector*], [*link state* (Dijkstra)], [*path vector* + policy],
[Messages], [vectors to neighbors every 30 s], [flooded link-state advertisements, directly over IP], [over *TCP*: OPEN, UPDATE, KEEPALIVE, NOTIFICATION],
[Choice], [least cost], [least cost], [policy first])
*Hierarchical OSPF:* local areas + one *backbone*. Link-state advertisements are flooded only inside one area or the backbone. *Area border routers* summarize the distances of their area and advertise them in the backbone.

#hd("BGP: Border Gateway Protocol", ref: "5-31 to 5-37")
BGP is the “glue that holds the Internet together”. A route = *prefix + attributes*. *AS-PATH* = list of ASes on the path. *NEXT-HOP* = router where the path to the next AS begins.
#tab((.8fr, 4.6fr), [*Type*], [*Job*],
[eBGP], [learn which prefixes can be reached, from *neighboring* ASes],
[iBGP], [send this information to all routers *inside* the AS])
*Route selection.* Use the next rule only if there is a tie:
#steps([Highest *local preference* (a policy decision).], [Shortest *AS-PATH*.], [Closest *NEXT-HOP* router: *hot potato routing* (least intra-AS cost).], [Other rules.])
#say("How does BGP use policy?")[An AS decides which routes it accepts and advertises. Example: customer x is connected to providers B and C. x does not want to carry traffic between B and C, so x does not advertise to B a route to C.]

#hd("ICMP, ping and traceroute", ref: "5-39")
*ICMP* is used by hosts and routers to communicate network-level information: *error reporting* and *echo request / reply*. ICMP messages are carried in IP datagrams.
#tab((.9fr, 2.6fr, .9fr, 2.6fr), [*Type, code*], [*Meaning*], [*Type, code*], [*Meaning*],
[0, 0], [echo reply (ping)], [3, 3], [destination port unreachable],
[8, 0], [echo request (ping)], [3, 1], [destination host unreachable],
[11, 0], [TTL expired], [3, 0], [destination network unreachable])
#say("How does traceroute work?")[The source sends UDP segments with TTL = 1, 2, 3, … The $n$-th router discards the datagram when its TTL expires and returns ICMP type 11, code 0. The source records the RTT. The destination returns port unreachable (type 3, code 3), and the source stops.]
#trap[AS-PATH counts *ASes*, not routers. Hot potato uses the least cost *inside* the AS. It is not the shortest path to the destination.]
]

#pg(28)[
#ex("5.1", "Dijkstra from node u", kind: "Course", src: "Control Plane pp. 8–13")[All links in the graph are undirected; labels are link costs. Starting at u, show Dijkstra’s selected nodes and costs, then give a least-cost path, total cost and first outgoing link for each other node.]
#net(((60, 62, "u"), (160, 14, "v"), (160, 110, "x"), (330, 14, "w"), (330, 110, "y"), (440, 62, "z")), ((0, 1, "2"), (0, 2, "1"), (1, 2, "2"), (1, 3, "3"), (2, 3, "3"), (2, 4, "1"), (3, 4, "1"), (3, 5, "5"), (4, 5, "2"), (0, 3, "5")), 124pt)
#figure-credit[Redrawn from Control Plane PDF pp. 8–13 (same links and weights); original image not reproduced.]
#tab((.5fr, 1.1fr, 1fr, 1fr, 1fr, 1fr, 1fr), [*Step*], [$N'$], [*v*], [*w*], [*x*], [*y*], [*z*],
[0], [u], [2, u], [5, u], [*1, u*], [∞], [∞],
[1], [ux], [2, u], [4, x], [], [*2, x*], [∞],
[2], [uxy], [*2, u*], [3, y], [], [], [4, y],
[3], [uxyv], [], [*3, y*], [], [], [4, y],
[4], [uxyvw], [], [], [], [], [*4, y*],
[5], [uxyvwz], [], [], [], [], [])
#steps([Step 0: write the direct links of u. “5, u” means cost 5, predecessor u. The smallest value is x (bold).],
[Step 1: add x. New costs: w = #work($1 + 3 &= 4$), which is smaller than 5. y = #work($1 + 1 &= 2$) v stays 2, because #work($1 + 2 &= 3$)],
[Step 2: v and y both have cost 2. Choose one, here y. Then w = #work($2 + 1 &= 3$) and z = #work($2 + 2 &= 4$)],
[Steps 3 to 5: add v, w and z. No cost gets smaller.],
[Trace back from z: z ← y ← x ← u. The path is u → x → y → z with cost 4.])
#tab((1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr), [*Destination*], [*v*], [*w*], [*x*], [*y*], [*z*],
[Link from u], [(u, v)], [(u, x)], [(u, x)], [(u, x)], [(u, x)], [Cost], [2], [3], [1], [2], [4])
#ans[Paths from u: *u–v*, *u–x*, *u–x–y*, *u–x–y–w* and *u–x–y–z*. All except the path to v start with link *(u, x)*.]
#trap[The forwarding table needs the *first* link from u. The predecessor of z is y, but the next hop from u is *x*.]

#ex("5.2", "Dijkstra from node A", kind: "Practice")[#grid(columns: (1.8fr, 1fr), gutter: 9pt, align: horizon, [The six undirected links are A–B (7), A–E (1), B–E (8), B–C (1), C–D (2) and D–E (2). Run Dijkstra from A. For each destination, give the minimum cost and first hop; also trace the full path to B.], net(((20, 40, "A"), (80, 12, "B"), (150, 12, "C"), (150, 76, "D"), (80, 76, "E")), ((0, 1, "7"), (0, 4, "1"), (1, 4, "8"), (1, 2, "1"), (2, 3, "2"), (3, 4, "2")), 90pt))
#figure-credit[Practice topology drawn for exercises 5.2 and 5.3.]]
#grid(columns: (1.55fr, 1fr), gutter: 12pt, align: top,
  tab((.6fr, 1.1fr, .9fr, .9fr, .9fr, .9fr), [*Step*], [$N'$], [*B*], [*C*], [*D*], [*E*],
  [0], [A], [7, A], [∞], [∞], [*1, A*],
  [1], [AE], [7, A], [∞], [*3, E*], [],
  [2], [AED], [7, A], [*5, D*], [], [],
  [3], [AEDC], [*6, C*], [], [], [],
  [4], [AEDCB], [], [], [], []),
  ans[Costs from A: B *6*, C *5*, D *3*, E *1*. All paths start with link A–E. Path to B: A → E → D → C → B. The direct link A–B costs 7, so it is not used.])
]

#pg(29)[
#ex("5.3", "Distance vector with synchronous updates", kind: "Practice")[The undirected links are A–B (7), A–E (1), B–E (8), B–C (1), C–D (2) and D–E (2). In round 0, each node knows only itself and direct neighbors. In round k, use all neighbors’ round k − 1 advertisements. Give cost and next hop for every change by round, including the first round with no changes. Ties may use either minimum next hop.]
#grid(columns: (1fr, 1.9fr), gutter: 12pt, align: horizon,
net(((20, 45, "A"), (85, 14, "B"), (155, 14, "C"), (155, 80, "D"), (85, 80, "E")), ((0, 1, "7"), (0, 4, "1"), (1, 4, "8"), (1, 2, "1"), (2, 3, "2"), (3, 4, "2")), 94pt),
steps([Round 0: write direct costs. No direct link = ∞.],
[Round $k$: for each node $x$ and destination $y$, compute #work($c_(x,v) + D_v (y)$) for every neighbor $v$. Take $D_v (y)$ from round #work($k - 1$)],
[Write the smallest cost and its next hop, for example *5 (E)*.],
[Mark every change. Stop after a round with no change.]))
#let b(x) = table.cell(fill: rgb("#dbe7f6"), strong(x))
#let dv(name, ..c) = [#text(weight: "bold", fill: blue, name) #v(-3pt) #tab((.75fr, 1fr, 1fr, 1fr, 1fr, 1fr), size: .9em, pad: 3.4pt, [*from*], [*A*], [*B*], [*C*], [*D*], [*E*], ..c)]
#grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 9pt,
dv("Round 0: neighbors only", [*A*], [0], [7 (B)], [∞], [∞], [1 (E)], [*B*], [7 (A)], [0], [1 (C)], [∞], [8 (E)], [*C*], [∞], [1 (B)], [0], [2 (D)], [∞], [*D*], [∞], [∞], [2 (C)], [0], [2 (E)], [*E*], [1 (A)], [8 (B)], [∞], [2 (D)], [0]),
dv("Round 1", [*A*], [0], [7 (B)], b[8 (B)], b[3 (E)], [1 (E)], [*B*], [7 (A)], [0], [1 (C)], b[3 (C)], [8 (E)], [*C*], b[8 (B)], [1 (B)], [0], [2 (D)], b[4 (D)], [*D*], b[3 (E)], b[3 (C)], [2 (C)], [0], [2 (E)], [*E*], [1 (A)], [8 (B)], b[4 (D)], [2 (D)], [0]),
dv("Round 2", [*A*], [0], [7 (B)], b[5 (E)], [3 (E)], [1 (E)], [*B*], [7 (A)], [0], [1 (C)], [3 (C)], b[5 (C)], [*C*], b[5 (D)], [1 (B)], [0], [2 (D)], [4 (D)], [*D*], [3 (E)], [3 (C)], [2 (C)], [0], [2 (E)], [*E*], [1 (A)], b[5 (D)], [4 (D)], [2 (D)], [0]),
dv("Round 3 (final values)", [*A*], [0], b[6 (E)], [5 (E)], [3 (E)], [1 (E)], [*B*], b[6 (C)], [0], [1 (C)], [3 (C)], [5 (C)], [*C*], [5 (D)], [1 (B)], [0], [2 (D)], [4 (D)], [*D*], [3 (E)], [3 (C)], [2 (C)], [0], [2 (E)], [*E*], [1 (A)], [5 (D)], [4 (D)], [2 (D)], [0]))
*How to compute one entry.* Node A has two neighbors, B (cost 7) and E (cost 1).
#tab((.9fr, 1.3fr, 2.3fr, 2.3fr, 1.2fr), [*Round*], [*Entry*], [*Via B: 7 + D#sub[B]*], [*Via E: 1 + D#sub[E]*], [*Result*],
[1], [A to C], [#work($7 + 1 &= 8$)], [#work($1 + infinity &= infinity$)], [8 (B)],
[2], [A to C], [#work($7 + 1 &= 8$)], [#work($1 + 4 &= 5$)], [5 (E)],
[3], [A to B], [#work($7 + 0 &= 7$)], [#work($1 + 5 &= 6$)], [6 (E)])
#ans[Changes (the costs are the same in both directions):\
*Round 1:* A–C = 8, A–D = 3, B–D = 3, C–E = 4. *Round 2:* A–C = 5, B–E = 5. *Round 3:* A–B = 6.\
*Round 4:* no change, so the algorithm has *converged* after round 3.]
#trap[Do not use a value that you changed in the *same* round. In round 1, E learns that C costs 4, but A can use this value only in round 2.]
*How to check.* Run Dijkstra from the same node (#see("5.2")): A to B, C, D, E = 6, 5, 3, 1. This is the same as row A in round 3.
#vary[A–B costs *4* instead of 7. All other links stay the same. The changes are now:]
#tab((.8fr, 2.6fr, 3.4fr), [*Round*], [*Changes*], [*Why?*],
[1], [A–C = 5, A–D = 3, B–D = 3, B–E = 5, C–E = 4], [A to C via B: #work($4 + 1 &= 5$) B to E via A: #work($4 + 1 &= 5$), less than 8],
[2], [none: *converged*], [A to C via E: #work($1 + 4 &= 5$) is a *tie*. Next hop is B or E.])
]

#pg(30, dense: true)[
#ex("5.4", "Use the Bellman-Ford equation once", src: "5-16")[Node u has neighbors v, x and w with link costs $c_(u,v) = 2$, $c_(u,x) = 1$ and $c_(u,w) = 5$. For destination z they advertise $D_v (z) = 5$, $D_x (z) = 3$ and $D_w (z) = 3$. Find $D_u (z)$ and the next hop.]
#grid(columns: (1.45fr, 1fr), gutter: 12pt, align: top,
  tab((1.2fr, 1.3fr, 1.6fr, 1.6fr), [*Neighbor*], [*Link cost*], [*Its cost to z*], [*Total*],
  [v], [2], [5], [#work($2 + 5 &= 7$)], [x], [1], [3], [#work($1 + 3 &= 4$)], [w], [5], [3], [#work($5 + 3 &= 8$)]),
  [#ans[#work($D_u (z) &= min(7, 4, 8) \ &= 4$) The next hop is *x*.]
   #trap[x and w advertise the same cost (3). Always add the cost of your own link before you compare.]])

#ex("5.5", "Count-to-infinity", src: "Control Plane p. 25; KR8 slide 5-51")[Undirected costs are x–y 4, y–z 1 and x–z 50. The network has converged, then x–y becomes 60. Use ordinary distance vector without poison reverse, and alternate updates starting with y using z’s old advertisement. List the first four costs to x and the final cost and next hop for y and z.]
#grid(columns: (1fr, 1.9fr), gutter: 10pt, align: horizon,
image("figures/count-to-infinity.png", width: 100%),
steps([Before the change: y reaches x directly (4). z reaches x via y: #work($1 + 4 &= 5$)],
[y sees cost 60 on its link. But z still advertises 5. So y computes #work($1 + 5 &= 6$) via z.],
[z uses y, and y uses z. This is a *routing loop*.],
[Each new message makes the cost grow by 1.]))
#figure-credit[Original topology, cropped: #link("https://gaia.cs.umass.edu/kurose_ross/ppt.php")[Kurose & Ross, 8e slide 5-51]; © 1996–2025 J. F. Kurose and K. W. Ross.]
#tab((1.5fr, .7fr, .7fr, .7fr, .7fr, .6fr, .8fr, .8fr, 1.9fr, .9fr), [*Message*], [1], [2], [3], [4], […], [44], [45], [46], [47],
[New cost to x], [y: 6], [z: 7], [y: 8], [z: 9], [], [z: 49], [y: 50], [z: #work($min(51, 50) &= 50$)], [y: *51*])
#ans[The costs grow slowly: 6, 7, 8, 9, … When y reaches 50, z changes to its direct link (cost 50). Then y uses z with cost #work($1 + 50 &= 51$), and the loop ends. *Bad news travels slow.*]

#ex("5.6", "Which exit does BGP choose?", src: "5-36, 5-37")[Three routes advertise the same prefix. Route A: local preference 90, AS-PATH (AS3), internal cost 2. B: preference 120, AS-PATH (AS2, AS4, AS3), cost 8. C: preference 120, AS-PATH (AS5, AS4, AS3), cost 4. Apply local preference, then shortest AS-PATH, then lowest internal cost. Which exit wins, and at which comparison?]
#tab((1.1fr, 1.4fr, 2.2fr, 1.8fr, 2.2fr), [*Exit router*], [*Local pref.*], [*AS-PATH*], [*Intra-AS cost*], [*Result*],
[A], [90], [AS3 (1 AS)], [2], [out: low preference], [B], [120], [AS2, AS4, AS3 (3 ASes)], [8], [out: higher cost], [C], [120], [AS5, AS4, AS3 (3 ASes)], [4], [*chosen*])
#steps([Local preference: B and C have 120. A is out, even with the shortest AS-PATH.],
[AS-PATH length: B and C both have 3. This is a tie.],
[Hot potato: the intra-AS cost to C (4) is smaller than to B (8).])
#grid(columns: (1fr, 2.7fr), gutter: 12pt, align: top,
  ans[The router chooses exit *C*.],
  trap[If B had an AS-PATH with 2 ASes, B would win at rule 2. The cost 8 would not matter. Slide 5-36 shows *hot potato only*: there the router chooses the near exit even with more AS hops.])

#ex("5.7", "Traceroute over three routers", src: "5-39")[A UDP traceroute crosses three responding routers to a reachable host with no listener on the high UDP destination port. Three probes at each TTL return replies. For TTL 1 through 4, identify the ICMP sender, type and code, and say when probing stops.]
#tab((1fr, 2.4fr, 3.4fr), [*TTL*], [*Where the datagram stops*], [*ICMP message to the source*],
[1, 2, 3], [router 1, router 2, router 3], [TTL expired (type 11, code 0)],
[4], [destination host], [port unreachable (type 3, code 3): stop])
#ans[Four sets of replies. Each set has 3 probes, so the source gets 3 RTT values for each step.]
]

#pg(31)[
#hd("What the link layer does", ref: "6-2 to 6-5")
The link layer transfers a datagram from one node to a *physically adjacent* node over a link. It is implemented in the *network interface card (NIC)*. The data unit is a *frame*.
*Services:* framing, link access, reliable delivery between adjacent nodes (mostly on wireless links), flow control, error detection, error correction, half-duplex and full-duplex.

#hd("Error detection", ref: "6-6 to 6-9")
#tab((1.35fr, 2.9fr, 2.3fr), [*Method*], [*How*], [*What it can do*],
[Single bit parity], [add one bit so that the number of 1s is even (or odd)], [detect an odd number of bit errors],
[Two-dimensional parity], [one parity bit for each row and each column], [detect *and correct* one bit error],
[Internet checksum], [add 16-bit words, flip the bits (#see("3.10"))], [weak; used in TCP, UDP, IPv4],
[*CRC*], [divide by a generator G with XOR], [strong; used in Ethernet and WiFi])
*CRC steps.* G has #work($r + 1 thin "bits"$), so the remainder R has $r$ bits.
#steps([Add $r$ zeros to the data D.], [Put G under the first 1 and XOR. Repeat until the value has at most $r$ bits.], [R = the last $r$ bits (keep zeros on the left). Send D followed by R.], [The receiver divides *all* received bits by G. Remainder 0 = no error detected.])
XOR: equal bits → 0, different bits → 1. There is no carry. CRC detects all burst errors of at most $r$ bits. Example: #see("6.1").

#hd("MAC address and IP address", ref: "6-20, 6-21")
#tab((1.1fr, 2.5fr, 2.6fr), [], [*MAC address*], [*IP address*],
[Size], [48 bits: 1A-2F-BB-76-09-AD], [32 bits (IPv4): 137.196.7.78],
[Layer], [link layer: next hop on the same LAN], [network layer: from source to destination],
[Structure], [*flat* → portable to another LAN], [*hierarchical* → depends on the subnet],
[Like], [Social Security Number], [postal address])

#hd("ARP: Address Resolution Protocol", ref: "6-22, 6-23")
ARP finds the *MAC address* of an interface when its *IP address* is known. It works only inside one LAN. An ARP table entry is ⟨IP address, MAC address, TTL⟩; TTL is typically 20 minutes.
#steps([A looks in its ARP table. If B is not there, A *broadcasts* an ARP query to FF-FF-FF-FF-FF-FF with B’s IP address.], [All nodes on the LAN receive it. Only B replies, directly to A, with its MAC address.], [A stores the entry in its ARP table and sends the frame.])
#say("The destination is in another subnet. Which MAC address does A need?")[The MAC address of the *first-hop router* (gateway). The IP destination is still the remote host. Example: #see("6.6").]

#hd("Switch: self-learning", ref: "6-31 to 6-35")
A switch is *plug-and-play* and *transparent*: hosts do not know it is there. Table entry: ⟨MAC address, interface, TTL⟩.
#tab((2.6fr, 3.4fr), [*For each frame*], [*Action*],
[1. Look at the *source* MAC address], [*learn*: store this address and the incoming interface],
[2. Look at the *destination* MAC address], [],
[  not in the table, or broadcast], [*flood*: send to all interfaces except the incoming one],
[  in the table, other interface], [*forward* only to that interface],
[  in the table, same interface], [*filter*: drop the frame])
#tab((1.2fr, 2.5fr, 2.6fr), [], [*Switch*], [*Router*],
[Layer, address], [link layer, MAC address], [network layer, IP address],
[Table is filled by], [flooding and learning], [routing algorithms],
[Frame], [MAC addresses do not change], [new frame with new MAC addresses],
[Broadcast], [passes through], [stops here])

#hd("What each table stores")
#tab((1fr, 1fr, 1.15fr, 1fr, 1fr), [*ARP table*], [*Switch table*], [*Forwarding table*], [*NAT table*], [*DNS cache*],
[IP → MAC], [MAC → interface], [IP prefix → interface], [public IP, port → private IP, port], [name → IP])
#trap[A switch learns from the *source* address. It never learns from the destination address.]
]

#pg(32)[
#hd("Multiple access protocols (MAC protocols)", ref: "6-11 to 6-19")
#tab((1.45fr, 1.6fr, 1.5fr, 2.4fr), [*Class*], [*Examples*], [*Collisions?*], [*Good and bad*],
[Channel partitioning], [TDMA, FDMA], [no], [good at high load; unused slots are wasted],
[*Random access*], [ALOHA, CSMA, CSMA/CD], [*yes*], [good at low load; collisions at high load],
[Taking turns], [polling, token passing], [no], [overhead, latency, single point of failure])

#hd("ALOHA", ref: "6-13 to 6-15")
#tab((1.1fr, 2.7fr, 1.7fr), [*Type*], [*Rule*], [*Maximum efficiency*],
[Slotted ALOHA], [start only at the beginning of a slot], [#work($1/e &= 0.37$)],
[Pure ALOHA], [start at any time], [#work($1/(2e) &= 0.18$)])
#work($P("one given node") &= p (1 - p)^(N - 1) \ P("any node succeeds") &= N p (1 - p)^(N - 1) \ "best " p &= 1/N$)

#hd("CSMA/CD (Ethernet)", ref: "6-15 to 6-17")
*CSMA:* listen before transmit. *CD* (collision detection): abort the transmission when a collision is detected.
#steps([Channel idle: start to transmit. Channel busy: wait until it is idle.], [No other signal during the whole frame: done.], [Collision detected: abort and send a *jam signal*.], [*Binary exponential backoff:* after the $m$-th collision, choose $K$ at random from #work(${0, 1, …, 2^m - 1}$) Wait #work($K times 512$) bit times. Go back to step 1.])
#work($"waiting time" &= (K times 512)/R \ "efficiency" &= 1/(1 + 5 t_"prop" / t_"trans")$)
#say("Why can collisions still occur with carrier sensing?")[Because of *propagation delay*. Two nodes can both sense an idle channel and start to transmit before the signal of the other node arrives.]
#trap[512 is in *bit times*, not bytes or µs. At 100 Mb/s, #work($512 thin "bit times" &= 5.12 thin "µs"$) At 10 Mb/s, it is 51.2 µs.]

#hd("Ethernet", ref: "6-28, 6-29")
#block(above: 4pt, below: 5pt, grid(columns: (1fr, 1.15fr, 1.15fr, .7fr, 2.3fr, .7fr), stroke: .7pt + blue, ..([preamble\ 8 B], [dest. MAC\ 6 B], [source MAC\ 6 B], [type\ 2 B], [data (IP datagram)\ 46–1500 B], [CRC\ 4 B]).map(x => grid.cell(inset: 4.5pt, align: center, text(9pt, x)))))
*Type* = higher-layer protocol, usually IP. Data shorter than 46 bytes gets padding. Ethernet is *connectionless* (no handshake) and *unreliable* (no ACK or NAK). A frame with a CRC error is dropped. TCP can recover the lost data.

#hd("VLAN: Virtual LAN", ref: "6-36 to 6-39")
One physical switch works as several separate switches. Each VLAN is its own *broadcast domain*. *Why:* less broadcast traffic, better security, and easy change of users. *Port-based VLAN:* each switch port belongs to one VLAN. *Trunk port:* carries frames of several VLANs between switches with an *802.1Q* tag. Traffic between VLANs needs a *router*.
]

#pg(33, dense: true)[
#ex("6.1", "CRC: find the remainder R", kind: "Course", src: "Link Layer p. 9")[Given G = 10111 and D = 1010101. Find R. What does the sender transmit?]
#grid(columns: (1fr, 1.25fr), gutter: 12pt, align: horizon,
steps([G has 5 bits, so #work($r &= 4$) Add 4 zeros: 1010101#strong[0000].], [Put G under the first 1 and XOR. Equal bits give 0, different bits give 1.], [Repeat. Stop when the value has at most 4 bits.], [The last 4 bits are R.]),
block(grid(columns: (auto, auto), column-gutter: 12pt, row-gutter: 4.4pt, 
`1 0 1 0 1 0 1 0 0 0 0`, text(9.2pt)[D with 4 zeros],
`1 0 1 1 1 . . . . . .`, text(9.2pt)[G under the first 1],
`0 0 0 1 0 0 1 0 0 0 0`, text(9.2pt)[XOR result],
`. . . 1 0 1 1 1 . . .`, text(9.2pt)[G under the next 1],
`0 0 0 0 0 1 0 1 0 0 0`, text(9.2pt)[XOR result],
`. . . . . 1 0 1 1 1 .`, text(9.2pt)[G under the next 1],
`0 0 0 0 0 0 0 0 1 1 0`, text(9.2pt)[last 4 bits: *0110*])))
#ans[*R = 0110*. The sender transmits D and R: *1010101 0110*. The receiver divides these 11 bits by G and gets remainder 0.]
#trap[R has exactly $r$ bits: 0110, not 110. The receiver does *not* add zeros again.]

#ex("6.2", "CRC with other numbers", kind: "Practice")[D = 101110 and G = 1001. Find R and the transmitted bits.]
#steps([#work($r &= 3$) Dividend: 101110#strong[000].],
[#work($mono("101110000") " XOR " mono("100100000") &= mono("001010000") \ mono("001010000") " XOR " mono("001001000") &= mono("000011000")$)],
[#work($mono("000011000") " XOR " mono("000010010") &= mono("000001010") \ mono("000001010") " XOR " mono("000001001") &= mono("000000011")$)])
#ans[*R = 011*. Transmit *101110 011*.]
#spread
#grid(columns: (1fr, 1fr), gutter: 14pt, align: top, [
#ex("6.3", "Two-dimensional parity: find the wrong bit", src: "6-7", grouped: true)[The table shows the *received* bits; the bottom row and rightmost column are even parity. Exactly one data bit flipped. Identify its row and column and write its corrected value.]
#tab((1fr, 1fr, 1fr, 1fr, 1.2fr), al: center + horizon, [*1*], [*2*], [*3*], [*4*], [*parity*], [1], [0], [1], [1], [1], [0], [1], [0], [0], [0], [1], [1], [0], [0], [0], [0], [0], [0], [1], [1])
#steps([Count the 1s in each row. Row 2 has one 1 (odd), so row 2 is wrong.], [Count the 1s in each column. Column 3 has one 1 (odd), so column 3 is wrong.], [The wrong bit is where they cross: row 2, column 3.])
#ans[The bit in *row 2, column 3* must be *1*.]
], [
#ex("6.7", "Fill in the switch table", src: "6-33, 6-34", grouped: true)[A, B, C and D use switch ports 1, 2, 3 and 4. The table is empty and no entry expires. In order, frames are A → D, D → A, C → B, B → C and D → broadcast. After each, state the source learned or refreshed, output ports and final table.]
#tab((.4fr, 1.6fr, 1.3fr, 2fr, 2.2fr), pad: 3.2pt, [], [*Frame*], [*Learns*], [*Sends to interface*], [*Why?*],
[1], [A → D], [A: 1], [2, 3, 4 (flood)], [D is not in the table],
[2], [D → A], [D: 4], [1], [A is in the table],
[3], [C → B], [C: 3], [1, 2, 4 (flood)], [B is not in the table],
[4], [B → C], [B: 2], [3], [C is in the table],
[5], [D → broadcast], [D: 4 refreshed], [1, 2, 3 (flood)], [broadcast address])
#ans[Final table: *A: 1, B: 2, C: 3, D: 4*, each with a TTL.]
])

#let step-math(clue, eq) = [#clue #work(eq)]
#ex("6.4", "Slotted ALOHA with 4 nodes", src: "6-14")[Four slotted-ALOHA nodes independently transmit with probability 0.25 in a slot. Find the probability that (a) a specified node succeeds, (b) any one node succeeds, (c) no node transmits and (d) at least two transmit.]
#grid(columns: (1fr, 1fr), gutter: 14pt, align: top, steps([#step-math([(a) Only A transmits:], $P(A) &= 0.25 times 0.75^3 \ &approx 0.1055$)],
[#step-math([(b) Exactly one node:], $P(1) &= 4 times 0.25 times 0.75^3 \ &approx 0.4219$)]), steps(start: 3,
[#step-math([(c) All four silent:], $P(0) &= 0.75^4 \ &approx 0.3164$)],
[#step-math([(d) Collision:], $P(>=2) &= 1 - P(1) - P(0) \ &approx 0.2617$)]))
#ans[(a) *0.105*, (b) *0.422*, (c) *0.316*, (d) *0.262*. With very many nodes, (b) is 0.37.]
]

#pg(34, dense: true)[
#ex("6.6", "A sends a datagram to B through router R", src: "6-24 to 6-26")[A sends an IPv4 datagram to B on the other subnet via R. Use the interface labels below. A knows R’s next-hop IP but has no ARP entry; assume no NAT. (a) Give the IP and MAC source and destination on each link. (b) Which IP does A query by ARP?]
#block(above: 5pt, below: 5pt, grid(columns: (1.25fr, auto, 1.6fr, auto, 1.25fr), gutter: 4pt, align: center + horizon,
 ..([*A*\ 111.111.111.111\ MAC 74-29-9C-E8-FF-55], [—], [*R* left: 111.111.111.110\ MAC E6-E9-00-17-BB-4B\ *R* right: 222.222.222.220\ MAC 1A-23-F9-CD-06-9B], [—], [*B*\ 222.222.222.222\ MAC 49-BD-D2-C7-56-2A]).map(x => if x == [—] { x } else { box(width: 100%, inset: 5pt, radius: 4pt, fill: pale, stroke: .8pt + blue, text(8.8pt, x)) })))
#figure-credit[Redrawn from Link Layer PDF pp. 24–26; only interfaces used by this trace are shown.]
#tab((.8fr, 1.35fr, 1.35fr, 1.6fr, 1.6fr), size: .9em, [*Link*], [*Source IP*], [*Dest. IP*], [*Source MAC*], [*Dest. MAC*],
[A → R], [111.111.111.111], [222.222.222.222], [74-29-9C-E8-FF-55 (A)], [*E6-E9-00-17-BB-4B (R left)*],
[R → B], [111.111.111.111], [222.222.222.222], [*1A-23-F9-CD-06-9B (R right)*], [49-BD-D2-C7-56-2A (B)])
#steps([B’s IP is *not* in A’s subnet, so A sends the frame to its first-hop router.],
[A uses ARP for 111.111.111.110 and gets the MAC address of R’s left interface.],
[R removes the frame, decrements TTL, finds the output link and creates a *new frame*. R uses ARP for B.])
#ans[*IP addresses stay the same. MAC addresses change on every link.* A asks for the MAC address of *R (left)*, not of B.]
#trap[If R were a *switch* (one subnet), A would ask for B’s MAC address.]

#ex("6.5", "CSMA/CD: backoff, frame size, efficiency", src: "6-17")[Use 100 Mb/s and a 512-bit-time backoff slot. (a) After collision 3, list the eligible K and calculate the wait for K = 4. (b) A 2 km cable has propagation speed #work($2 times 10^8 thin "m/s"$) Find the minimum frame size for round-trip collision detection. (c) Estimate efficiency for 1,500-byte frames using the CSMA/CD approximation.]
#grid(columns: (1fr, 1.08fr, 1fr), gutter: 11pt, align: top, steps([(a) #work($m &= 3$): $K$ from ${0, 1, …, 7}$. #work($"Wait" &= 4 times 512 / 10^8 \ &= 20.48 thin "µs"$)]),
steps(start: 2, [(b) #work($t_"prop" &= 2000 / (2 times 10^8) \ &= 10 thin "µs"$) The frame must last at least #work($2 t_"prop" &= 20 thin "µs"$): #work($20 "µs" times 100 "Mb/s" &= 2000 thin "bits"$)]),
steps(start: 3, [(c) #work($t_"trans" &= 12000 / 10^8 \ &= 120 thin "µs"$) #work($"Efficiency" &= 1 / (1 + 5 times 10 / 120) \ &= 0.706$)]))
#ans[(a) *0 to 7*, wait *20.48 µs*. (b) *2,000 bits = 250 bytes*. (c) about *71%*.]
#spread
#grid(columns: (0.54fr, 1fr), gutter: 14pt, align: top, [
#ex("6.8", "Who receives the broadcast in a VLAN?", src: "6-37, 6-38", grouped: true, narrow: true)[Access ports 1 and 3 belong to VLAN 10; port 2 belongs to VLAN 20. Port 4 is a trunk passing VLAN 10 to a second switch. A on port 1 broadcasts an ARP request. (a) Which ports or hosts receive it? (b) How can A reach a host on port 2?]
#ans[Only VLAN 10: port *3* and, through the *trunk*, the VLAN 10 ports of the second switch. Port 2 does *not* receive it. To reach VLAN 20, the traffic must go through a *router*.]
], [
#ex("6.9", "A new laptop opens a Web page", src: "6-44 to 6-47", grouped: true)[A new IPv4 laptop has no cached addresses or configuration. It opens a plain HTTP URL by hostname; the DNS and Web servers are off-subnet. List the protocols from boot to the first HTTP response, and say what each obtains.]
#tab((22pt, 49pt, 1.25fr, 2.1fr), pad: 3.2pt, [], [*Protocol*], [*Question*], [*Result*],
[1], [*DHCP*], [What are my settings?], [IP address, mask, first-hop router, DNS server],
[2], [*ARP*], [What is the MAC address of my router?], [MAC address of the router’s LAN interface],
[3], [*DNS*], [What is the IP address of the site?], [IP address of the Web server],
[4], [*TCP*], [Can we open a connection?], [SYN, SYNACK, ACK],
[5], [*HTTP*], [Please send the page.], [GET request, then 200 OK with the page])
#say("Why is ARP needed before DNS?")[The DNS query must leave the LAN through the router, so the laptop needs the router’s MAC address first.]
])
]
