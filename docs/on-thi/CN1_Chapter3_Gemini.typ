#import "style.typ": *
#set document(title: "Computer Network 1 - Chapter 3 (Crash Course & Exam Reference)")
#show: d => doc-style("Chapter 3", d)

#let pg(l) = context str(query(label(l)).first().location().page())
#let kr(p) = text(8.5pt, weight: "regular", fill: luma(110))[ † \[KR8e PDF p.~#p\]]
#let note-src(x) = text(8.5pt, weight: "regular", fill: luma(110))[ † \[#x\]]
#let cover-line = block(sticky: true, above: 8pt, below: 6pt, text(8.5pt, style: "italic", fill: luma(110))[▾ Cover below this line to solve on your own first, then check each step.])
#let sol-box(body) = block(breakable: true, width: 100%, above: 4pt, below: 14pt, inset: (left: 12pt), stroke: (left: 2pt + blue), outset: (y: 2pt), body)

// Flexible sequence diagram supporting crossing arrows (out-of-order) and side callouts
#let seqd-flex(rows, total-rows: none, h: 27pt, xa: 78pt, xb: 392pt) = {
  let nrows = if total-rows != none { total-rows } else { rows.len() }
  let H = h * nrows + 24pt
  block(breakable: false, width: 470pt, height: H, above: 12pt, below: 12pt, {
    place(dx: xa - 22pt, dy: 0pt, strong[Host A])
    place(dx: xb - 22pt, dy: 0pt, strong[Host B])
    place(line(start: (xa, 16pt), end: (xa, H), stroke: 1.2pt))
    place(line(start: (xb, 16pt), end: (xb, H), stroke: 1.2pt))
    for r in rows {
      let (step, dir, r1, r2, lbl, ok, pos, note) = r
      let y1 = 28pt + r1 * h
      let y2 = 28pt + r2 * h
      let (x1, x2) = if dir == "r" { (xa, xb) } else { (xb, xa) }
      if not ok {
        x2 = x1 + (x2 - x1) * 0.78
        y2 = y1 + (y2 - y1) * 0.78
      }
      let stroke-style = if not ok { (paint: rgb("#b42318"), thickness: 1pt, dash: "dashed") } else { 1pt + black }
      place(line(start: (x1, y1), end: (x2, y2), stroke: stroke-style))
      if ok {
        let d = if dir == "r" { -1 } else { 1 }
        place(polygon(fill: black, (x2, y2), (x2 + d * 6.8pt, y2 - 3.4pt), (x2 + d * 6.8pt, y2 + 3.2pt)))
      } else {
        place(dx: x2 - 5pt, dy: y2 - 6.5pt, text(12pt, weight: "bold", fill: rgb("#b42318"))[✕])
      }
      if step != "" {
        place(dx: 0pt, dy: y1 - 5pt, text(9pt, fill: luma(70))[#step])
      }
      let lx = x1 + (x2 - x1) * pos
      let ly = y1 + (y2 - y1) * pos
      place(dx: lx - 115pt, dy: ly - 10pt, box(width: 230pt, align(center, box(fill: white, inset: (x: 3.5pt, y: 1pt), text(9.5pt, lbl)))))
      if note != "" {
        place(dx: xb + 6pt, dy: y2 - 5pt, text(8.5pt, fill: blue)[#note])
      }
    }
  })
}

#text(23pt, weight: "bold")[Chapter 3: Transport Layer]
#v(2pt)
#text(10.5pt, fill: blue)[Bản học lại từ đầu cấp tốc & tra cứu phòng thi 90 phút (trọng tâm TCP)]

#block(width: 100%, fill: rgb("#f4f7fb"), stroke: 0.7pt + rgb("#c5d6ec"), radius: 4pt, inset: 10pt, above: 10pt, below: 10pt, {
  set text(9.5pt)
  set par(leading: 0.55em)
  [*Lộ trình học cấp tốc từ con số 0 (60–75 phút):* \
  *Chặng 1 — Hiểu TCP đếm byte thế nào:* Mục 3.1 (trang #pg("t1")) → 3.6 & 3.7 (trang #pg("t6")–#pg("t7")). Nắm _socket, port, 4-tuple, Seq, ACK_ và 4 quy tắc tiêu thụ số thứ tự. \
  *Chặng 2 — Tại sao mất gói vẫn truyền tin cậy:* Mục 3.3 (trang #pg("t3"), câu chuyện `rdt 1.0 → 3.0`) → 3.4 & 3.5 (trang #pg("t4")–#pg("t5"), _RTT, pipelining, window, GBN vs SR_) → 3.8 & 3.9 (trang #pg("t8")–#pg("t9"), _TimeoutInterval & fast retransmit_). \
  *Chặng 3 — Hai cái phanh của TCP & đóng/mở kết nối:* Mục 3.10 (trang #pg("t10"), `rwnd` bảo vệ receiver) → 3.12 & 3.13 (trang #pg("t12")–#pg("t13"), `cwnd` bảo vệ mạng, _Slow Start, AIMD, Reno_) → 3.11 (trang #pg("t11"), _3-way handshake, FIN_). \
  *Chặng 4 — Luyện đề tự luận (che lời giải tự vẽ):* Làm phần bài tập từ trang #pg("pb"), ưu tiên Câu 3, 4, 5 của thầy và đồ thị `cwnd`, cuối cùng dò 25 câu điền từ trang #pg("ex-fib").]
})

#tbl(columns: (1.55fr, 0.75fr, 0.95fr),
  [*Dạng câu hỏi trong đề thi (Quick-jump)*], [*Lý thuyết*], [*Bài mẫu & luyện*],
  [TCP Seq/ACK: mất gói, cumulative ACK], [p. #pg("t7"), #pg("t9")], [p. #pg("ex-seq"), #pg("ex-e5")],
  [TCP Seq/ACK: gói đến sai thứ tự (A3 tới trước A2)], [p. #pg("t7"), #pg("t9")], [Exercise 4: p. #pg("ex-e4")],
  [Fast retransmit (3 duplicate ACKs = 4 ACK cùng số)], [p. #pg("t9")], [Exercise 3: p. #pg("ex-e3")],
  [Tính `EstimatedRTT`, `DevRTT`, `TimeoutInterval`], [p. #pg("t8")], [p. #pg("ex-rtt")],
  [Flow control (`rwnd`) vs Congestion control (`cwnd`)], [p. #pg("t10"), #pg("t13")], [p. #pg("ex-flow")],
  [Đọc & tính đồ thị `cwnd` (Slow Start, AIMD, TCP Reno)], [p. #pg("t13")], [Homework 2: p. #pg("ex-cwnd")],
  [Sliding window: Go-Back-N vs Selective Repeat], [p. #pg("t5")], [Exercise 1: p. #pg("ex-gbn")],
  [UDP, Internet checksum 16-bit & 3-way handshake / FIN], [p. #pg("t2"), #pg("t11")], [p. #pg("ex-udp"), #pg("ex-hs")],
  [25 câu điền từ nguyên văn slide (Fill in the blanks)], [Toàn chương], [p. #pg("ex-fib")])

#block(above: 6pt, below: 8pt, {
  set text(9.8pt)
  let toc = (
    ("3.1 Transport services and multiplexing", "t1", "3.8 RTT estimation and timeout", "t8"),
    ("3.2 UDP and Internet checksum", "t2", "3.9 TCP reliable transfer & fast retransmit", "t9"),
    ("3.3 Reliable data transfer (rdt 1.0 → 3.0)", "t3", "3.10 Flow control (rwnd)", "t10"),
    ("3.4 Stop-and-wait and pipelining", "t4", "3.11 Opening and closing a connection", "t11"),
    ("3.5 Go-Back-N and Selective Repeat", "t5", "3.12 Principles of congestion control", "t12"),
    ("3.6 TCP overview and segment structure", "t6", "3.13 TCP congestion control (cwnd)", "t13"),
    ("3.7 TCP sequence numbers and ACKs", "t7", "Questions, worked exercises & 25 blanks", "pb"),
  )
  grid(columns: (1fr, 1fr), column-gutter: 18pt, row-gutter: 5pt,
    ..toc.map(((a1, l1, a2, l2)) => (
      [#a1 #box(width: 1fr, repeat(text(fill: luma(160))[ .])) #pg(l1)],
      [#a2 #box(width: 1fr, repeat(text(fill: luma(160))[ .])) #pg(l2)]
    )).flatten()
  )
})

#text(8.8pt, fill: luma(90))[Notation: `[3-44]` = Transport Layer slide PDF, p. 44; `[3c-12]` = TCP Congestion Control slide PDF, p. 12. Definitions keep the exact slide wording with lecturer keywords in *bold*. `† [KR8e PDF p. N]` = verified in Kurose & Ross 8th Edition PDF, page N (not stated on slides). `† [Derived / Reasoned]` = worked derivation or reasoned answer to a textbook/slide question.]

// ============================================================================
// 3.1
// ============================================================================
#sec([3.1 Transport services and multiplexing], [3-2 to 3-12], lbl: "t1")

*The problem.* An IP address only identifies a machine (like a street address for an apartment building). Inside your laptop, a web browser, a music app and a chat app—called *processes* (running programs)—all use the network at the same time. Once IP delivers a packet to your laptop, how does the operating system hand the data to the right app instead of mixing them up?

#key[Transport layer: #sl[communication between *processes*] #s[3-3]

Network layer: #sl[communication between *hosts*] #s[3-3]
#vn[Tầng network (IP) đưa gói tới đúng máy; tầng transport (TCP/UDP) đưa dữ liệu tới đúng ứng dụng đang chạy trong máy.]]

Transport services and protocols #sl[provide *logical communication* between application processes running on different hosts] #s[3-2]. End systems perform two matching actions:

- *Sender:* #sl[breaks application messages into *segments*, passes to network layer] #s[3-2]
- *Receiver:* #sl[*reassembles* segments into messages, passes to application layer] #s[3-2]

The Internet offers two transport protocols: *TCP* (*Transmission Control Protocol*) and *UDP* (*User Datagram Protocol*) #s[3-5].

#tbl(columns: (1.15fr, 1fr, 1fr), [*Feature*], [*TCP*], [*UDP*],
  [Connection], [Connection setup first], [Connectionless],
  [Delivery], [Reliable, in-order delivery], [Unreliable, unordered delivery],
  [Flow control (protects receiver)], [Yes], [No],
  [Congestion control (protects network)], [Yes], [No],
  [Delay or bandwidth guarantees], [No (neither provides this)], [No (neither provides this)])

== Sockets, ports, multiplexing and demultiplexing

A *socket* is the software "door" through which an application process sends messages into, and reads messages out of, the transport layer#kr[199]. To label these doors, every transport segment header carries a 16-bit *source port number* and a 16-bit *destination port number* (for example, port `80` for HTTP web servers).

- *Multiplexing* as sender: #sl[handle data from multiple *sockets*, add *transport header* (later used for demultiplexing)] #s[3-6]
- *Demultiplexing* as receiver: #sl[use *header info* to deliver received segments to correct *socket*] #s[3-6]
- *UDP:* #sl[demultiplexing using *destination port number* (only)] #s[3-12] — two UDP datagrams from different clients sent to destination port `6428` enter the *same* UDP socket #s[3-10].
- *TCP:* #sl[demultiplexing using *4-tuple*: source and destination IP addresses, and port numbers] #s[3-12] — a web server on port `80` keeps a *separate* TCP socket for each connecting client #s[3-11, 3-12].

// DIAGRAM 1: Multiplexing / Demultiplexing (UDP vs TCP 4-tuple)
#block(breakable: false, width: 470pt, height: 118pt, above: 10pt, below: 10pt, {
  set text(8.8pt)
  // Left panel: UDP
  place(dx: 0pt, dy: 0pt, rect(width: 222pt, height: 114pt, radius: 4pt, stroke: 0.7pt + luma(180), fill: rgb("#fafbfd")))
  place(dx: 8pt, dy: 6pt, text(weight: "bold", fill: blue)[UDP server: checks destination port ONLY])
  place(dx: 8pt, dy: 28pt, rect(width: 96pt, height: 28pt, radius: 3pt, stroke: 0.6pt + luma(140), fill: white)[#align(center + horizon)[From A:9157 \ *dst port = 6428*]])
  place(dx: 8pt, dy: 66pt, rect(width: 96pt, height: 28pt, radius: 3pt, stroke: 0.6pt + luma(140), fill: white)[#align(center + horizon)[From C:5775 \ *dst port = 6428*]])
  place(line(start: (104pt, 42pt), end: (136pt, 58pt), stroke: 0.9pt))
  place(line(start: (104pt, 80pt), end: (136pt, 64pt), stroke: 0.9pt))
  place(polygon(fill: black, (138pt, 59pt), (132pt, 54pt), (131pt, 60pt)))
  place(polygon(fill: black, (138pt, 63pt), (131pt, 62pt), (132pt, 68pt)))
  place(dx: 139pt, dy: 43pt, rect(width: 74pt, height: 36pt, radius: 3pt, stroke: 1pt + blue, fill: rgb("#e6eef8"))[#align(center + horizon)[*Same socket* \ port 6428]])

  // Right panel: TCP
  place(dx: 234pt, dy: 0pt, rect(width: 236pt, height: 114pt, radius: 4pt, stroke: 0.7pt + luma(180), fill: rgb("#fafbfd")))
  place(dx: 242pt, dy: 6pt, text(weight: "bold", fill: blue)[TCP server (IP B, port 80): checks 4-tuple])
  place(dx: 242pt, dy: 28pt, rect(width: 108pt, height: 28pt, radius: 3pt, stroke: 0.6pt + luma(140), fill: white)[#align(center + horizon)[*(A, 9157, B, 80)*]])
  place(dx: 242pt, dy: 66pt, rect(width: 108pt, height: 28pt, radius: 3pt, stroke: 0.6pt + luma(140), fill: white)[#align(center + horizon)[*(C, 9157, B, 80)*]])
  place(line(start: (350pt, 42pt), end: (376pt, 42pt), stroke: 0.9pt))
  place(polygon(fill: black, (378pt, 42pt), (372pt, 39pt), (372pt, 45pt)))
  place(line(start: (350pt, 80pt), end: (376pt, 80pt), stroke: 0.9pt))
  place(polygon(fill: black, (378pt, 80pt), (372pt, 77pt), (372pt, 83pt)))
  place(dx: 379pt, dy: 27pt, rect(width: 82pt, height: 30pt, radius: 3pt, stroke: 1pt + blue, fill: rgb("#e6eef8"))[#align(center + horizon)[*Socket 1* (for A)]])
  place(dx: 379pt, dy: 65pt, rect(width: 82pt, height: 30pt, radius: 3pt, stroke: 1pt + blue, fill: rgb("#e6eef8"))[#align(center + horizon)[*Socket 2* (for C)]])
})

#vn[Nhờ 4-tuple `(src IP, src port, dst IP, dst port)`, dù hai máy A và C ngẫu nhiên chọn trùng `src port = 9157` và cùng gọi lên web server `B:80`, server vẫn tách đúng vào hai socket riêng.]

// ============================================================================
// 3.2
// ============================================================================
#sec([3.2 UDP and Internet checksum], [3-13 to 3-19], lbl: "t2")

*Key term first — RTT (Round-Trip Time):* the time it takes for a small packet to travel from sender to receiver and for a reply to come back#kr[213].

*The problem.* Before sending even 30 bytes of a DNS lookup ("What is the IP of `google.com`?"), TCP must spend one full *RTT* exchanging setup messages. For quick queries or live voice/video calls, waiting for setup or stalled retransmissions hurts more than an occasional lost packet. That is why *UDP (User Datagram Protocol)* exists.

#key[UDP: #sl["*no frills*," "*bare bones*" Internet transport protocol] #s[3-13]

#sl["*best effort*" service, UDP segments may be:] #sl[*lost*] or #sl[delivered *out-of-order* to app] #s[3-13]
#vn[UDP "gửi đi và hy vọng tới nơi": không bắt tay, không đánh số byte, không tự gửi lại. Ứng dụng nào cần tin cậy (như HTTP/3 / QUIC) thì tự cài thêm ở tầng ứng dụng.]]

Why is there a UDP? #s[3-13, 3-14]

- #sl[no *connection establishment* (which can add RTT delay)]
- #sl[simple: no *connection state* at sender, receiver]
- #sl[small *header size*]: only *8 bytes* (`source port #`, `dest port #`, `length` in bytes of UDP segment including header, `checksum`) #s[3-16]#kr[199]
- #sl[no *congestion control*]: #sl[UDP can blast away as fast as desired!]

UDP is *connectionless*: #sl[no *handshaking* between UDP sender, receiver], and #sl[each UDP segment handled *independently* of others] #s[3-13]. Common users: streaming multimedia (loss-tolerant, rate-sensitive), DNS, SNMP, and HTTP/3 (which adds reliability and congestion control at the application layer) #s[3-14].

== Internet checksum (16-bit one's complement) #s[3-17, 3-18]

*The problem.* Noise on a link can flip a `0` to `1` or `1` to `0` inside a segment. Goal: #sl[*detect errors* (i.e., *flipped bits*) in transmitted segment] #s[3-17].

+ Chop the segment (plus pseudo-header#s[3-17]) into *16-bit integers* and add them in binary.
+ *Wraparound:* if addition produces a carry out of the leftmost (most significant) bit, add `1` back to the rightmost bit #s[3-18].
+ *One's complement:* flip every bit (`0 ↔ 1`) of the final sum to obtain the *checksum* placed in the header #s[3-17, 3-18].

#block(breakable: false, above: 10pt, below: 10pt, align(center, {
  set text(font: "Menlo", size: 9.8pt)
  table(columns: (auto, auto, auto), stroke: none, inset: (x: 6pt, y: 3pt), align: (left, right, right),
    text(font: "Arial")[1st 16-bit word], [], [1110 0110 0110 0110],
    text(font: "Arial")[2nd 16-bit word], [+], [1101 0101 0101 0101],
    table.hline(start: 1),
    text(font: "Arial")[Raw sum (carry = 1)], [1], [1011 1011 1011 1011],
    text(font: "Arial")[Wraparound carry], [+], [1],
    table.hline(start: 1),
    text(font: "Arial")[Wrapped 16-bit sum], [], [1011 1011 1011 1100],
    text(font: "Arial")[*Checksum* (flip all bits)], [], [*0100 0100 0100 0011*])
}))

#trap[Mismatch $arrow.r.double$ an error *definitely* occurred. Match $arrow.r.double$ *no error detected*, NOT "guaranteed error-free": if the same bit position flips `0 → 1` in one word and `1 → 0` in the next word, the sum and checksum stay unchanged! #s[3-17, 3-18]]

// ============================================================================
// 3.3
// ============================================================================
#sec([3.3 Principles of reliable data transfer (rdt)], [3-20 to 3-32], lbl: "t3")

*The problem.* IP underneath is unreliable: it can corrupt bits, drop packets completely, or delay them. Yet an application above TCP expects an exact, gap-free copy of what was sent. How do we build a reliable protocol step by step when sender and receiver cannot directly see each other's state #s[3-21]?

#key[The complexity of a reliable data transfer protocol depends strongly on the #sl[characteristics of *unreliable channel* (*lose, corrupt, reorder* data?)] #s[3-21]
#vn[Đừng học thuộc lòng bảng `rdt` một cách rời rạc: hãy xem mỗi phiên bản bị hỏng ở đâu để thấy vì sao cơ chế tiếp theo bắt buộc phải ra đời.]]

== How each `rdt` version breaks and forces the next mechanism

+ *`rdt 1.0` — Perfect channel (no bit errors, no loss)* #s[3-23]: The sender simply wraps data into a packet and sends it; the receiver extracts and delivers it. _What breaks in reality?_ Real links flip bits!
+ *`rdt 2.0` — Channel with bit errors* #s[3-24 to 3-26]: Like a phone listener saying _"OK"_ or _"Please repeat that"_, we add three tools: a *checksum* to spot flipped bits, *ACKs* (*acknowledgements*: #sl[receiver explicitly tells sender that pkt *received OK*]), and *NAKs* (*negative acknowledgements*: #sl[receiver explicitly tells sender that pkt *had errors*]). On a NAK, the sender retransmits.
  - _Fatal flaw of `rdt 2.0`_ #s[3-26]: What if the *ACK or NAK itself* is corrupted in flight? The sender cannot tell whether the receiver already got the data! If the sender retransmits blindly, the receiver might deliver the *same data twice* (a duplicate).
+ *`rdt 2.1` — Handling garbled ACKs/NAKs with sequence numbers* #s[3-26 to 3-28]: Fix: #sl[sender adds *sequence number* to each pkt] (`0`, then `1`, alternating), and #sl[receiver *discards* (doesn’t deliver up) *duplicate* pkt] #s[3-26]. Because `rdt 2.1` sends one packet at a time (*stop-and-wait*), just *two sequence numbers (`0` and `1`)* are enough to distinguish a retransmission of the current packet from the next new packet #s[3-28].
+ *`rdt 2.2` — A NAK-free protocol* #s[3-28, 3-29]: We do not actually need NAK packets! #sl[Instead of NAK, receiver sends *ACK for last pkt received OK*] (explicitly naming `ACK 0` or `ACK 1`). If the sender is waiting for `ACK 1` but receives another `ACK 0` (a *duplicate ACK*), it knows packet `1` failed and retransmits it. *(TCP uses this exact NAK-free duplicate-ACK idea!)*
  - _What still breaks?_ What if a data packet or its ACK *vanishes completely* in a full router queue? Neither side ever speaks again—the connection freezes forever!
+ *`rdt 3.0` — Channels with both bit errors and packet loss* #s[3-29 to 3-32]: Fix: #sl[sender waits "reasonable" amount of time for ACK] using a *countdown timer* #s[3-30]. If no ACK arrives before timeout, the sender retransmits. What if the packet or ACK was merely delayed rather than lost (*premature timeout*)? Retransmission creates a duplicate, *but sequence numbers `0` and `1` already catch and discard it* #s[3-30]!

#tbl(columns: (auto, 1.05fr, 1.2fr), [*Version*], [*New channel problem*], [*New mechanism added (and why)*],
  [`rdt 1.0`], [None (perfect channel)], [None needed],
  [`rdt 2.0`], [Bit errors in data packets], [*Checksum* (detect) + *ACK / NAK* (feedback + resend)],
  [`rdt 2.1`], [ACK or NAK itself is corrupted], [*Sequence numbers `0, 1`* (detect & discard duplicates)],
  [`rdt 2.2`], [Same as `2.1`, eliminating NAK], [*Duplicate ACK* for last good pkt replaces NAK],
  [`rdt 3.0`], [Packets or ACKs can be lost], [*Countdown timer* (timeout triggers retransmission)])

*Three cases that all look identical to the `rdt 3.0` sender* #s[3-31, 3-32]: (1) *data packet lost*, (2) *ACK lost*, or (3) *premature timeout* (packet/ACK delayed). Because the sender cannot see the receiver, it takes the *exact same action* in all three cases: *retransmit when the timer expires*, while the receiver uses sequence numbers to discard any duplicate and re-send the matching ACK.

// ============================================================================
// 3.4
// ============================================================================
#sec([3.4 Stop-and-wait and pipelining], [3-32 to 3-34], lbl: "t4")

*The problem.* `rdt 3.0` is reliable, so why doesn't the Internet use it? Because `rdt 3.0` is *stop-and-wait*: #sl[sender sends *one packet*, then *waits* for receiver response] #s[3-24]. On a fast gigabit link across a continent, pushing the bits onto the wire takes microseconds, while waiting for the ACK across the ocean or country takes milliseconds!

#key[*Utilization* ($U_"sender"$): #sl[fraction of time sender *busy sending*] bits into the channel #s[3-32]
$ U_"sender" = (L \/ R) / ("RTT" + L \/ R) $
#vn[$L$: kích thước gói (*bits*). $R$: tốc độ truyền của link (*bits/s*). $D_"trans" = L / R$ là thời gian đẩy hết các bit của 1 gói lên dây.]]

*Worked example* #s[3-32, 3-33]: Link rate $R = 1 "Gbps" = 10^9 "bits/s"$, one-way propagation delay $= 15 "ms"$ (so $"RTT" = 2 times 15 = 30 "ms"$), packet size $L = 8000 "bits"$ ($1000 "bytes"$).

$ D_"trans" = L / R &= (8000 "bits") / (10^9 "bits/s") = 8 times 10^(-6) "s" = 8 mu"s" = 0.008 "ms" \
  U_"sender" &= (0.008 "ms") / (30 "ms" + 0.008 "ms") = 0.008 / 30.008 approx 0.00027 quad (0.027%) $

#vn[Link 1 Gbps mà sender chỉ thực sự bơm dữ liệu 0.027% thời gian (thông lượng hiệu dụng ~267 kbps), 99.97% thời gian ngồi chờ ACK!]

== Pipelining #s[3-34]

*Fix — Pipelining:* #sl[sender allows multiple, "*in-flight*", *yet-to-be-acknowledged* packets] #s[3-34].
- *3-packet case shown on the slide and textbook* #s[3-34]#kr[225–226]: sending 3 packets back-to-back before waiting triples the busy time per cycle:
  $ U_"sender" = (3 dot L \/ R) / ("RTT" + L \/ R) = 0.024 / 30.008 approx 0.0008 $
  _(Note: slide `[3-34]` prints `.0024` by a decimal typo while writing $3 times 0.00027 = 0.00081$.)_
- *Generalization to $N$ back-to-back packets*#note-src[Derived from 3-34 for window-sizing problems like KR8e P15, PDF p. 301; KR8e pp. 225–226 only shows 3 packets]: assuming no loss and continuous window size $N$,
  $ U_"sender" = min(1, (N dot L \/ R) / ("RTT" + L \/ R)) $

Pipelining requires two upgrades over `rdt 3.0` #s[3-34]: (1) #sl[range of *sequence numbers* must be increased], and (2) #sl[*buffering* at sender and/or receiver].

#trap[Always convert bytes to bits ($1 "byte" = 8 "bits"$), `Gbps` to $10^9 "bits/s"$, and convert both $L/R$ and $"RTT"$ to the *same time unit* (e.g., milliseconds) before adding $"RTT" + L/R$.]

// ============================================================================
// 3.5
// ============================================================================
#sec([3.5 Go-Back-N and Selective Repeat], [3-35 to 3-39], lbl: "t5")

*What is a "window"?* Even with pipelining, a sender cannot blast infinite packets without overwhelming the receiver or network. A *window* of size $N$ is a sliding "permit frame" over the sequence numbers: at any moment, at most $N$ unacknowledged packets may be in flight #s[3-35]#kr[227]. As soon as the oldest packet at the left edge (`base`) is ACKed, the window slides right to admit new packets.

// DIAGRAM 2: Sliding Window Bar
#block(breakable: false, width: 470pt, height: 68pt, above: 8pt, below: 10pt, {
  set text(8.5pt)
  place(dx: 0pt, dy: 18pt, rect(width: 95pt, height: 22pt, fill: rgb("#e8edf3"), stroke: 0.7pt + luma(140))[#align(center + horizon)[Already ACKed]])
  place(dx: 95pt, dy: 18pt, rect(width: 145pt, height: 22pt, fill: rgb("#cfe0f7"), stroke: 1pt + blue)[#align(center + horizon)[*Sent, not yet ACKed* ("in-flight")]])
  place(dx: 240pt, dy: 18pt, rect(width: 115pt, height: 22pt, fill: rgb("#eef4fc"), stroke: 1pt + blue)[#align(center + horizon)[*Usable, not yet sent*]])
  place(dx: 355pt, dy: 18pt, rect(width: 115pt, height: 22pt, fill: white, stroke: 0.7pt + luma(140))[#align(center + horizon)[Not usable yet]])
  // Window bracket on top
  place(line(start: (95pt, 12pt), end: (355pt, 12pt), stroke: 1.1pt + blue))
  place(line(start: (95pt, 12pt), end: (95pt, 16pt), stroke: 1.1pt + blue))
  place(line(start: (355pt, 12pt), end: (355pt, 16pt), stroke: 1.1pt + blue))
  place(dx: 165pt, dy: 0pt, text(weight: "bold", fill: blue)[Sender window of size $N$])
  // Pointers below aligned directly with 95pt, 240pt, 355pt
  place(dx: 92pt, dy: 43pt, text(weight: "bold")[↑ `base`])
  place(dx: 92pt, dy: 55pt, text(fill: luma(90))[(oldest unACKed)])
  place(dx: 237pt, dy: 43pt, text(weight: "bold")[↑ `nextseqnum`])
  place(dx: 352pt, dy: 43pt, text(fill: luma(90))[↑ `base + N`])
})

*The problem when one pipelined packet drops.* Suppose $N = 4$ and packets `0, 1, 2, 3, 4, 5` are sent, but `pkt 2` is lost while `3, 4, 5` arrive intact. Since the transport layer must deliver data to the app *in order*, it cannot hand `3, 4, 5` up yet. Should the receiver throw `3, 4, 5` away to stay ultra-simple (*Go-Back-N*), or save them in a buffer and ask only for `pkt 2` (*Selective Repeat*)?

#key[*Go-Back-N (GBN)*, `timeout(n)`: #sl[retransmit packet n and *all higher seq \# packets in window*] #s[3-35]

*Selective Repeat (SR)*, `timeout`: #sl[retransmits *single unACKed packet* associated with timeout] #s[3-36]]

- *GBN:* uses *cumulative ACK* — #sl[ACK(n): ACKs *all packets up to*, including seq \# n] — and keeps one #sl[timer for *oldest in-flight packet*] #s[3-35]. On out-of-order arrival, the classic GBN receiver discards the packet (needing only `rcv_base`) and re-ACKs the highest in-order packet received so far #s[3-35, 3-36].
- *SR:* #sl[receiver *individually ACKs* all correctly received packets] and #sl[*buffers* packets, as needed, for in-order delivery to upper layer]\; the sender maintains (conceptually) a timer per unACKed packet #s[3-36].

// DIAGRAM 3: Side-by-side GBN vs SR on the exact same loss case (N=4, pkt 2 lost)
#block(breakable: false, width: 470pt, height: 138pt, above: 8pt, below: 10pt, {
  set text(8.2pt)
  // GBN box
  place(dx: 0pt, dy: 0pt, rect(width: 229pt, height: 134pt, radius: 4pt, stroke: 0.7pt + luma(175), fill: rgb("#fafbfd")))
  place(dx: 8pt, dy: 6pt, text(8.5pt, weight: "bold", fill: blue)[Go-Back-N ($N = 4$, `pkt 2` lost) #s[3-36]])
  let pkts = ("0", "1", "2", "3", "4", "5")
  for (i, p) in pkts.enumerate() {
    let x = 9pt + i * 35.5pt
    let bg = if i < 2 { rgb("#d9f2e3") } else if i == 2 { rgb("#fde2e1") } else { rgb("#f2f2f2") }
    let st = if i == 2 { 1pt + rgb("#b42318") } else { 0.6pt + luma(140) }
    place(dx: x, dy: 24pt, rect(width: 31pt, height: 18pt, radius: 2pt, fill: bg, stroke: st)[#align(center + horizon)[pkt #p]])
  }
  place(dx: 9pt, dy: 48pt, box(width: 211pt)[✓ `0, 1` arrive → `ACK 0, ACK 1` (window `[2..5]`)])
  place(dx: 9pt, dy: 63pt, box(width: 211pt)[✕ `2` lost; `3, 4, 5` *discarded* → `ACK 1` sent 3×])
  place(dx: 9pt, dy: 82pt, rect(width: 211pt, height: 43pt, radius: 3pt, fill: rgb("#fff4e5"), stroke: 0.6pt + rgb("#d9822b"), inset: 5pt)[*Timeout(`2`):* resends *`2, 3, 4, 5`* (4 pkts). \ Simple receiver (no buffer), extra resends.])

  // SR box
  place(dx: 241pt, dy: 0pt, rect(width: 229pt, height: 134pt, radius: 4pt, stroke: 0.7pt + luma(175), fill: rgb("#fafbfd")))
  place(dx: 249pt, dy: 6pt, text(8.5pt, weight: "bold", fill: blue)[Selective Repeat ($N = 4$, `pkt 2` lost) #s[3-38]])
  for (i, p) in pkts.enumerate() {
    let x = 250pt + i * 35.5pt
    let bg = if i < 2 { rgb("#d9f2e3") } else if i == 2 { rgb("#fde2e1") } else { rgb("#cfe0f7") }
    let st = if i == 2 { 1pt + rgb("#b42318") } else if i > 2 { 0.9pt + blue } else { 0.6pt + luma(140) }
    place(dx: x, dy: 24pt, rect(width: 31pt, height: 18pt, radius: 2pt, fill: bg, stroke: st)[#align(center + horizon)[pkt #p]])
  }
  place(dx: 250pt, dy: 48pt, box(width: 211pt)[✓ `0, 1` arrive → `ACK 0, ACK 1` (window `[2..5]`)])
  place(dx: 250pt, dy: 63pt, box(width: 211pt)[✕ `2` lost; `3, 4, 5` *buffered* → `ACK 3, 4, 5`])
  place(dx: 250pt, dy: 82pt, rect(width: 211pt, height: 43pt, radius: 3pt, fill: rgb("#e6eef8"), stroke: 0.6pt + blue, inset: 5pt)[*Timeout(`2`):* resends *only `pkt 2`*! \ When `2` arrives, delivers `2..5` together.])
})

#tbl(columns: (auto, 1fr, 1fr), [*Aspect*], [*Go-Back-N (GBN)*], [*Selective Repeat (SR)*],
  [`ACK(n)` meaning], [Cumulative: all packets *up through `n`* arrived], [Individual: *only packet `n`* arrived],
  [Timers at sender], [One timer (for oldest unACKed packet)], [One logical timer per unACKed packet],
  [Out-of-order pkt], [Discarded (or buffered#s[3-35]); re-ACKs last in-order pkt], [Buffered in receiver window and individually ACKed],
  [Trade-off], [Simple receiver, but 1 loss can trigger $N$ resends], [Minimal resends, but complex buffers & timers])

#trap[Do NOT mix up *GBN `ACK(n)`* with *TCP `ACK n`* (Section 3.7): in GBN, `ACK(1)` confirms packet `1` (so the receiver wants packet `2` next) #s[3-35]. In TCP, `ACK 100` means bytes up to `99` arrived and the receiver is asking for *byte `100` next* #s[3-41]!]

== Selective Repeat window-size dilemma #s[3-38, 3-39]

Suppose sequence numbers wrap around `0, 1, 2, 3` (4 numbers) and we mistakenly pick window size $N = 3$ #s[3-39]. The sender transmits `0, 1, 2`; the receiver gets all three, slides its window to expect `[3, 0, 1]`, and sends `ACK 0, ACK 1, ACK 2`. If *all three ACKs are lost*, the sender times out and resends *old `pkt 0`*—which lands right inside the receiver's new window `[3, 0, 1]` and gets accepted as *brand-new data*! To prevent old and new windows from overlapping#kr[235]:

$ "window size" <= ("size of sequence number space") / 2 $

With sequence numbers `0..3` (size 4), the maximum safe SR window size is $4 / 2 = 2$.

// ============================================================================
// 3.6
// ============================================================================
#sec([3.6 TCP overview and segment structure], [3-40], lbl: "t6")

*The problem.* How does the real Internet combine pipelining, cumulative ACKs, out-of-order buffering, receiver protection, and network protection into a single workhorse protocol? That protocol is *TCP*.

#key[TCP provides a #sl[*reliable, in-order* byte steam] with #sl[no "*message boundaries*"] #s[3-40]
#vn[Chú thích đính chính slide: chữ `"byte steam"` trên slide `[3-40]` là lỗi đánh máy gốc của slide; thuật ngữ đúng là *byte stream* (dòng byte liên tục, không giữ ranh giới từng lần `send()` của ứng dụng)#kr[243].]]

Key properties of TCP from slide `[3-40]`:

- *Point-to-point:* #sl[*one sender, one receiver*] (no multicasting).
- *Connection-oriented:* #sl[*handshaking* (exchange of control messages) initializes sender, receiver state before data exchange].
- *Full duplex data:* #sl[*bi-directional* data flow in same connection] (A can send data to B while B sends data to A).
- *MSS (*#sl[*maximum segment size*]*):* the maximum number of *application-layer data bytes* placed in one TCP segment—*excluding* the TCP and IP headers (typically 20 B + 20 B; e.g., on a 1500-byte Ethernet MTU, typical $"MSS" = 1460$ bytes)#kr[240].
- *Cumulative ACKs & Pipelining:* #sl[TCP congestion and flow control set *window size*].
- *Flow controlled:* #sl[sender will not *overwhelm* receiver].

#tbl(columns: (1.05fr, 1.95fr), [*TCP header field (20 B base)*], [*What it does* #s[3-40]#kr[241–242]],
  [Source & destination port (16 + 16 bits)], [Identify the local and remote endpoints for multiplexing/demultiplexing],
  [Sequence number (32 bits)], [Byte-stream number of the *first data byte* in this segment],
  [Acknowledgement number (32 bits)], [Byte-stream number of the *next byte expected* from the other side],
  [`ACK`, `SYN`, `FIN`, `RST` flag bits], [`ACK`: ACK field valid; `SYN`: setup; `FIN`: close; `RST`: reset connection],
  [Receive window `rwnd` (16 bits)], [Flow control: number of free buffer bytes the receiver is willing to accept],
  [Internet checksum (16 bits)], [Detects bit errors across header and payload (mandatory in TCP)])

// ============================================================================
// 3.7
// ============================================================================
#sec([3.7 TCP sequence numbers and ACKs], [3-41], lbl: "t7")

*Start with a concrete 10-byte picture.* Suppose Host A's starting byte number is `100` and it sends two 5-byte chunks: `"HELLO"` (bytes `100..104`) and `"WORLD"` (bytes `105..109`).
- Segment 1 carries bytes `100..104` $arrow.r$ its *Sequence number* is `100` (its *first* byte).
- Segment 2 carries bytes `105..109` $arrow.r$ its *Sequence number* is `100 + 5 = 105`.
- Once Host B receives `"HELLO"` (`100..104`), what byte is B waiting for next? Byte `105` $arrow.r$ B sends *`ACK = 105`*!

#key[*Sequence numbers:* #sl[byte stream "number" of *first byte* in segment’s data] #s[3-41]

*Acknowledgements:* #sl[seq \# of *next byte expected* from other side] (*cumulative ACK*) #s[3-41]
#vn[TCP đánh số từng *byte* dữ liệu chứ không đánh số gói (segment). Nhận xong đến byte `104` thì gửi `ACK = 105` ("tôi đang chờ byte 105 trở đi").]]

For consecutive data segments sent by the *same* host:
$ "Seq"_"next" = "Seq"_"current" + "DataLength"_"current" $

== Which segments consume sequence numbers? (Crucial 4-case rule)

Never assume "every segment without data behaves the same." Check what kind of segment it is:

#tbl(columns: (1.15fr, 0.7fr, 1.55fr), [*Segment type*], [*Seq consumed*], [*Rule for next segment from the same host*],
  [Normal data segment ($L > 0$ bytes)], [*$L$ bytes*], [Next new data segment starts at $"Seq" + L$ #s[3-41]],
  [*Pure ACK* (`SYN=0, FIN=0`, $0$ data bytes)], [*$0$ bytes*], [Consumes *no* sequence number; next data segment keeps the *same* `Seq`#kr[245–246, 298]],
  [*`SYN = 1`* or *`FIN = 1`* control flag ($0$ data)], [*$1$ number*], [Each `SYN` or `FIN` flag consumes *1* sequence number (`SYN` at `Seq = x` gets `ACK = x + 1` #s[3-52]#kr[260–261]\; `FIN` likewise advances by 1 `†`)],
  [*Retransmission* of lost data], [*$0$ new*], [Reuses the *exact original `Seq`* of the missing bytes #s[3-44, 3-45]])

*Piggybacking & pure ACK example (Telnet `'C'`)* #s[3-41]#kr[245–246]: After setup, A's next byte is `42` and B's next byte is `79`. The user on A types `'C'` (1 byte), B echoes `'C'` (1 byte) *while piggybacking `ACK = 43`* in the same segment, and A replies with a pure ACK:

#seqd(steps: true, h: 25pt, (
  ("1", "r", [*Seq = 42*, ACK = 79, data = `'C'` (1 byte)], true),
  ("2", "l", [Seq = 79, *ACK = 43*, data = `'C'` (1 byte)], true),
  ("3", "r", [Seq = 43, *ACK = 80*, no data (pure ACK)], true),
))

#vn[Chú ý Bước 3: gói pure ACK của A ghi `Seq = 43` nhưng chở `0 byte`. Vì pure ACK không tốn số thứ tự, nếu sau đó người dùng gõ thêm chữ `'R'`, gói dữ liệu kế tiếp của A *vẫn bắt đầu tại `Seq = 43`*#kr[298]!]

== Cumulative ACKs and out-of-order segments #s[3-41]

Because TCP ACKs are *cumulative*, `ACK = 600` confirms *every byte up through `599`*. If bytes `600..659` are lost or late while bytes `660..739` arrive early, B *cannot* send `ACK = 740`—it must repeat `ACK = 600` (the first missing byte). What does B do with the early bytes `660..739`? Slide `[3-41]`: #sl[TCP spec doesn’t say, - up to *implementor*]. In practice, TCP receivers *buffer* out-of-order bytes and jump the ACK to `740` once `600..659` arrive#kr[244, 257] (making TCP a *hybrid of GBN and SR*#kr[257]).

#trap[Does data start at $"ISN"$ (*Initial Sequence Number*) or $"ISN" + 1$? If the 3-way handshake (`SYN`) is drawn, `SYN` consumes $"ISN"$, so data starts at $"ISN" + 1$ #s[3-52]. In data-only exam exercises that omit the handshake and say "Host A begins at ISN 500 and sends Segment 1", start Segment 1 at `500` and state: _"Assume handshake is already done and first data byte starts at the given initial sequence number."_]

// ============================================================================
// 3.8
// ============================================================================
#sec([3.8 RTT estimation and timeout], [3-42 to 3-43], lbl: "t8")

*The problem.* How long should TCP wait before declaring a segment lost? The timeout must be #sl[longer than RTT, but RTT varies] with router queueing #s[3-42]:
- #sl[too short: *premature timeout*, unnecessary *retransmissions*] #s[3-42]
- #sl[too long: *slow reaction* to segment loss] #s[3-42]

#key[*Timeout interval:* #sl[EstimatedRTT plus "*safety margin*"] #s[3-43]
$ "TimeoutInterval" = "EstimatedRTT" + 4 dot "DevRTT" $
#vn[`EstimatedRTT` là mức trung bình mượt; `DevRTT` đo độ trồi sụt của mạng. Mạng càng thất thường thì biên an toàn `4 · DevRTT` càng rộng.]]

TCP measures *SampleRTT*: #sl[measured time from *segment transmission* until *ACK receipt*], and must #sl[ignore retransmissions] #s[3-42]. _(Why ignore retransmissions? If a segment was sent twice and one ACK returns, the sender cannot tell whether that ACK answered the original send or the resend, which would distort `SampleRTT`#note-src[Reasoned answer to KR8e P33, PDF pp. 246, 305].)_

+ *Smooth the average* with an *EWMA* (#sl[*exponential weighted moving average*], typical $alpha = 0.125 = 1/8$) #s[3-42]:
  $ "EstimatedRTT"_"new" = (1 - alpha) dot "EstimatedRTT"_"old" + alpha dot "SampleRTT" $
+ *Track variability* with *DevRTT* (#sl[EWMA of SampleRTT *deviation* from EstimatedRTT], typical $beta = 0.25 = 1/4$) #s[3-43]:
  $ "DevRTT"_"new" = (1 - beta) dot "DevRTT"_"old" + beta dot abs("SampleRTT" - "EstimatedRTT"_"new") $

#trap[Order matters! Compute *new* `EstimatedRTT` in Step 1 first, then plug that *new* value (not the old one) into `|SampleRTT - EstimatedRTT|` in Step 2, and remember the absolute value bars when `SampleRTT < EstimatedRTT`.]

// ============================================================================
// 3.9
// ============================================================================
#sec([3.9 TCP reliable data transfer and fast retransmit], [3-43 to 3-45], lbl: "t9")

*The problem.* Retransmission timeouts are relatively coarse and long (often hundreds of milliseconds)#kr[254]. If one segment drops inside a burst of segments, waiting for the clock to run out stalls the stream. Can the receiver tip off the sender early using ACKs alone?

TCP maintains a single retransmission timer, thought of as #sl[for *oldest unACKed segment*] #s[3-43]#kr[250–251]. On a *timeout*, the sender must #sl[retransmit segment that caused timeout] and #sl[restart timer] #s[3-43] (most implementations also double `TimeoutInterval` on consecutive timeouts#kr[252–253]). Meanwhile, the receiver follows four ACK rules (`RFC 5681`) #s[3-44]:

#tbl(columns: (1.25fr, 1.35fr), [*Event at TCP receiver*], [*TCP receiver action* #s[3-44]],
  [In-order segment with expected seq \#; all earlier data already ACKed], [#sl[*delayed ACK*. Wait up to *500ms* for next segment]. If none arrives, send ACK.],
  [In-order segment with expected seq \#; one earlier segment has ACK pending], [#sl[immediately send single *cumulative ACK*], ACKing both in-order segments.],
  [Out-of-order segment with higher-than-expected seq \# (*gap detected*)], [#sl[immediately send *duplicate ACK*, indicating seq. \# of next expected byte].],
  [Segment arrives that partially or completely fills the gap], [#sl[*immediate send ACK*], provided segment starts at the lower end of the gap.])

== Fast retransmit #s[3-45]

#key[*TCP fast retransmit:* #sl[if sender receives 3 additional ACKs for same data ("*triple duplicate ACKs*"), resend *unACKed segment with smallest seq \#*] — *before* the timer expires! #s[3-45]
#vn[Nhận *1 ACK gốc + 3 ACK trùng = 4 ACK cùng một con số* thì gửi lại ngay gói bắt đầu tại con số đó, không cần chờ hết giờ timeout.]]

*Why wait for 3 duplicate ACKs instead of retransmitting on the 1st duplicate ACK?*
- Slide `[3-45]`: #sl[Receipt of three duplicate ACKs indicates *3 segments received after a missing segment* – lost segment is likely. So *retransmit*!]
- Textbook context & reasoning#note-src[KR8e PDF p. 255 notes a gap may come from lost OR reordered segments; full reason is homework P36, PDF p. 305]: A single gap can happen simply because routers *reordered* two packets (one packet took a slightly slower path and is merely late, not lost). Waiting for *three* duplicate ACKs balances speed against false alarms: once three later segments have overtaken the missing one, genuine packet loss is much more likely than minor reordering.

// DIAGRAM 4: Fast Retransmit with 4 separate countable ACK=100 arrows (matching Slide 3-45 & KR8e Fig. 3.37)
#seqd-flex(total-rows: 10.2, h: 19.5pt, xa: 70pt, xb: 325pt, (
  ("", "r", 0.0, 0.55, [Seq = 92, 8 bytes], true, 0.50, [B gets 92..99]),
  ("", "l", 0.9, 1.45, [ACK = 100], true, 0.50, [1st ACK 100 (normal)]),
  ("", "r", 1.8, 2.35, [Seq = 100, 20 bytes (*lost*)], false, 0.48, [gap 100..119!]),
  ("", "r", 2.7, 3.25, [Seq = 120, 15 bytes], true, 0.50, [1st segment after gap]),
  ("", "l", 3.6, 4.15, [ACK = 100], true, 0.50, [duplicate ACK \#1]),
  ("", "r", 4.5, 5.05, [Seq = 135, 6 bytes], true, 0.50, [2nd segment after gap]),
  ("", "l", 5.4, 5.95, [ACK = 100], true, 0.50, [duplicate ACK \#2]),
  ("", "r", 6.3, 6.85, [Seq = 141, 16 bytes], true, 0.50, [3rd segment after gap]),
  ("", "l", 7.2, 7.75, [*ACK = 100*], true, 0.50, [*duplicate ACK \#3* → trigger!]),
  ("", "r", 8.2, 8.85, [*Seq = 100*, 20 bytes (*fast retransmit*)], true, 0.50, [resent before timeout!]),
))

#trap[Count carefully! *3 duplicate ACKs = 4 identical ACKs in total* (the 1st `ACK = 100` acknowledges bytes `92..99` normally; only the *additional* three copies are duplicates). Also, if an earlier ACK (say `ACK = 100`) is lost in flight, *but `ACK = 120` arrives before timeout*, nothing is resent because cumulative `ACK = 120` already confirms everything below `120` #s[3-45]!]

// ============================================================================
// 3.10
// ============================================================================
#sec([3.10 TCP flow control], [3-46 to 3-49], lbl: "t10")

*The problem.* When IP segments arrive at the receiver, TCP places their bytes into a finite *receive buffer* (`RcvBuffer`, e.g., 4096 bytes) until the receiving application calls `read()`. What happens if the #sl[network layer delivers data faster than application layer removes data from *socket buffers*] #s[3-46]? Without a brake, the sender will spill bytes out of the receiver's buffer!

#key[*Flow control:* #sl[*receiver controls sender*, so sender won’t *overflow* receiver’s *buffer* by transmitting too much, too fast] #s[3-48] _(formula:#kr[258])_
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
#vn[`LastByteRcvd - LastByteRead` là lượng byte đã nằm trong buffer nhưng app chưa kịp đọc; phần chỗ trống còn lại chính là `rwnd` (*receive window*).]]

How TCP enforces flow control #s[3-48]:
- #sl[TCP receiver "*advertises*" *free buffer space* in *rwnd* field in TCP header] of every segment it sends back.
- #sl[sender limits amount of *unACKed* ("*in-flight*") data to received *rwnd*]: $"LastByteSent" - "LastByteAcked" <= "rwnd"$#kr[259].
- #sl[guarantees *receive buffer* will not overflow].

*What if the receiver's buffer fills completely (`rwnd = 0`)?* The sender must stop sending normal chunks. _Subtle deadlock trap_#kr[259]: if Host B has no data to send back, B will *not* spontaneously send a segment later when B's app finally empties the buffer, leaving Host A frozen forever! Fix in the TCP spec: when `rwnd = 0`, the sender periodically sends *1-byte data segments* (zero-window probes) so B must send back an ACK carrying the updated nonzero `rwnd`#kr[259].

// DIAGRAM 5: Visual Flow Control (rwnd in RcvBuffer) vs Congestion Control (cwnd in network)
#block(breakable: false, width: 470pt, height: 118pt, above: 10pt, below: 10pt, {
  set text(8.5pt)
  // Sender box
  place(dx: 0pt, dy: 14pt, rect(width: 128pt, height: 78pt, radius: 4pt, stroke: 0.9pt + blue, fill: rgb("#eef4fc"), inset: 6pt)[
    *TCP Sender* \
    In-flight unACKed bytes: \
    `LastByteSent - LastByteAcked` \
    *`<= min(cwnd, rwnd)`*#kr[275]
  ])
  // Arrow to router
  place(line(start: (128pt, 52pt), end: (154pt, 52pt), stroke: 1pt))
  place(polygon(fill: black, (156pt, 52pt), (150pt, 49pt), (150pt, 55pt)))

  // Network / Router queue
  place(dx: 157pt, dy: 14pt, rect(width: 122pt, height: 78pt, radius: 4pt, stroke: 0.9pt + rgb("#b45309"), fill: rgb("#fff8eb"), inset: 6pt)[
    *Network Routers* \
    Shared router queues \
    Protected by *`cwnd`* \
    _(Congestion control)_
  ])
  // Arrow to receiver
  place(line(start: (279pt, 52pt), end: (307pt, 52pt), stroke: 1pt))
  place(polygon(fill: black, (309pt, 52pt), (303pt, 49pt), (303pt, 55pt)))

  // Receiver RcvBuffer
  place(dx: 310pt, dy: 6pt, text(weight: "bold", fill: blue)[Receiver `RcvBuffer` (Flow control)])
  place(dx: 310pt, dy: 22pt, rect(width: 82pt, height: 34pt, fill: rgb("#cfe0f7"), stroke: 0.8pt + blue)[#align(center + horizon)[Buffered data \ _(not yet read)_]])
  place(dx: 392pt, dy: 22pt, rect(width: 78pt, height: 34pt, fill: white, stroke: 0.9pt + blue)[#align(center + horizon)[*Free space* \ *`= rwnd`*]])
  place(dx: 308pt, dy: 61pt, text(7.8pt, fill: luma(80))[↑ `LastByteRead`])
  place(dx: 389pt, dy: 61pt, text(7.8pt, fill: luma(80))[↑ `LastByteRcvd`])
  // Feedback dashed line advertising rwnd (cleanly below Router box)
  place(line(start: (432pt, 108pt), end: (64pt, 108pt), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed")))
  place(line(start: (432pt, 74pt), end: (432pt, 108pt), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed")))
  place(line(start: (64pt, 108pt), end: (64pt, 92pt), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed")))
  place(polygon(fill: blue, (64pt, 92pt), (61pt, 97pt), (67pt, 97pt)))
  place(dx: 162pt, dy: 97pt, box(fill: white, inset: (x: 4pt), text(8pt, fill: blue)[Receiver advertises `rwnd` in TCP header]))
})

#tbl(columns: (auto, 1fr, 1fr), [*Comparison*], [*Flow control* #s[3-48]], [*Congestion control* #s[3c-2, 3c-9]],
  [Who it protects], [*One receiver* (its socket receive buffer)], [*The network* (shared router buffers & links)],
  [Root cause], [One sender transmits faster than one app reads], [Too many sources send too fast for routers],
  [Controlling variable], [*`rwnd`*, advertised by the *receiver* in header], [*`cwnd`*, estimated locally by the *sender*])

The sender must obey *both* brakes simultaneously#kr[275]:
$ "LastByteSent" - "LastByteAcked" <= min("cwnd", "rwnd") $

// ============================================================================
// 3.11
// ============================================================================
#sec([3.11 Opening and closing a TCP connection], [3-49 to 3-53], lbl: "t11")

*The problem.* Why not open a connection with just 2 messages (_"Let's talk"_ → _"OK"_)? In a real IP network with #sl[*variable delays*], #sl[*retransmitted messages*], #sl[*message reordering*], where each side #sl[can’t "see" other side] #s[3-50], a delayed copy of an old connection request `req_conn(x)` can arrive *after* the client has already finished and left! Under a 2-way handshake, the server blindly opens a *half-open connection* (wasting memory with no client on the other end) and may even accept *duplicate old data* `data(x+1)` as fresh data #s[3-51]!

#key[*TCP 3-way handshake:* `SYN` $arrow.r$ `SYNACK` $arrow.r$ `ACK` #s[3-49, 3-52]

Before sending data, client and server #sl[agree to *establish connection*] and #sl[agree on *connection parameters* (e.g., *starting seq \#s*)] #s[3-49].
#vn[Bước 1–2 chưa mang dữ liệu nhưng *mỗi cờ `SYN = 1` tiêu thụ đúng 1 số thứ tự* (`x → x+1`, `y → y+1`). Bước 3 giúp server chắc chắn client thật sự đang sống chứ không phải gói cũ đi lạc.]]

#seqd(h: 27pt, (
  ("1", "r", [`SYNbit = 1, Seq = x` (client chooses ISN `x`, no data)], true),
  ("2", "l", [`SYNbit = 1, Seq = y, ACKbit = 1, ACKnum = x + 1` (no data)], true),
  ("3", "r", [`SYNbit = 0, Seq = x + 1, ACKbit = 1, ACKnum = y + 1` (may carry data)], true),
))

- Receiving `SYNACK(x)` in Step 2 #sl[indicates *server is live*] #s[3-52].
- Receiving `ACK(y)` in Step 3 #sl[indicates *client is live*]\; Step 3 is the *first* segment allowed to carry client-to-server application data (starting at byte `x + 1`) #s[3-52]#kr[260–261].

== Closing a TCP connection #s[3-53]

Because TCP is *full duplex*, closing one direction does not automatically shut the other. Thus, #sl[client, server *each close their side* of connection] #s[3-53]:
- Either side finishes sending and transmits: #sl[send TCP segment with *FIN bit = 1*] #s[3-53].
- The other side confirms: #sl[respond to received FIN with *ACK*] (and #sl[on receiving FIN, ACK can be *combined with own FIN*]) #s[3-53]. Like `SYN`, each `FIN = 1` flag consumes 1 sequence number `†` (after the final ACK, the initiator waits briefly in `TIME_WAIT` in case that last ACK was lost#kr[263]).

// ============================================================================
// 3.12
// ============================================================================
#sec([3.12 Principles of congestion control], [3c-2 to 3c-8], lbl: "t12")

*The problem.* Even if a receiver has gigabytes of free RAM (`rwnd` huge), dozens of hosts pouring packets into one bottleneck router link of capacity $R$ will fill the router's output buffer until delay explodes and packets drop.

#key[*Congestion:* #sl[*too many sources* sending *too much data too fast* for *network* to handle] #s[3c-2]
#vn[Khác hoàn toàn với flow control! Flow control là 1 người nói quá nhanh làm 1 người nghe ghi không kịp; congestion là quá nhiều xe cùng đổ vào 1 ngã tư (router).]]

Two direct symptoms at routers #s[3c-2]:
- #sl[*long delays* (*queueing* in router buffers)]
- #sl[*packet loss* (*buffer overflow* at routers)]

Five fundamental costs / insights of congestion #s[3c-5 to 3c-7]:
+ #sl[*throughput* can never exceed *capacity*] (each of two flows sharing link $R$ gets at most $R/2$) #s[3c-2, 3c-7].
+ #sl[*delay increases* as capacity approached] (queues grow toward infinity near full capacity) #s[3c-2, 3c-7].
+ #sl[*loss/retransmission* decreases effective throughput] (link bandwidth is spent resending dropped packets) #s[3c-4, 3c-7].
+ #sl[*un-needed duplicates* further decreases effective throughput] (long queueing delays trigger premature timeouts, so the link carries two copies of the same packet!) #s[3c-5, 3c-7].
+ #sl[*upstream* transmission capacity / buffering *wasted* for packets lost downstream] (if a packet crosses 3 routers and is dropped at router 4, all work done by routers 1–3 was for nothing!) #s[3c-6, 3c-7].

#tbl(columns: (auto, 1fr, 1fr), [*Control approach*], [*End-to-end* #s[3c-7]], [*Network-assisted* #s[3c-8]],
  [Router feedback], [#sl[no *explicit feedback* from network]], [#sl[*routers* provide *direct feedback*] to hosts],
  [How sender adapts], [#sl[congestion *inferred* from observed *loss, delay*]], [#sl[may indicate *congestion level* or explicitly set *sending rate*]],
  [Examples], [Classic TCP (Tahoe, Reno)], [TCP ECN (*Explicit Congestion Notification*), ATM])

// ============================================================================
// 3.13
// ============================================================================
#sec([3.13 TCP congestion control], [3c-9 to 3c-12], lbl: "t13")

*The problem.* Since classic IP gives *no explicit congestion signal*, how does a TCP sender discover the fastest safe rate? It keeps a local variable *`cwnd`* (*congestion window*) and *probes*: every arriving ACK says "path is delivering packets, grow `cwnd`", while a loss event (timeout or 3 duplicate ACKs) says "a router queue overflowed, cut `cwnd`!"#kr[276]

#key[#sl[*cwnd* is *dynamically adjusted* in response to observed network congestion] #s[3c-9]
$ "TCP sending rate" approx "cwnd" / "RTT" "bytes/sec" $
#vn[Cứ mỗi `RTT` gửi được khoảng `cwnd` byte rồi chờ ACK quay về. Tăng `cwnd` là đạp ga, giảm `cwnd` là đạp phanh.]]

== Three phases and reaction to loss #s[3c-10 to 3c-12]

+ *Slow start* (exponential ramp-up) #s[3c-10]: #sl[when connection begins, increase rate *exponentially*]. Start at `cwnd = 1 MSS`, and increment `cwnd` by `+1 MSS` for *every new ACK received* $arrow.r.double$ #sl[*double* cwnd every *RTT*] (`1 → 2 → 4 → 8 ...`). Summary: #sl[initial rate is *slow*, but ramps up *exponentially fast*].
+ *Transition to Congestion Avoidance* #s[3c-11]: Exponential doubling stops #sl[when *cwnd ≥ ssthresh*] (*slow-start threshold*). From there, TCP grows cautiously (linearly): #sl[increase sending rate by *1 MSS every RTT* until loss detected] (implemented by adding $"MSS" dot ("MSS" / "cwnd")$ per arriving new ACK #s[3c-12]#kr[278]).
+ *Reaction to a loss event (`ssthresh` ALWAYS becomes half of pre-loss `cwnd`!)* #s[3c-11, 3c-12]:
  - First, #sl[on loss event, *ssthresh* is set to *1/2 of cwnd* just before loss event]: $"ssthresh" = "cwnd" / 2$.
  - *If loss is detected by Timeout* (both TCP Tahoe and TCP Reno): set `cwnd = 1 MSS` and return to *Slow start* #s[3c-12].
  - *If loss is detected by 3 duplicate ACKs (TCP Reno — Fast Recovery)* #s[3c-12]#kr[279–281]: set `cwnd = ssthresh + 3` (in MSS, accounting for the 3 segments that triggered the duplicate ACKs) and continue linearly in *Congestion avoidance* rather than dropping to `1 MSS`. _(In older *TCP Tahoe*, both loss types reset `cwnd = 1 MSS`#kr[281].)_

#tbl(columns: (1.05fr, 0.9fr, 0.95fr, 1.1fr), [*Loss event (TCP Reno)*], [*New `ssthresh`*], [*New `cwnd`*], [*Next growth phase* #s[3c-12]],
  [3 duplicate ACKs], [`cwnd / 2`], [`ssthresh + 3 MSS`], [*Fast recovery* → *Congestion avoidance* (`+1`/RTT)],
  [Timeout], [`cwnd / 2`], [`1 MSS`], [*Slow start* (`×2`/RTT until `ssthresh`)])

*Why does TCP Reno cut `cwnd` to roughly half on 3 duplicate ACKs, but all the way to `1 MSS` on a timeout?*
Directly explained in the textbook#kr[279]: receiving duplicate ACKs proves that *the network is continuing to deliver some segments from sender to receiver*, so congestion is mild enough for a moderate cut. By contrast, a timeout means no new ACK arrived before the timer expired, suggesting potentially much more severe congestion, so TCP resets to `1 MSS`.

// DIAGRAM 6: Annotated cwnd curve comparing Slow Start, Congestion Avoidance, Reno Fast Recovery vs Tahoe/Timeout
#block(breakable: false, width: 470pt, height: 150pt, above: 10pt, below: 8pt, {
  set text(8.2pt)
  let gx(r) = 36pt + (r / 15) * 410pt
  let gy(c) = 122pt - (c / 14) * 108pt
  // Grid & axes
  for c in (0, 2, 4, 6, 8, 10, 12) {
    place(line(start: (gx(0), gy(c)), end: (gx(15), gy(c)), stroke: 0.35pt + luma(215)))
    place(dx: 14pt, dy: gy(c) - 4pt, text(fill: luma(90))[#c])
  }
  place(line(start: (gx(0), gy(0)), end: (gx(15), gy(0)), stroke: 0.8pt))
  place(line(start: (gx(0), gy(0)), end: (gx(0), gy(13.5)), stroke: 0.8pt))
  for r in range(1, 16) {
    place(dx: gx(r) - 3pt, dy: 126pt, text(fill: luma(80))[#r])
  }
  place(dx: 175pt, dy: 138pt, text(8.5pt)[Transmission round (RTTs) — `cwnd` in MSS #s[3c-11]#kr[281]])

  // Initial ssthresh = 8 dashed line (rounds 1..8)
  place(line(start: (gx(0.5), gy(8)), end: (gx(8), gy(8)), stroke: (paint: rgb("#b45309"), thickness: 0.8pt, dash: "dashed")))
  place(dx: gx(0.7), dy: gy(8) - 11pt, text(fill: rgb("#b45309"), weight: "bold")[initial `ssthresh = 8`])

  // New ssthresh = 6 dashed line (rounds 8..13)
  place(line(start: (gx(8), gy(6)), end: (gx(15), gy(6)), stroke: (paint: rgb("#b45309"), thickness: 0.8pt, dash: "dashed")))
  place(dx: gx(11.4), dy: gy(6) + 3pt, text(fill: rgb("#b45309"), weight: "bold")[new `ssthresh = 12/2 = 6`])

  // Tahoe dashed curve after round 8
  let tahoe = ((8,12),(9,1),(10,2),(11,4),(12,6),(13,7),(14,8),(15,9))
  for i in range(tahoe.len() - 1) {
    let (a, b) = (tahoe.at(i), tahoe.at(i + 1))
    place(line(start: (gx(a.at(0)), gy(a.at(1))), end: (gx(b.at(0)), gy(b.at(1))), stroke: (paint: luma(140), thickness: 0.9pt, dash: "dotted")))
  }
  place(dx: gx(9.15), dy: gy(0.95), text(7.8pt, fill: luma(105))[Tahoe drops to 1])

  // Reno solid curve
  let reno = ((1,1),(2,2),(3,4),(4,8),(5,9),(6,10),(7,11),(8,12),(9,9),(10,10),(11,11),(12,12),(13,1),(14,2),(15,4))
  for i in range(reno.len() - 1) {
    let (a, b) = (reno.at(i), reno.at(i + 1))
    place(line(start: (gx(a.at(0)), gy(a.at(1))), end: (gx(b.at(0)), gy(b.at(1))), stroke: 1.2pt + blue))
  }
  for p in reno {
    place(dx: gx(p.at(0)) - 2pt, dy: gy(p.at(1)) - 2pt, circle(radius: 2pt, fill: blue))
  }
  // Phase annotations cleanly separated
  place(dx: gx(1.7), dy: gy(4.8), text(fill: blue, weight: "bold")[Slow start (`×2`)])
  place(dx: gx(3.8), dy: gy(10.8), text(fill: blue, weight: "bold")[Congestion avoidance (`+1`)])
  place(dx: gx(6.3), dy: gy(13.3), text(fill: rgb("#b42318"), weight: "bold")[3 dup ACKs → Reno `6+3 = 9`])
  place(dx: gx(12.2), dy: gy(12.8), text(fill: rgb("#b42318"), weight: "bold")[Timeout → `1`])
})

*AIMD (*#sl[*Additive Increase Multiplicative Decrease*]*)* #s[3c-10, 3c-11]:
- *Additive Increase:* #sl[increase sending rate by *1 MSS* every RTT until loss detected] (linear climb).
- *Multiplicative Decrease:* #sl[*cut* sending rate *in half* at each loss event] (on triple duplicate ACKs#kr[282]).
Together they produce the classic #sl[AIMD *sawtooth* behavior: *probing* for bandwidth] #s[3c-11].

#trap[Two classic `cwnd` mistakes: (1) *"Slow start grows slowly"* — FALSE: it starts at a small value (`1 MSS`) but grows *exponentially* (`×2` per RTT)! (2) *"On loss, `ssthresh` is halved from old `ssthresh`"* — FALSE: `ssthresh` is set to *half of `cwnd` at the moment of loss*, never half of the previous `ssthresh`! _(Also note: inside the detailed FSM `[3c-12]`, `cwnd` inflates to `ssthresh + 3` during fast recovery and deflates to `ssthresh` when the new ACK arrives#kr[279–280]\; in Kurose & Ross round-by-round plots `[3c-13]`, the post-loss round is plotted at `ssthresh + 3` and grows `+1` per round from there#kr[281].)_]

// ============================================================================
// PART II: QUESTIONS AND EXERCISES
// ============================================================================
#sec([Questions and worked exercises], [Exam practice], lbl: "pb")

== Exam formula for full-marks English explanations (2–3 sentences)

+ *Answer:* state the exact number, protocol, or Yes/No right in the first words.
+ *Evidence:* plug in the specific bytes/numbers from the question.
+ *Rule:* name the transport-layer rule that links the evidence to your answer.

*Model template.* _"The ACK number is *600*. Segment 3 delivers bytes 660–739, while bytes 600–659 have not arrived yet. Because TCP uses *cumulative ACKs*, Host B must keep requesting the first missing byte, 600."_

#vn[Công thức ăn trọn điểm tự luận tiếng Anh: *Đáp án → Số liệu đề cho → Quy tắc TCP*. Chỉ cần 2–3 câu gãy gọn, đúng từ khóa của thầy.]

== 1. TCP, UDP, sockets and checksum #label("ex-udp")

#q[Multiple choice 1.][Two clients connect to the same web server on port 80. How does the server separate their incoming TCP segments?
  #linebreak() A. Destination port only #h(1em) B. Source IP only #h(1em) C. All four values of the 4-tuple #h(1em) D. Sequence number][*C.* Both clients send to the same destination IP and destination port `80`. TCP uses the full *4-tuple* `(source IP, source port, destination IP, destination port)` to direct each client's segments to its own socket #s[3-11, 3-12].]

#q[Explain 1.][Why does DNS use UDP instead of TCP?][*DNS uses UDP to avoid connection-setup delay.* A DNS query fits in a single small packet and needs an immediate reply. Unlike TCP, UDP requires *no 3-way handshake*, saving one full RTT before the query is sent, and adds only an 8-byte header #s[3-13, 3-16]. If a query is lost, the DNS application simply retries on its own.]

#q[Explain 2.][Why can a live video call run over UDP even though UDP loses packets?][*Live video is delay-sensitive but loss-tolerant* #s[3-14]. One lost UDP packet causes only a brief visual glitch, whereas waiting an extra RTT for TCP retransmission and strict in-order delivery would freeze playback and add unacceptable lag. UDP also has no congestion control throttling its target bit rate #s[3-13].]

#q[Short exercise (Checksum).][Compute the 8-bit Internet checksum of `1101 0101` and `0110 1110`. If the receiver recomputes the checksum and it matches, is the packet guaranteed error-free?][*Step 1 (Add):* `1101 0101 + 0110 1110 = 1 0100 0011` (carryout `= 1`). *Step 2 (Wraparound):* `0100 0011 + 1 = 0100 0100`. *Step 3 (Flip bits):* *`1011 1011`*. \
*No, it is not guaranteed error-free.* The Internet checksum detects any single-bit flip, but two compensating bit flips in the same column can leave the sum unchanged #s[3-17, 3-18].]

== 2. Recipe & drills: TCP sequence numbers and ACKs #label("ex-seq")

*5-step recipe to draw any TCP data exchange from a word problem:*
+ *Check the starting rule:* If `SYN` is not mentioned and Segment 1 starts sending data immediately, write _"Assume data begins at the given ISN (handshake omitted)"_ and state _"Assume the receiver buffers out-of-order segments."_
+ *Track two scratch numbers per host:* `NextSeq` (next new byte *I* will send) and `Expect` (next in-order byte *I am waiting for* from the other side). Initially, `NextSeq_A = ISN_A, Expect_A = ISN_B` (and vice versa).
+ *When sending $L$ bytes of new data:* label arrow `Seq = NextSeq, ACK = Expect, Data = L`, then update `NextSeq = NextSeq + L`. *(Pure ACK with $0$ bytes: `NextSeq` does NOT change! Retransmission: reuse old `Seq`!)*
+ *When an in-order segment `[Seq .. Seq + L - 1]` arrives:* update receiver's `Expect` across the new bytes *plus any contiguous bytes already sitting in the receiver's buffer*.
+ *When an out-of-order segment arrives (`Seq > Expect`):* buffer `[Seq .. Seq + L - 1]`, *keep `Expect` unchanged* at the missing byte, and immediately send a duplicate ACK with `ACK = Expect`.

#q[Multiple choice 2.][Host A sends three 50-byte TCP segments with `Seq = 100, 150, 200`. Segment `150` is lost; `100` and `200` arrive. Which ACK number does Host B send when segment `200` arrives?
  #linebreak() A. 100 #h(1.5em) B. 150 #h(1.5em) C. 200 #h(1.5em) D. 250][*B (`ACK = 150`).* Segment `100` delivered bytes `100–149`, while bytes `150–199` are missing. Because TCP ACKs are cumulative and name the *next expected in-order byte*, B must send duplicate `ACK = 150` #s[3-41, 3-44].]

#q[Lecturer's Exercise 2 (Short answer).][Host A sends two TCP segments back-to-back to Host B with `Seq = 90` and `Seq = 110`. (a) How much data is in the first segment? (b) The first segment is lost, but the second arrives at B. What ACK number does B send?][*(a) 20 bytes.* Segment 1 starts at byte `90` and Segment 2 starts immediately after it at byte `110`, so Segment 1 carries $110 - 90 = 20$ bytes (bytes `90–109`) #s[3-41]. \
*(b) `ACK = 90`.* Since Segment 1 was lost, B is still missing byte `90`. TCP uses cumulative ACKs, so upon receiving out-of-order Segment 2 (`Seq = 110`), B immediately sends `ACK = 90`, the next expected byte #s[3-41, 3-44].]

#q[Guided worked example (Timeout retransmission & buffered jump).][*Given:* `ISN_A = 200`, `ISN_B = 700` *(assume data starts at ISN and B buffers out-of-order segments)*. Step 1: A sends 50 B. Step 2: B replies with 30 B. Step 3: A sends 40 B (lost) and 60 B back-to-back. Step 4: B responds to the arriving 60 B segment with no data. Step 5: A retransmits the lost 40 B segment. Step 6: B acknowledges with no data. Trace all 6 steps and explain Steps 4–6.][
  #seqd(h: 23pt, (
    ("1", "r", [Seq = 200, ACK = 700, 50 bytes], true),
    ("2", "l", [Seq = 700, ACK = 250, 30 bytes], true),
    ("3", "r", [Seq = 250, ACK = 730, 40 bytes (lost)], false),
    ("3", "r", [Seq = 290, ACK = 730, 60 bytes], true),
    ("4", "l", [Seq = 730, ACK = 250, 0 bytes (dup ACK)], true),
    ("5", "r", [Seq = 250, ACK = 730, 40 bytes (timeout resend)], true),
    ("6", "l", [Seq = 730, ACK = 350, 0 bytes], true),
  ))
  - *Why is Step 4 `ACK = 250`?* Bytes `290–349` arrived, creating a gap at missing bytes `250–289`. B buffers `290–349` and immediately sends duplicate `ACK = 250` #s[3-44]. *(Step 4 has 0 data bytes, so B's `Seq` stays `730` in Step 6!)*
  - *Is Step 5 a fast retransmit?* *No.* Host A received only *one* duplicate `ACK = 250` (fast retransmit requires *three* duplicate ACKs #s[3-45]), so A retransmits after a *timeout*.
  - *Why does Step 6 jump to `ACK = 350` instead of `290`?* Step 5 fills the missing bytes `250–289`. Combined with bytes `290–349` already buffered from Step 3, B now has all in-order bytes up through `349`, so it asks for byte `350` next.
]

#q[Multiple choice 3 (Fast retransmit trap).][Host A receives four back-to-back segments carrying `ACK = 500`, `ACK = 500`, `ACK = 500`, `ACK = 500`. What does Host A do immediately?
  #linebreak() A. Sends new data only #h(0.8em) B. Fast-retransmits the segment with `Seq = 500` #h(0.8em) C. Waits for timeout #h(0.8em) D. Resets connection][*B.* The first `ACK = 500` is a normal cumulative ACK; the next three are *triple duplicate ACKs* (`1 + 3 = 4`), triggering an immediate *fast retransmit* of the oldest unACKed segment (`Seq = 500`) without waiting for timeout #s[3-45].]

== 3. Lecturer's Exercise 3 — Fast retransmit in an 8-step exchange #label("ex-e3")

*Problem statement (20 marks — self-test prompt).* A TCP connection is established between Host A and Host B, and *both hosts begin with an initial sequence number of `0`* (data starts at `0`).
- *Step 1:* Host A sends Segment 1 (`A1`) with `20 bytes` of data.
- *Step 2:* After receiving `A1`, Host B sends Segment 1 (`B1`) with `10 bytes` of data (starting at B's ISN `0`) and an ACK.
- *Step 3:* After receiving `B1`, Host A sends Segments 2 and 3 (`A2, A3`) simultaneously, `30 bytes` each, with ACKs.
- *Step 4:* After receiving `A2` and `A3`, Host B sends Segments 2 and 3 (`B2, B3`) simultaneously, `20 bytes` each, with ACKs. *Segment `B3` is lost in transit.*
- *Step 5:* After receiving `B2` (`B3` lost), Host A sends Segment 4 (`A4`) with `40 bytes` of data and an ACK.
- *Step 6:* After receiving `A4`, Host B sends Segment 4 (`B4`) with `30 bytes` of data and an ACK.
- *Step 7:* After receiving `B4`, Host A sends Segments 5, 6, and 7 (`A5, A6, A7`) simultaneously, `20 bytes` each, with ACKs.
- *Step 8:* Upon receiving `A5, A6, A7`, Host B transmits a segment *immediately*.
*Questions:* *(a)* Which segment does Host B send immediately in Step 8, and why? (5 marks) *(b)* Draw all 8 steps showing `Seq`, `ACK`, and `Data size` for every packet. (15 marks)

#cover-line
#sol-box[
  #block(sticky: true)[*Assumptions:* Handshake is omitted so first data bytes start at `ISN_A = 0, ISN_B = 0`; receivers buffer out-of-order data.]

  #seqd(h: 23.5pt, (
    ("1", "r", [A1: Seq = 0, ACK = 0, 20 B], true),
    ("2", "l", [B1: Seq = 0, ACK = 20, 10 B], true),
    ("3", "r", [A2: Seq = 20, ACK = 10, 30 B], true),
    ("3", "r", [A3: Seq = 50, ACK = 10, 30 B], true),
    ("4", "l", [B2: Seq = 10, ACK = 80, 20 B], true),
    ("4", "l", [B3: Seq = 30, ACK = 80, 20 B (*lost*)], false),
    ("5", "r", [A4: Seq = 80, ACK = 30, 40 B (1st ACK 30)], true),
    ("6", "l", [B4: Seq = 50, ACK = 120, 30 B], true),
    ("7", "r", [A5: Seq = 120, ACK = 30, 20 B (dup \#1)], true),
    ("7", "r", [A6: Seq = 140, ACK = 30, 20 B (dup \#2)], true),
    ("7", "r", [A7: Seq = 160, ACK = 30, 20 B (dup \#3)], true),
    ("8", "l", [*B3 resent:* Seq = 30, ACK = 180, 20 B], true),
  ))

  *Model Answer for (a):* *Host B immediately retransmits Segment 3 (`B3`, `Seq = 30`, `20 bytes`), carrying updated `ACK = 180`.* Because `B3` (bytes `30–49`) was lost in Step 4, `A4` in Step 5 sent the original `ACK = 30`, and `A5, A6, A7` in Step 7 delivered *three additional duplicate ACKs* for byte `30`. Receiving triple duplicate ACKs triggers *TCP fast retransmit*, so Host B resends the oldest unACKed segment (`Seq = 30`) immediately without waiting for timeout #s[3-45].

  *Common exam sub-question — Why does `B4` in Step 6 use `Seq = 50` instead of `30`?* In Step 6, Host B does not know yet that `B3` (`30–49`) was lost (`A4` only acknowledged `B2`, bytes `10–29`). Since `30–49` are already in flight, B's next unsent byte is $30 + 20 = 50$.
]

== 4. Lecturer's Exercise 4 — Out-of-order delivery (`A3` arrives before `A2`) #label("ex-e4")

*Problem statement (20 marks — cover below and draw the 7-step diagram yourself first!).* Host A and Host B establish a TCP connection with independent initial sequence numbers *`ISN_A = 500`* and *`ISN_B = 1200`*.
- *Step 1:* Host A transmits Segment 1 (`A1`) with a payload of `100 bytes`.
- *Step 2:* Upon receiving `A1`, Host B replies with Segment 1 (`B1`) carrying `50 bytes` of data and an ACK for A's data.
- *Step 3:* Host A receives `B1` and transmits Segments 2 and 3 (`A2` and `A3`) back-to-back with payload sizes `60 bytes` and `80 bytes`, respectively, both carrying ACKs for B's data.
- *Step 4:* Due to network routing, *`A3` arrives at Host B before `A2`*. Host B *buffers `A3`* and immediately sends a duplicate ACK with *no data* (`0 bytes`).
- *Step 5:* `A2` subsequently arrives at Host B. Host B then sends Segment 2 (`B2`) with `40 bytes` of data, acknowledging all in-order data received from Host A up to that point.
- *Step 6:* Host A receives `B2` and sends Segment 4 (`A4`) with a payload of `120 bytes`.
- *Step 7:* Host B receives `A4` and responds with Segment 3 (`B3`) carrying `60 bytes` of data and an updated ACK.
*Questions:* *(a)* In Step 4, what exact ACK number does Host B send when `A3` arrives before `A2`? (5 marks) *(b)* Draw the 7-step sequence timing diagram showing `Seq`, `ACK`, and `Data size` on every arrow. (15 marks)

#cover-line
#sol-box[
  *Assumptions:* First data bytes start at `ISN_A = 500` and `ISN_B = 1200` (handshake omitted); as stated in Step 4, Host B buffers out-of-order segments.

  *Model Answer for (a):* *`ACK = 600`.* Segment `A1` delivered bytes `500–599`, so Host B is waiting for byte `600` next. Although `A3` arrives in Step 4 with bytes `660–739`, bytes `600–659` (`A2`) have not arrived yet. Because TCP uses *cumulative ACKs*, B buffers `A3` and immediately sends a duplicate ACK requesting the first missing byte, `600` #s[3-41, 3-44].

  *7-step crossing-arrow timing diagram for (b):* Notice `A2` leaves A *before* `A3` in Step 3, crosses in flight, and lands at B in Step 5 *after* B's Step 4 pure ACK!

  #seqd-flex(total-rows: 9.7, h: 22pt, xa: 74pt, xb: 342pt, (
    ("Step 1", "r", 0.0, 0.7, [A1: Seq = 500, ACK = 1200, 100 B], true, 0.50, [B gets 500..599]),
    ("Step 2", "l", 0.9, 1.6, [B1: Seq = 1200, ACK = 600, 50 B], true, 0.50, [A gets 1200..1249]),
    ("Step 3", "r", 1.80, 5.20, [A2: Seq = 600, ACK = 1250, 60 B *(delayed)*], true, 0.35, [arrives Step 5!]),
    ("",       "r", 3.10, 3.70, [A3: Seq = 660, ACK = 1250, 80 B *(arrives 1st)*], true, 0.58, [B buffers 660..739]),
    ("Step 4", "l", 4.00, 4.65, [B (pure ACK): Seq = 1250, *ACK = 600*, 0 B], true, 0.50, [gap 600..659]),
    ("Step 5", "l", 5.60, 6.30, [B2: Seq = 1250, *ACK = 740*, 40 B], true, 0.50, [A2 fills gap → 740!]),
    ("Step 6", "r", 6.65, 7.35, [A4: Seq = 740, ACK = 1290, 120 B], true, 0.50, [B gets 740..859]),
    ("Step 7", "l", 7.70, 8.40, [B3: Seq = 1290, ACK = 860, 60 B], true, 0.50, [confirms up to 859]),
  ))

  #tbl(columns: (auto, auto, auto, auto, auto, 1fr), [*Step*], [*Pkt*], [*Seq*], [*ACK*], [*Data*], [*Step-by-step check*],
    [1], [`A1`], [`500`], [`1200`], [`100`], [Bytes `500..599` → `NextSeq_A = 600`, `B expects 600`],
    [2], [`B1`], [`1200`], [`600`], [`50`], [Bytes `1200..1249` → `NextSeq_B = 1250`, `A expects 1250`],
    [3], [`A2`], [`600`], [`1250`], [`60`], [Bytes `600..659` sent first, delayed in network],
    [3], [`A3`], [`660`], [`1250`], [`80`], [Bytes `660..739` ($600 + 60 = 660$); arrives at B before `A2`],
    [4], [`ACK`], [`1250`], [*`600`*], [`0`], [Pure ACK ($0$ B) consumes *0* seq numbers → `NextSeq_B` stays `1250`!],
    [5], [`B2`], [`1250`], [*`740`*], [`40`], [`A2` fills `600..659` + buffered `660..739` → `ACK = 740`; `B2` still starts at `1250`],
    [6], [`A4`], [`740`], [`1290`], [`120`], [$1250 + 40 = 1290$; A sends bytes `740..859`],
    [7], [`B3`], [`1290`], [`860`], [`60`], [$740 + 120 = 860$; B sends bytes `1290..1349`])
]

== 5. Lecturer's Exercise 5 — Multi-segment bursts & lost segment #label("ex-e5")

*Problem statement (20 marks — self-test prompt).* Host A and Host B establish a TCP connection with *`ISN_A = 100`* and *`ISN_B = 300`* *(assume data starts at ISN and Host B buffers out-of-order segments)*.
- *Step 1:* Host A sends Segment 1 (`A1`) with `40 bytes` of data.
- *Step 2:* Host B acknowledges `A1` by returning Segment 1 (`B1`) with `30 bytes` of data.
- *Step 3:* Host A receives `B1` and transmits a burst of 3 segments (`A2, A3, A4`) carrying `50 bytes`, `50 bytes`, and `100 bytes`.
- *Step 4:* Host B receives all 3 segments and sends *one single cumulative ACK* inside Segment 2 (`B2`), which carries `40 bytes` of B's own data.
- *Step 5:* Host A receives `B2` and sends Segments 5 and 6 (`A5, A6`) simultaneously, `80 bytes` each.
- *Step 6:* *`A5` is lost in transit*, while `A6` arrives at Host B. Host B sends an immediate pure ACK (`0 bytes`).
- *Step 7:* Host A receives B's Step 6 ACK and retransmits `A5` (`80 bytes`).
*Questions:* *(a)* What ACK number does Host B send in Step 6? (5 marks) *(b)* Construct the full 7-step packet trace table showing `Seq`, `ACK`, and `Data size` (and state what ACK B will send after Step 7 arrives). (15 marks)

#cover-line
#sol-box[
  *Model Answer for (a):* *`ACK = 340`.* After Steps 1 and 3, Host B received $40 + 50 + 50 + 100 = 240$ bytes from `100` up through `339`. In Step 5, `A5` (bytes `340–419`) is lost while `A6` (bytes `420–499`) arrives. Because TCP ACKs are cumulative, B buffers `A6` and immediately sends duplicate `ACK = 340` asking for missing byte `340` #s[3-41, 3-44].

  #tbl(columns: (auto, auto, auto, auto, auto, 1fr), [*Step*], [*Pkt*], [*Seq*], [*ACK*], [*Data*], [*Reasoning*],
    [1], [`A1`], [`100`], [`300`], [`40`], [Bytes `100..139` → `B expects 140`],
    [2], [`B1`], [`300`], [`140`], [`30`], [Bytes `300..329` → `A expects 330`],
    [3], [`A2`], [`140`], [`330`], [`50`], [Bytes `140..189`],
    [3], [`A3`], [`190`], [`330`], [`50`], [Bytes `190..239`],
    [3], [`A4`], [`240`], [`330`], [`100`], [Bytes `240..339` → `NextSeq_A = 340`],
    [4], [`B2`], [`330`], [`340`], [`40`], [One cumulative ACK confirms `A2, A3, A4`; B sends `330..369`],
    [5], [`A5` (lost)], [`340`], [`370`], [`80`], [Bytes `340..419` lost; $330 + 40 = 370$],
    [5], [`A6`], [`420`], [`370`], [`80`], [Bytes `420..499` buffered at B],
    [6], [`ACK`], [`370`], [*`340`*], [`0`], [Gap at `340..419` → immediate duplicate pure `ACK = 340`],
    [7], [`A5` resent], [`340`], [`370`], [`80`], [Retransmission reuses original `Seq = 340`!])

  *After Step 7 arrives at B:* `A5` fills `340..419`; together with buffered `A6` (`420..499`), B's next ACK jumps to *`ACK = 500`*. *(Note: in a real TCP stack, 1 duplicate ACK in Step 6 does not trigger fast retransmit—Step 7 occurs upon `A5`'s timeout.)*
]

== 6. Opening and closing a connection (Handshake & FIN) #label("ex-hs")

#q[Worked exercise (3-way handshake).][Client chooses `x = 1000` and server chooses `y = 4000`. Write the flag bits, `Seq`, and `ACKnum` of all 3 handshake segments, plus the `Seq` of the client's first 50-byte data segment sent afterward.][
  1. Client $arrow.r$ Server: *`SYN = 1, ACK = 0, Seq = 1000`* ($0$ data bytes; `SYN` consumes seq `1000`). \
  2. Server $arrow.r$ Client: *`SYN = 1, ACK = 1, Seq = 4000, ACKnum = 1001`* ($0$ data bytes; `SYN` consumes seq `4000`). \
  3. Client $arrow.r$ Server: *`SYN = 0, ACK = 1, Seq = 1001, ACKnum = 4001`* #s[3-52]#kr[261]. \
  Because Step 3 (if empty) is a pure ACK (`SYN = 0`, $0$ bytes), the first separate 50-byte data segment *also* starts at *`Seq = 1001`* (or can be piggybacked directly inside Step 3 at `Seq = 1001`).
  #vn[Tự thử nhanh: đổi thành `x = 700, y = 9000` → Đáp án tự dò: `(1) SYN=1, Seq=700`; `(2) SYN=1, ACK=1, Seq=9000, ACK=701`; `(3) SYN=0, ACK=1, Seq=701, ACK=9001`.]
]

#q[Explain 3.][Why is a 2-way handshake not enough in the Internet?][*A 2-way handshake fails when old retransmitted connection requests are delayed or reordered* #s[3-50, 3-51]. Because the server opens the connection immediately upon receiving `req_conn(x)`, an old delayed copy arriving after the client has terminated tricks the server into allocating a *half-open connection* (and potentially accepting duplicate old data). The third segment in TCP's 3-way handshake proves to the server that the client is currently live #s[3-51, 3-52].]

#q[Explain 4.][Why must both client and server send their own `FIN` segment when closing TCP?][*TCP is full duplex*, meaning data flows independently in both directions #s[3-40]. When one side sends `FIN = 1`, it only signals _"I have no more data to send"_ in its direction; the other side can still transmit remaining data before closing its own direction with its own `FIN = 1` #s[3-53].]

== 7. Timeout and RTT calculations #label("ex-rtt")

#q[Guided worked exercise (`TimeoutInterval`).][`EstimatedRTT = 100 ms` and `DevRTT = 10 ms`. A new measurement gives `SampleRTT = 120 ms` (not a retransmission). Using $alpha = 0.125$ ($1/8$) and $beta = 0.25$ ($1/4$), compute the new `TimeoutInterval` #s[3-42, 3-43].][
  $ "EstimatedRTT"_"new" &= 7/8 dot 100 + 1/8 dot 120 = 87.5 + 15 = bold(102.5 "ms") \
    "DevRTT"_"new" &= 3/4 dot 10 + 1/4 dot abs(120 - 102.5) = 7.5 + 4.375 = bold(11.875 "ms") \
    "TimeoutInterval" &= 102.5 + 4 dot 11.875 = bold(150 "ms") $
  *Try-it-yourself twin check* _(cover answer)_: `EstimatedRTT = 80 ms`, `DevRTT = 8 ms`, new `SampleRTT = 64 ms`. Find `TimeoutInterval`. \
  #text(8.8pt, fill: luma(95))[Self-check answer: `EstimatedRTT = 78 ms`, `DevRTT = 6 + |64 - 78|/4 = 9.5 ms`, `TimeoutInterval = 78 + 38 = 116 ms`.]
]

#q[Explain 5.][Why does TCP add `4 × DevRTT` instead of setting `TimeoutInterval = EstimatedRTT`?][*`EstimatedRTT` is only a smoothed average*, so roughly half of normal RTTs exceed it. Setting the timeout equal to `EstimatedRTT` would cause frequent *premature timeouts and unnecessary retransmissions* #s[3-42]. Adding the safety margin `4 × DevRTT` adapts automatically: when network delay fluctuates strongly, `DevRTT` grows and widens the timeout #s[3-43].]

== 8. Flow control (`rwnd`) vs Congestion control (`cwnd`) #label("ex-flow")

#q[Guided worked exercise (`rwnd` & `cwnd` limit).][Host B has `RcvBuffer = 4000 bytes`, `LastByteRcvd = 3000`, and `LastByteRead = 1000`. Host A currently has `cwnd = 1500 bytes` and `500 bytes` of unACKed data in flight. How many more bytes can Host A send right now?][
  $ "rwnd" &= 4000 - (3000 - 1000) = 2000 "bytes" \
    "Max in-flight" &= min(1500, 2000) = 1500 "bytes" \
    "Can send now" &= 1500 - 500 = bold(1000 "bytes") $
  Here `cwnd < rwnd`, so *network congestion control* is the active bottleneck, not the receiver's buffer. \
  *Try-it-yourself twin check:* `RcvBuffer = 6000`, `LastByteRcvd = 5200`, `LastByteRead = 1000`, `cwnd = 3000`, unACKed `= 1200`. How much more can A send? \
  #text(8.8pt, fill: luma(95))[Self-check answer: `rwnd = 1800 B`, `min(3000, 1800) - 1200 = 600 B` (receiver-limited).]
]

#q[Slide Homework 1 (`[3c-13]`).][What is the relation between `cwnd` and `rwnd`?][*Both cap the amount of unacknowledged ("in-flight") data the TCP sender may have in the pipeline*, and the sender must obey the smaller of the two#kr[275]:
  $ "LastByteSent" - "LastByteAcked" <= min("cwnd", "rwnd") $
  `rwnd` is advertised by the *receiver* for *flow control* (preventing receive-buffer overflow #s[3-48]), whereas `cwnd` is adjusted dynamically by the *sender* for *congestion control* (preventing router-buffer overflow in the network #s[3c-2, 3c-9]).]

== 9. Congestion control & Slide Homework 2 (`cwnd` graph) #label("ex-cwnd")

*Slide Homework 2 `[3c-13]` (self-test prompt).* Assuming *TCP Reno* experiences the `cwnd` behavior plotted below, justify your answer to each question: *(a)* Identify the intervals of transmission rounds where *TCP slow start* operates. *(b)* Identify the intervals where *TCP congestion avoidance* operates. *(c)* After the 16th round, is loss detected by a *triple duplicate ACK* or a *timeout*? *(d)* After the 22nd round, is loss detected by a *triple duplicate ACK* or a *timeout*? _(Bonus exam checks from KR8e P40#kr[307]: *(e)* What is initial `ssthresh`? *(f)* What is `ssthresh` at round 18? *(g)* What is `ssthresh` at round 24?)_

#let pts = ((1,1),(2,2),(3,4),(4,8),(5,16),(6,32),(7,33),(8,34),(9,35),(10,36),(11,37),(12,38),(13,39),(14,40),(15,41),(16,42),(17,24),(18,25),(19,26),(20,27),(21,28),(22,29),(23,1),(24,2),(25,4),(26,8))
#block(width: 470pt, height: 158pt, breakable: false, above: 8pt, below: 6pt, {
  let W = 435pt
  let HH = 126pt
  let px(r) = 34pt + (r / 26) * (W - 38pt)
  let py(c) = HH - (c / 45) * (HH - 8pt)
  for c in (0, 10, 20, 30, 40) {
    place(line(start: (px(0), py(c)), end: (px(26), py(c)), stroke: 0.4pt + luma(210)))
    place(dx: 12pt, dy: py(c) - 4pt, text(8.5pt, str(c)))
  }
  place(line(start: (px(0), py(0)), end: (px(26), py(0)), stroke: 0.8pt))
  place(line(start: (px(0), py(0)), end: (px(0), py(45)), stroke: 0.8pt))
  for r in (1, 4, 6, 10, 16, 17, 22, 23, 26) {
    let dx-fix = if r in (16, 22) { -4pt } else if r in (17, 23) { 2pt } else { 0pt }
    place(dx: px(r) - 3pt + dx-fix, dy: HH + 4pt, text(8.3pt, str(r)))
  }
  for i in range(pts.len() - 1) {
    let (a, b) = (pts.at(i), pts.at(i + 1))
    place(line(start: (px(a.at(0)), py(a.at(1))), end: (px(b.at(0)), py(b.at(1))), stroke: 1.15pt + blue))
  }
  for p in pts {
    place(dx: px(p.at(0)) - 1.9pt, dy: py(p.at(1)) - 1.9pt, circle(radius: 1.9pt, fill: blue))
  }
  place(dx: px(8.2), dy: HH + 18pt, text(8.8pt)[Transmission round (`y`-axis: `cwnd` in segments / MSS) #s[3c-13]])
})

#cover-line
#sol-box[
  - *(a) Slow start operates in rounds `1–6` and rounds `23–26`.* Evidence: `cwnd` *doubles every RTT* (`1 → 2 → 4 → 8 → 16 → 32`, and later `1 → 2 → 4 → 8`), which is the exponential signature of slow start #s[3c-10].
  - *(b) Congestion avoidance operates in rounds `6–16` and rounds `17–22`.* Evidence: `cwnd` increases *linearly by `+1 MSS` per RTT* (`32 → 42`, and `24 → 29`), which is additive increase after `cwnd ≥ ssthresh` #s[3c-11].
  - *(c) After round 16: detected by a triple duplicate ACK.* Evidence: `cwnd` drops from `42` to `24` (`ssthresh = 42/2 = 21`, `cwnd = 21 + 3 = 24`) and continues linearly instead of resetting to `1 MSS` (TCP Reno fast recovery) #s[3c-12].
  - *(d) After round 22: detected by a timeout.* Evidence: `cwnd` drops from `29` all the way to `1 MSS` in round 23 and re-enters exponential slow start #s[3c-12].
  - *(e–g) Bonus `ssthresh` check:* Initial `ssthresh = 32` (where exponential doubling switches to `+1` at round 6); at round 18, `ssthresh = 42 / 2 = 21`; at round 24, `ssthresh = 29 / 2 = 14.5` (or `14` floored to whole MSS).
]

#q[Practice (`cwnd` table trace).][TCP Reno starts at `cwnd = 1 MSS` with `ssthresh = 8 MSS`. Triple duplicate ACKs occur right after round 8, and a timeout occurs right after round 10. Trace `cwnd` for rounds `1–14`.][
  #table(columns: 15, inset: (x: 3.8pt, y: 4.5pt), align: center,
    [*Round*], ..range(1, 15).map(i => [#i]),
    [*cwnd*], ..(1,2,4,8,9,10,11,12,9,10,1,2,4,5).map(i => [#i]))
  $ "After round 8 (3 dup ACKs at cwnd = 12):" &quad "ssthresh" = 12 / 2 = 6, quad "cwnd" = 6 + 3 = 9 \
    "After round 10 (timeout at cwnd = 10):" &quad "ssthresh" = 10 / 2 = 5, quad "cwnd" = 1 $
  *Watch round 14:* doubling from round 13 (`cwnd = 4`) would give `8`, *but `cwnd` hits `ssthresh = 5` first* (`4 → 5`) and transitions into linear congestion avoidance! \
  *Try-it-yourself twin check:* In the same trace, what would `cwnd` be in rounds `9` and `10` under *TCP Tahoe* instead of Reno? #h(1fr) #text(8.8pt, fill: luma(95))[Ans: Tahoe drops to `1` on 3 dup ACKs too → Round 9: `1`, Round 10: `2`.]
]

== 10. Lecturer's Exercise 1 — Go-Back-N vs Selective Repeat #label("ex-gbn")

*Problem statement (self-test prompt).* A sender transmits packets `0, 1, 2, 3, 4, 5, 6, 7, ...` using *Go-Back-N* with sender window size *`N = 4`*. Packet `2` is lost on its first transmission; every other packet and ACK arrives intact. Trace the sender's sliding window boundaries `[base .. base+3]`, the receiver's ACKs, and which packets are retransmitted on timeout. Then state what changes under *Selective Repeat* (`N = 4`).

#cover-line
#sol-box[
  #tbl(columns: (1.5fr, 0.85fr, 0.9fr), [*Step-by-step event (Go-Back-N, `N = 4`)*], [*Receiver sends*], [*Sender window*],
    [1. Sender transmits `pkt 0, 1, 2 (lost), 3` (window full)], [`ACK 0`, `ACK 1`], [`[0, 1, 2, 3]`],
    [2. `ACK 0` arrives → window slides; sender transmits `pkt 4`], [—], [`[1, 2, 3, 4]`],
    [3. `ACK 1` arrives → window slides; sender transmits `pkt 5`], [—], [`[2, 3, 4, 5]`],
    [4. Out-of-order `pkt 3, 4, 5` arrive at receiver → *discarded*], [`ACK 1` (×3)], [`[2, 3, 4, 5]`],
    [5. *Timeout(`pkt 2`)* → GBN resends *all in window: `2, 3, 4, 5`*], [`ACK 2..5`], [`[2, 3, 4, 5]`],
    [6. `ACK 2` arrives → slides & sends `6`; `ACK 3` → slides & sends `7`], [`ACK 6, 7...`], [`[3,4,5,6] → [4,5,6,7]`])

  *Under Selective Repeat (`N = 4`) on the same loss:* In Step 4, the SR receiver *buffers* `pkt 3, 4, 5` and sends individual `ACK 3, ACK 4, ACK 5`. In Step 5, `pkt 2`'s timer expires and the sender retransmits *only `pkt 2`* (saving 3 unnecessary retransmissions); when `pkt 2` arrives, the receiver delivers `2, 3, 4, 5` together #s[3-36, 3-38].
]

#q[Explain 6 (`[3-39]`).][In Selective Repeat with sequence numbers `0, 1, 2, 3` (size 4), why does window size `N = 3` fail?][If the sender transmits `0, 1, 2` and all three arrive, the receiver slides its window forward to `[3, 0, 1]`. If all three ACKs (`ACK 0, 1, 2`) are lost, the sender times out and retransmits *old `pkt 0`*, which falls inside the receiver's new window and is mistakenly accepted as *new data*. SR requires $"window size" <= 4 / 2 = 2$ #s[3-39]#kr[235].]

== 11. Fill in the blanks (25 verbatim slide sentences) #label("ex-fib")

Every sentence below is an exact, unbroken phrase from Dr. Truong Dinh Huy's slides.

#vn[Lấy giấy che cột *Answer* bên phải để tự điền. Toàn bộ 25 câu đều đã đối chiếu nguyên văn từng dòng bullet trên slide gốc.]

#table(columns: (1fr, 4.4cm), stroke: (x, y) => (bottom: if y == 0 { 1pt } else { 0.5pt + luma(200) }), inset: (x: 6pt, y: 5.5pt),
  [*Slide sentence*], [*Answer*],
  [1. provide \_\_\_\_ between application processes running on different hosts #s[3-2]], [logical communication],
  [2. sender: breaks application messages into \_\_\_\_, passes to network layer #s[3-2]], [segments],
  [3. UDP: demultiplexing using \_\_\_\_ (only) #s[3-12]], [destination port number],
  [4. TCP: demultiplexing using \_\_\_\_: source and destination IP addresses, and port numbers #s[3-12]], [4-tuple],
  [5. no \_\_\_\_ between UDP sender, receiver #s[3-13]], [handshaking],
  [6. detect errors (i.e., \_\_\_\_) in transmitted segment #s[3-17]], [flipped bits],
  [7. sender sends one packet, then \_\_\_\_ for receiver response #s[3-24]], [waits],
  [8. pipelining: sender allows multiple, "\_\_\_\_", yet-to-be-acknowledged packets #s[3-34]], [in-flight],
  [9. \_\_\_\_ ACK: ACK(n): ACKs all packets up to, including seq \# n #s[3-35]], [cumulative],
  [10. receiver \_\_\_\_ ACKs all correctly received packets #s[3-36]], [individually],
  [11. \_\_\_\_ data flow in same connection #s[3-40]], [bi-directional],
  [12. byte stream "number" of \_\_\_\_ in segment’s data #s[3-41]], [first byte],
  [13. seq \# of \_\_\_\_ expected from other side #s[3-41]], [next byte],
  [14. EstimatedRTT plus "\_\_\_\_" #s[3-43]], [safety margin],
  [15. too short: \_\_\_\_, unnecessary retransmissions #s[3-42]], [premature timeout],
  [16. resend unACKed segment with \_\_\_\_ seq \# #s[3-45]], [smallest],
  [17. TCP receiver "\_\_\_\_" free buffer space in rwnd field in TCP header #s[3-48]], [advertises],
  [18. sender limits amount of unACKed ("in-flight") data to received \_\_\_\_ #s[3-48]], [rwnd],
  [19. on receiving FIN, ACK can be \_\_\_\_ with own FIN #s[3-53]], [combined],
  [20. long delays (\_\_\_\_ in router buffers) #s[3c-2]], [queueing],
  [21. packet loss (\_\_\_\_ at routers) #s[3c-2]], [buffer overflow],
  [22. congestion \_\_\_\_ from observed loss, delay #s[3c-7]], [inferred],
  [23. when connection begins, increase rate \_\_\_\_ #s[3c-10]], [exponentially],
  [24. on loss event, ssthresh is set to \_\_\_\_ of cwnd just before loss event #s[3c-11]], [1/2],
  [25. Congestion avoidance: Additive Increase \_\_\_\_ Decrease (AIMD) #s[3c-10]], [Multiplicative])
