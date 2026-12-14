#import "style.typ": *
#set document(title: "Computer Network 1 · Chapter 3 · Học lại từ đầu", author: "Friday")
#show: d => doc-style("Chapter 3", d)

#let pg(l) = context link(label(l), text(fill:blue, weight:"bold",str(query(label(l)).first().location().page())))
#let kr(p) = text(8.5pt, weight: "regular", fill: luma(110))[ † \[KR8e PDF p.~#p\]]
#let note-src(x) = text(8.5pt, weight: "regular", fill: luma(110))[ † \[#x\]]
#let cover-line = block(sticky: true, above: 9pt, below: 7pt, stroke: (top: 0.7pt + luma(155)), inset: (top: 4pt), width: 100%, text(9pt, fill: luma(85))[Che phần dưới để tự làm. Mở ra khi bạn đã ghi đáp án và lý do.])
#let sol-box(body) = block(breakable: true, width: 100%, above: 4pt, below: 14pt, inset: (left: 12pt), stroke: (left: 2pt + blue), outset: (y: 2pt), body)

#let mint = rgb("#e3f2ec")
#let ice = rgb("#e6eef8")
#let mist = rgb("#f3f6fa")
#let sand = rgb("#fcebdc")
#let tag(t) = text(size:9.5pt,weight:"bold",fill:blue,tracking:0.55pt,t)
#let footvn(t) = block(above:6pt,below:9pt,text(10.5pt,fill:blue,t))
#let unit(t, bg:ice) = block(inset:(x:6pt,y:8pt),stroke:0.6pt+rgb("#8b9fb6"),fill:bg,width:100%,radius:3pt,align(center,t))
#let practicehead(title,lbl,where) = [
 #block(width:100%,stroke:(top:1.1pt+black),inset:(top:9pt),above:0pt,below:9pt)[#grid(columns:(1fr,auto),align:horizon,text(15pt,weight:"bold",title),text(9.5pt,fill:blue,where))]#label(lbl)]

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
      let delayed = ok and r2 - r1 > 2
      let stroke-style = if not ok { (paint: rgb("#b42318"), thickness: 1pt, dash: "dashed") } else if delayed {1.9pt + blue} else { 1pt + black }
      place(line(start: (x1, y1), end: (x2, y2), stroke: stroke-style))
      if ok {
        let d = if dir == "r" { -1 } else { 1 }
        place(polygon(fill: if delayed {blue} else {black}, (x2, y2), (x2 + d * 6.8pt, y2 - 3.4pt), (x2 + d * 6.8pt, y2 + 3.2pt)))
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

#text(10pt, fill: blue, weight: "bold", tracking: 0.7pt)[COMPUTER NETWORK 1     /     CHAPTER 3]
#v(2pt)
#text(25pt, weight: "bold")[Transport Layer]

#block(width: 100%, fill: rgb("#e6eef8"), radius: 4pt, inset: 12pt, above: 9pt, below: 12pt)[
  #text(12.5pt, weight: "bold")[Học lại từ đầu]
  #v(5pt)
  #grid(columns:(auto,1fr),column-gutter:10pt,row-gutter:7pt,
    [*01*],[Theo tin nhắn HELLO từ ứng dụng tới máy nhận (tr. #pg("intro")–#pg("t2")). Đọc cách TCP đếm byte và báo phần còn thiếu (tr. #pg("t7")–#pg("gap")).],
    [*02*],[Lần theo sơ đồ RDT (tr. #pg("fsm")–#pg("rdtfig")). Xem cửa sổ GBN và SR trượt khi nào (tr. #pg("t5")–#pg("sr-case")), rồi học cách TCP phát hiện mất gói (tr. #pg("t9")–#pg("fastfig")).],
    [*03*],[Phân biệt máy nhận hết chỗ và mạng bị nghẽn (tr. #pg("t10")–#pg("t12")). Theo dõi tốc độ gửi qua từng ACK và từng vòng (tr. #pg("t13")–#pg("plot")).],
    [*04*],[Tự vẽ câu 3–5 rồi làm bộ đề đổi số ở cuối. Với mỗi mũi tên, ghi Seq, ACK, số byte và giải thích vì sao ACK đứng yên hoặc nhảy lên.])
]

== Tra nhanh khi làm bài

#tbl(columns: (1.8fr, 0.85fr, 1fr),
  [*Tình huống*], [*Lý thuyết*], [*Luyện tập*],
  [TCP · đếm byte, ACK tích lũy], [#pg("t7")–#pg("gap")], [#pg("ex-seq")–#pg("ex-e2")],
  [Mất gói và gửi lại nhanh], [#pg("t9")–#pg("fastfig")], [Câu 3 · #pg("ex-e3")–#pg("answer3")],
  [A3 đến trước A2], [#pg("gap")], [Câu 4 · #pg("ex-e4")–#pg("answer4")],
  [Gửi nhiều segment, mất một segment], [#pg("t7")–#pg("gap")], [Câu 5 · #pg("ex-e5")],
  [TimeoutInterval, DevRTT], [#pg("t8")], [#pg("ex-rtt")],
  [Bộ đệm, rwnd và cwnd], [#pg("t10")–#pg("t11"), #pg("t13")], [#pg("ex-flow")],
  [Đọc đồ thị cwnd và tính ssthresh], [#pg("reno")–#pg("plot")], [#pg("ex-cwnd"), #pg("trace")],
  [Cửa sổ trượt, GBN và SR], [#pg("t5")–#pg("sr-case")], [Câu 1 · #pg("ex-gbn")],
  [UDP và checksum], [#pg("t2")–#pg("cksum")], [#pg("ex-udp")],
  [Bắt tay, đóng kết nối], [#pg("t11")–#pg("t12")], [#pg("ex-hs")],
  [RDT · đọc sơ đồ trạng thái], [#pg("fsm-read")–#pg("rdtfig")], [#pg("quiz")–#pg("quiz-key")],
  [Điền từ theo slide], [Cả chương], [#pg("ex-fib")])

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

#text(9.5pt, fill: luma(75))[Số xanh là trang trong tài liệu. `[3-44]` là trang PDF 44 của Transport Layer, `[3c-12]` là trang 12 của TCP Congestion Control. † chỉ ví dụ tự soạn, ý bổ sung hoặc suy ra. KR8e là Kurose & Ross bản 8, tính theo trang PDF.]
#block(width:100%,above:10pt,inset:9pt,stroke:(left:2pt+blue),fill:rgb("#f4f7fb"))[
  *Tự làm trên giấy* #h(1fr) #text(9.5pt, fill:blue)[Bài mới †  ·  Tách đề và đáp án]
  #v(4pt)
  Bài đổi số   #pg("new-test") → #pg("new-answer") #h(1fr) 12 câu trắc nghiệm   #pg("quiz") → #pg("quiz-key") #h(1fr) 25 câu điền từ   #pg("ex-fib")
]

#pagebreak(weak:true)
#tag[START HERE    /    TỪ ỨNG DỤNG ĐẾN ĐƯỜNG TRUYỀN] #label("intro")
#sec([What happens when A sends HELLO?], [3-3, 3-4])
A chat app on laptop A sends `HELLO` to a server on B. Both hosts run other applications. How does B know which one should receive those five bytes?

#key[*Host* = the machine. A *process* is a #sl[*program running within a host*]. #s[2-4, 3-3]
#vn[Máy tính là host. Mở ứng dụng chat và trình duyệt trên cùng một máy thì có nhiều tiến trình cùng dùng chung đường mạng.]]

== Follow five bytes down the layers #s[1-37 to 1-39, 3-4]
Assume an open TCP connection. Each letter takes one byte here. The five bytes fit in one segment.#note-src[Worked example]

#block(width:100%,breakable:false,fill:mist,inset:12pt,radius:4pt)[
  #grid(columns:(1.2fr,1fr,1fr,1fr),column-gutter:2pt,row-gutter:4pt,align:horizon,
    [*Application* \ #text(10pt)[Message]],[],[],unit([*HELLO*],bg:mint),
    [],[],[],align(center,text(fill:blue)[↓]),
    [*Transport* \ #text(10pt)[TCP segment]],[],unit([TCP header]),unit([*HELLO*],bg:mint),
    [],[],align(center,text(fill:blue)[↓]),align(center,text(fill:blue)[↓]),
    [*Network* \ #text(10pt)[IP packet]],unit([IP header],bg:sand),unit([TCP header]),unit([*HELLO*],bg:mint))
  #v(8pt)
  #text(10pt)[*Encapsulation*   Each layer adds its own header. The diagram shows fields, not their relative sizes.]
]
#vn[Đọc từ trên xuống khi gửi, từ dưới lên khi nhận. HELLO vẫn là 5 byte dữ liệu. Hai phần đầu chứa thông tin để chuyển và xử lý dữ liệu.]

#tbl(columns:(0.9fr,1.35fr,1.8fr),[*Where?*],[*What is there?*],[*What does B do with it?*],
  [IP header],[Destination IP of B],[Accept the packet at host B.],
  [TCP header],[Ports and sequence number],[Find the connection and place the bytes in order.],
  [Payload],[The bytes of `HELLO`],[Pass data to the application through its socket.])

== A port number and a socket #s[2-5, 3-6, 3-11]
A *socket* is the endpoint a process uses to send and receive. A *port* is a number in the transport header. Suppose A uses port 9157 and the server listens on 8000.#note-src[Example]
#block(above:6pt,below:5pt)[#grid(columns:(1fr,1.35fr,1fr),align:horizon,column-gutter:6pt,
 unit([*A*  ·  port 9157]),align(center,[`HELLO`  → \ #text(9.5pt,fill:blue)[source → destination]]),unit([*B*  ·  port 8000]))]
#vn[Khi B trả lời, cổng nguồn là 8000 và cổng đích là 9157. Hai số đổi vai vì chiều gửi đã đổi.]
#trap[For TCP data, count the *payload* when advancing the sequence number. The IP and TCP headers add no data bytes. #s[3-40, 3-41]]

// 3.1
#pagebreak(weak:true)
#sec([3.1 Transport services and multiplexing], [3-2 to 3-12], lbl: "t1")

A browser and a music app share the same laptop. After IP delivers a packet to that laptop, how does the operating system choose the right application process?

#key[Transport layer: #sl[communication between *processes*] #s[3-3]

Network layer: #sl[communication between *hosts*] #s[3-3]
#vn[IP đưa gói đến đúng máy. TCP hoặc UDP giúp giao dữ liệu đến đúng ứng dụng trên máy đó.]]

Transport services and protocols #sl[provide *logical communication* between application processes running on different hosts] #s[3-2]. End systems perform two matching actions:

- *Sender:* #sl[breaks application messages into *segments*, passes to network layer] #s[3-2]
- *Receiver:* #sl[*reassembles* segments into messages, passes to application layer] #s[3-2]

Two common transport protocols are *TCP* (Transmission Control Protocol) and *UDP* (User Datagram Protocol). #s[3-5]

#tbl(columns: (1.15fr, 1fr, 1fr), [*Feature*], [*TCP*], [*UDP*],
  [Connection], [Connection setup first], [Connectionless],
  [Delivery], [Reliable, in-order delivery], [Unreliable, unordered delivery],
  [Flow control (protects receiver)], [Yes], [No],
  [Congestion control (protects network)], [Yes], [No],
  [Delay or bandwidth guarantees], [No], [No])
#vn[TCP sắp lại dữ liệu theo thứ tự và gửi bù phần thiếu. UDP có thể chuyển ngay phần đã tới. Cả hai đều không hứa trước thời gian giao.]
== Sockets, ports, multiplexing and demultiplexing

A *socket* is where an application sends and receives data through the transport layer.#kr[199] TCP and UDP headers carry two 16-bit port numbers, one for the source and one for the destination.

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

#vn[Hai máy cùng dùng cổng nguồn 9157 và cùng gửi đến B:80. TCP vẫn tách được hai kết nối vì địa chỉ IP nguồn khác nhau.]

// ============================================================================
// 3.2
// ============================================================================
#sec([3.2 UDP and Internet checksum], [3-13 to 3-19], lbl: "t2")

*RTT (Round-Trip Time)* measures how long a small packet takes to reach a host and a reply takes to come back.#kr[213]

For a short DNS query, waiting one RTT to open a new TCP connection can take longer than sending the query. UDP allows the sender to transmit immediately.

#key[UDP: #sl["*no frills*," "*bare bones*" Internet transport protocol] #s[3-13]

#sl["*best effort*" service, UDP segments may be:] #sl[*lost*] or #sl[delivered *out-of-order* to app] #s[3-13]
#vn[UDP gửi ngay, không bắt tay. Nếu cần gửi lại, ứng dụng hoặc giao thức chạy trên UDP phải tự lo.]]

Why is there a UDP? #s[3-13, 3-14]

- #sl[no *connection establishment* (which can add RTT delay)]
- #sl[simple: no *connection state* at sender, receiver]
- #sl[small *header size*]: only *8 bytes* (`source port #`, `dest port #`, `length` in bytes of UDP segment including header, `checksum`) #s[3-16]#kr[199]
- #sl[no *congestion control*]: #sl[UDP can blast away as fast as desired!]

UDP is *connectionless*: #sl[no *handshaking* between UDP sender, receiver], and #sl[each UDP segment handled *independently* of others] #s[3-13]. Common users: streaming multimedia (loss-tolerant, rate-sensitive), DNS, SNMP, and HTTP/3 (which adds reliability and congestion control at the application layer) #s[3-14].

== Internet checksum (16-bit one's complement) #s[3-17, 3-18]

Goal: #sl[*detect errors* (i.e., *flipped bits*) in transmitted segment] #s[3-17].
#footvn[Cộng từ phải sang trái. Khi hai bit 1 gặp nhau, ghi 0 và nhớ 1 sang trái. Nếu có thêm 1 nhớ từ cột trước, ghi 1 và vẫn nhớ 1.]
+ Group the input into *16-bit integers* and add them in binary. #s[3-17]
+ *Wraparound:* if addition produces a carry out of the leftmost (most significant) bit, add `1` back to the rightmost bit #s[3-18].
+ *One's complement:* flip every bit (`0 ↔ 1`) of the final sum to obtain the *checksum* placed in the header #s[3-17, 3-18].

#block(breakable: false, above: 10pt, below: 10pt, align(center, {
  set text(font: "Menlo", size: 9.8pt)
  table(columns: (auto, auto, auto), stroke: none, inset: (x: 6pt, y: 3pt), align: (left, right, right),
    [#text(font: "Arial")[1st 16-bit word]#label("cksum")], [], [1110 0110 0110 0110],
    text(font: "Arial")[2nd 16-bit word], [+], [1101 0101 0101 0101],
    table.hline(start: 1),
    text(font: "Arial")[Raw sum (carry = 1)], [1], [1011 1011 1011 1011],
    text(font: "Arial")[Wraparound carry], [+], [1],
    table.hline(start: 1),
    text(font: "Arial")[Wrapped 16-bit sum], [], [1011 1011 1011 1100],
    text(font: "Arial")[*Checksum* (flip all bits)], [], [*0100 0100 0100 0011*])
}))

#vn[Cộng phần nhớ vào bit cuối rồi mới đảo tất cả các bit. Đảo trước sẽ ra sai checksum.]
#trap[A mismatch signals an error. A match means *no error detected*. Two changes in the same bit position can cancel if one flips from 0 to 1 and the other from 1 to 0. #s[3-17, 3-18]]

// ============================================================================
// 3.3
// ============================================================================
#sec([3.3 Principles of reliable data transfer (rdt)], [3-20 to 3-32], lbl: "t3")

#key[The design of *reliable data transfer* (rdt) depends on the #sl[characteristics of *unreliable channel* (lose, corrupt, reorder data?)] #s[3-21]
#vn[Bên gửi không nhìn thấy bên nhận. Nếu chưa thấy phản hồi, làm sao biết dữ liệu bị mất hay chỉ có phản hồi bị mất?]]

== From a perfect channel to a lossy channel

*rdt 1.0* assumes a perfect channel. Send once, extract the data, deliver it. #s[3-23]

*rdt 2.0* adds a checksum because bits may flip. Feedback tells the sender what to do next. #s[3-24 to 3-26]
- *ACK* (acknowledgement): #sl[receiver explicitly tells sender that pkt *received OK*].
- *NAK* (negative acknowledgement): #sl[receiver explicitly tells sender that pkt *had errors*]. The sender retransmits.

What if the ACK itself is unreadable? Sending again might deliver the data twice.
#vn[B đã nhận đúng nhưng A đọc không được ACK. A gửi lại thì B phải nhận ra đây là bản sao.]

*rdt 2.1* alternates packet numbers 0 and 1. The #sl[sender adds *sequence number* to each pkt] and the #sl[receiver *discards* (doesn’t deliver up) duplicate pkt]. #s[3-26 to 3-28]
#vn[Mỗi lần chỉ có một gói đang chờ xác nhận. Nếu B đang chờ 1 mà nhận lại 0, B biết đó là gói cũ.]

*rdt 2.2* removes NAK. #sl[Instead of NAK, receiver sends *ACK for last pkt received OK*]. A duplicate ACK now triggers a retransmission. #s[3-28, 3-29]

*rdt 3.0* adds a *countdown timer*. If data or feedback disappears, the sender eventually retransmits. #s[3-29 to 3-32]
#vn[Timer giúp bên gửi thoát khỏi cảnh chờ mãi. Số thứ tự giúp bên nhận tránh giao cùng dữ liệu hai lần.]

== How to read a finite state machine (FSM) #label("fsm")

A state names what the protocol is waiting for. Read the *event* above an arrow, perform the *actions* below it, then follow the arrow. A loop returns to the same state. #s[3-22]
#vn[Đọc từ vòng tròn hiện tại. Chuyện gì vừa xảy ra? Phải làm gì? Xong thì chờ gì tiếp?]

#let states(leftname,rightname,e1,a1,e2,a2) = block(breakable:false,width:100%,height:117pt,above:7pt,below:6pt,{
  set text(size:10.5pt)
  for (x,n,bg) in ((1pt,leftname,ice),(357pt,rightname,mint)) {
    place(dx:x,dy:23pt,rect(width:112pt,height:69pt,stroke:0.9pt+blue,radius:23pt,inset:5pt,fill:bg,align(center+horizon,strong(n))))
  }
  for (y,ev,act,d) in ((40pt,e1,a1,1),(76pt,e2,a2,-1)){
    let x=if d==1 {357pt} else {113pt}
    place(line(start:(113pt,y),end:(357pt,y),stroke:1pt+blue))
    place(polygon(fill:blue,(x,y),(x - d * 7pt,y + 3pt),(x - d * 7pt,y - 3pt)))
    place(dx:114pt,dy:y - 15pt,box(width:242pt,align(center,ev)))
    place(dx:114pt,dy:y + 4pt,box(width:242pt,align(center,text(fill:blue,act))))
  }
})

#pagebreak(weak:true)
#tag[READING AN FSM    /    01] #h(1fr) #s[3-22 to 3-26]
== Follow one arrow at a time #label("fsm-read")
#key[The *event* is above the arrow. The *action* is below it. The arrowhead points to the next waiting state. #s[3-22]
#vn[Che nửa dưới mũi tên. Đọc sự kiện rồi thử nói máy phải làm gì. Mở ra để so với hành động màu xanh.]]

#grid(columns:(1fr,1fr),column-gutter:16pt,row-gutter:4pt,align:center+horizon,
 [*Sender A*],[*Receiver B*],
 unit([Application calls `rdt_send(data)`]),unit([Application gets `deliver_data(data)`],bg:mint),
 [↓ #text(size:10pt)[from above]],[↑ #text(size:10pt)[to the app]],
 unit([`udt_send(pkt)`]),unit([`rdt_rcv(pkt)`],bg:mint))
#align(center)[A sends a packet    →    Unreliable channel    →    B receives it]
#footvn[“Above” là ứng dụng. “Below” là kênh truyền. `rdt_rcv` chỉ báo có gói tới, còn `deliver_data` mới là giao dữ liệu cho ứng dụng.]

*rdt 1.0*   A sends and returns to waiting for the app. B delivers and returns to waiting for another packet. Each side has one state with a loop. #s[3-23]

== rdt 2.0 · The channel may flip bits #s[3-24, 3-25]
#states([Wait for data \ from the app],[Wait for \ ACK or NAK],[`rdt_send(data)`],[Make and send a packet],[A receives a valid ACK],[No further action ($Lambda$)])
#block(fill:mist,width:100%,inset:9pt,radius:3pt)[*Loop at the right-hand state*   A receives a NAK → send the saved packet again → keep waiting for ACK or NAK.]
#footvn[ACK đưa A về trạng thái sẵn sàng. NAK khiến A gửi lại rồi tiếp tục chờ, chưa được lấy dữ liệu mới.]

*Receiver B* stays in its waiting state after either event.
#tbl(columns:(1.1fr,1.35fr,1fr),[*Packet at B*],[*Application*],[*Reply to A*],
 [Checksum passes],[Deliver the data],[Send ACK],
 [Corrupt packet],[Do not deliver],[Send NAK])
#footvn[Ở bản 2.0, nếu chính phản hồi bị hỏng thì A không biết B đã nhận đúng chưa. Đây là lý do cần đánh số gói.]

#pagebreak(weak:true)
#tag[READING AN FSM    /    02] #h(1fr) #s[3-26 to 3-29]
== rdt 2.1 · The ACK can be damaged too #label("rdt-twos")
#vn[Trong ví dụ này, A chỉ có một gói đang chờ xác nhận. B nhớ mình đang đợi 0 hay 1 để nhận ra bản sao.]
*Sender A* has four states. It alternates between packet numbers 0 and 1. #s[3-27]
#grid(columns:(1fr,1.45fr,1fr),align:center+horizon,gutter:5pt,
 unit([*Ready* \ Send 0 next]),[Data from app \ #text(fill:blue)[Send 0 →]],unit([*Wait* \ ACK or NAK for 0],bg:mint),
 [↑ ACK received],[],[ACK received ↓],
 unit([*Wait* \ ACK or NAK for 1],bg:mint),[Data from app \ #text(fill:blue)[← Send 1]],unit([*Ready* \ Send 1 next]))
#block(width:100%,fill:mist,inset:8pt,radius:3pt)[*At either Wait state*   A NAK or corrupt feedback makes A resend the same packet and stay in that state.]

*Receiver B* changes state only after delivering the expected packet. #s[3-27]
#states([Wait for \ packet 0],[Wait for \ packet 1],[Valid packet 0],[Deliver 0 and send ACK],[Valid packet 1],[Deliver 1 and send ACK])
#footvn[B đã giao gói 0 và đang chờ 1. Nếu ACK hỏng, A sẽ gửi lại 0. B trả ACK lần nữa, vẫn chờ 1 và không giao 0 lần hai.]

== rdt 2.2 · Replace the NAK with a numbered ACK
#tbl(columns:(1.28fr,1.15fr,1.15fr),[*B is waiting for 1*],[*rdt 2.1* #s[3-27]],[*rdt 2.2* #s[3-29]],
 [Valid packet 1],[Deliver, ACK → wait 0],[Deliver, ACK 1 → wait 0],
 [Duplicate packet 0],[ACK, stay at 1],[ACK 0, stay at 1],
 [Corrupt packet],[NAK, stay at 1],[ACK 0, stay at 1])

#block(width:100%,inset:10pt,fill:ice,radius:4pt)[
 *Read a slide fragment* #s[3-29] #h(1fr) #text(size:9.5pt)[A waits for ACK 0]
 #v(5pt)
 #align(center)[`rdt_rcv(rcvpkt) && (corrupt(rcvpkt) || isACK(rcvpkt,1))`]
 #line(length:100%,stroke:0.8pt+blue)
 #align(center,text(blue)[`udt_send(sndpkt)`    →    stay in Wait for ACK 0])
]
#footvn[`&&` là “và”, `||` là “hoặc”. A đang chờ ACK 0 mà nhận phản hồi hỏng hoặc ACK 1 thì gửi lại gói 0. Nếu không nhận gì, 2.2 có thể chờ mãi.]

#pagebreak(weak:true)

#block(breakable:false, width:100%)[
  *rdt 3.0 sender* #label("rdtfig") #h(1fr) #s[3-30, 3-31]
  #v(5pt)
  #grid(columns:(1fr,1.5fr,1fr),rows:(auto,auto,auto), align:center+horizon, gutter:5pt,
    rect(fill:rgb("#e6eef8"),stroke:0.8pt+blue,radius:9pt,width:100%,inset:8pt)[Ready for data \
    *Seq 0*],
    [Data from app \
    #text(blue)[→] \
    #text(10pt)[Send 0, start timer]],
    rect(fill:rgb("#f2f6fa"),stroke:0.8pt+blue,radius:9pt,width:100%,inset:8pt)[Wait for \
    *ACK 0*],
    [#text(blue)[↑] \
    #text(10pt)[Valid ACK 1 \
    Stop timer]],
    [#text(9.5pt,fill:luma(80))[One packet outstanding \
    at a time]],
    [#text(10pt)[Valid ACK 0 \
    Stop timer] \
    #text(blue)[↓]],
    rect(fill:rgb("#f2f6fa"),stroke:0.8pt+blue,radius:9pt,width:100%,inset:8pt)[Wait for \
    *ACK 1*],
    [Data from app \
    #text(blue)[←] \
    #text(10pt)[Send 1, start timer]],
    rect(fill:rgb("#e6eef8"),stroke:0.8pt+blue,radius:9pt,width:100%,inset:8pt)[Ready for data \
    *Seq 1*])
  #v(6pt)
  #text(10pt)[*Loops at either wait state* \
  Wrong or corrupt ACK → ignore it and keep waiting. \
  Timeout → resend the same packet, restart the timer and keep waiting.]
]

#trap[Waiting for ACK 1 but receiving ACK 0? In *rdt 2.2* the sender resends packet 1. In *rdt 3.0* it ignores ACK 0 and keeps the timer running. #s[3-28, 3-31]]
#vn[Cùng một ACK cũ nhưng hai phiên bản xử lý khác nhau. Nhìn tên giao thức trước khi chọn mũi tên.]

== A lost ACK, one delivery #s[3-31, 3-32]
#seqd(h:27pt, (
 ("1","r",[Packet 0 arrives. B delivers data once.],true),
 ("2","l",[ACK 0 lost],false),
 ("3","r",[Timeout at A. Resend packet 0.],true),
 ("4","l",[Duplicate discarded. B repeats ACK 0.],true),
 ("5","r",[A can now send packet 1.],true),
))
#vn[Mất ACK không có nghĩa là mất dữ liệu. B xác nhận lại gói 0 nhưng chỉ giao dữ liệu cho ứng dụng một lần.]

#tbl(columns:(1fr,1.65fr),[*What happened?*],[*What happens at the receiver?*],
  [Data packet lost],[The retransmission is the first copy to arrive.],
  [ACK lost],[The first copy was delivered. Discard the duplicate and repeat the ACK.],
  [Timeout too early],[The original may still be in transit. Use the sequence number to deliver the data once.])

*At the sender*, all three cases can look the same when the timer expires. The sender resends the outstanding packet. #s[3-31, 3-32]

// ============================================================================
// 3.4
// ============================================================================
#sec([3.4 Stop-and-wait and pipelining], [3-32 to 3-34], lbl: "t4")

In *stop-and-wait*, the #sl[sender sends *one packet*, then *waits* for receiver response] #s[3-24]. A fast link can sit idle while the ACK travels back.

#key[*Utilization* ($U_"sender"$): #sl[fraction of time sender *busy sending*] bits into the channel #s[3-32]
$ U_"sender" = (L \/ R) / ("RTT" + L \/ R) $
#vn[$L$: kích thước gói (*bits*). $R$: tốc độ truyền của link (*bits/s*). $D_"trans" = L / R$ là thời gian đẩy hết các bit của 1 gói lên dây.]]

*Worked example* #s[3-32, 3-33]: Link rate $R = 1 "Gbps" = 10^9 "bits/s"$, one-way propagation delay $= 15 "ms"$ (so $"RTT" = 2 times 15 = 30 "ms"$), packet size $L = 8000 "bits"$ ($1000 "bytes"$).

$ D_"trans" &= (8000 "bits") / (10^9 "bits/s") \
   &= 8 times 10^(-6) "s" = 0.008 "ms" $
$ U_"sender" &= (0.008 "ms") / (30 "ms" + 0.008 "ms") \
   &approx 0.00027 = 0.027% $

#vn[Mỗi vòng kéo dài 30,008 ms, nhưng chỉ mất 0,008 ms để đẩy gói lên đường truyền. Phần lớn thời gian bên gửi ngồi chờ ACK.]

== Pipelining #s[3-34]

#sl[Pipelining: sender allows multiple, “*in-flight*”, *yet-to-be-acknowledged* packets] #s[3-34].
#vn[Thay vì đợi ACK của gói 1, A tranh thủ gửi tiếp gói 2 và 3.]

*Three packets* fill three transmission slots in the same cycle. #s[3-34]#kr[225–226]
$ U_"sender" &= (3 dot L \/ R) / ("RTT" + L \/ R) \
  &= 0.024 / 30.008 approx 0.0008 $
#vn[Ở slide 3-34, tử số đúng là 3 × 0,008 = 0,024 ms. Slide in thừa một số 0.]

For a full window of $N$ packets, assume no loss, negligible ACK transmission time and no other bottleneck.#note-src[Derived from 3-34 and KR8e PDF pp. 225–226]
$ U_"sender" = min(1, (N dot L \/ R) / ("RTT" + L \/ R)) $
#vn[Tổng thời gian phát không thể chiếm hơn 100% một vòng, nên kết quả lớn nhất là 1.]

With several packets outstanding, the #sl[range of *sequence numbers* must be increased]. We need #sl[*buffering* at sender and/or receiver]. #s[3-34]

#footvn[Đổi byte sang bit bằng cách nhân 8. Đưa cả hai khoảng thời gian về cùng đơn vị trước khi cộng.]

// ============================================================================
// 3.5
// ============================================================================
#sec([3.5 Go-Back-N and Selective Repeat], [3-35 to 3-39], lbl: "t5")

A sender *window* is the range of packet numbers the sender may use before more ACKs arrive. The left edge, `base`, is the oldest unacknowledged packet. #s[3-35]#kr[227]
#vn[Nếu cửa sổ là 0–3 và A đã gửi cả bốn gói, A cần cửa sổ trượt sang phải mới gửi được gói 4.]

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

*One loss, two strategies.* Let $N = 4$. A sends 0–3. ACK 0 and ACK 1 make room for 4 and 5. Packet 2 is lost. What does B do with 3–5? #s[3-36, 3-38]

#key[*Go-Back-N (GBN)*, `timeout(n)`: #sl[retransmit packet n and *all higher seq \# packets in window*] #s[3-35]

*Selective Repeat (SR)*, `timeout`: #sl[retransmits *single unACKed packet* associated with timeout] #s[3-36]
#vn[Cùng mất gói 2. GBN gửi lại cả nhóm 2–5 vì B đã bỏ 3–5 trong ví dụ này. SR chỉ cần gửi bù gói 2 vì B đã giữ các gói đến sau.]]

- *GBN* uses #sl[*cumulative ACK*: ACK(n): ACKs all packets up to, including seq \# n] #s[3-35].
- *SR* uses individual ACKs. The #sl[receiver *individually ACKs* all correctly received packets] and buffers later packets for in-order delivery. #s[3-36]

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
  [`ACK(n)` covers], [All packets through `n`], [Packet `n` individually],
  [Timers at sender], [One timer (for oldest unACKed packet)], [One logical timer per unACKed packet],
  [Out-of-order pkt], [Discarded (or buffered#s[3-35]); re-ACKs last in-order pkt], [Buffered in receiver window and individually ACKed],
  [Trade-off], [Simple receiver, but 1 loss can trigger $N$ resends], [Minimal resends, but complex buffers & timers])

#pagebreak(weak:true)
#tag[SLIDING WINDOW    /    THE SENDER’S VIEW] #h(1fr) #s[3-35 to 3-38]
== Which ACK opens a new slot? #label("window-trace")
#key[In Go-Back-N, after a *new* cumulative ACK for packet $n$, #sl[move window forward to begin at $n+1$]. #s[3-35]
#vn[Cửa sổ rộng 4 gói. Mép trái là 2 thì mép phải là 5, vì phải đếm cả vị trí 2. Gói 6 còn ở ngoài.]]

*Same loss as before.* Packet 2 is lost. A always has more data. B discards out-of-order packets in this GBN example. Each row shows A’s window *after* the event.
$ "last allowed" = "base" + N - 1 $
#block(width:100%,breakable:false,above:6pt,below:8pt)[
 #let moving = (([Send 0 through 3],0),([ACK 0 arrives],1),([ACK 1 arrives],2),([Three repeats of ACK 1],2),([Timeout for 2],2),([ACK 2 arrives],3),([ACK 3 arrives],4),([ACK 4 arrives],5),([ACK 5 arrives],6))
 #table(columns:(1fr,..(28pt,)*10),align:(x,y)=>if x==0 {left+horizon} else {center+horizon},inset:(x:4pt,y:6pt),
  stroke:(x,y)=>if x==0 {(bottom:0.5pt+luma(190))} else if y==0 {none} else {
    let b=moving.at(y - 1).at(1)
    if x > b and x <= b+4 {0.8pt+blue} else {0.35pt+luma(215)}
  },
  fill:(x,y)=>if y==0 {mist} else if x>0 {
   let b=moving.at(y - 1).at(1)
   if x==b+1 {if b==2 {sand} else {mint}} else if x>b+1 and x <= b+4 {ice} else {white}
  },
  [*Event at A*],..range(10).map(i=>text(10pt,weight:"bold")[#i]),
  ..moving.map(((ev,b))=>(ev,..range(10).map(i=>if i==b {strong[#i]} else if i>b and i < b+4 {[#i]} else {[]}))).flatten())
]
#footvn[Mỗi hàng có đúng 4 ô được đánh số. Ô đậm là mép trái. ACK 1 lặp lại chỉ báo B vẫn thiếu gói 2. Hết giờ thì A gửi lại 2–5, cửa sổ vẫn đứng yên.]
#grid(columns:(1fr,1fr),column-gutter:12pt,
 block(width:100%,inset:9pt,fill:mist,radius:3pt)[*At B* \ B gets packet 2 on retry. B accepts it and sends ACK 2.],
 block(width:100%,inset:9pt,fill:ice,radius:3pt)[*At A* \ Only when ACK 2 arrives can the window open a slot for packet 6.])
#footvn[B nhận gói và A nhận ACK là hai thời điểm khác nhau. Khi vẽ, chỉ dời cửa sổ lúc ACK tới A.]

== What changes with Selective Repeat? #s[3-37, 3-38]
B keeps packets 3, 4 and 5. Its ACKs mark those packets individually. At A, only packet 2 times out. B decides what to do based on its receive window. #s[3-37]
#tbl(columns:(1.2fr,1.95fr),[*Packet arrives at B*],[*SR receiver action*],
 [In the current window],[ACK it. Keep new data until it can be delivered in order.],
 [In the preceding window],[Repeat the ACK. Never deliver the same data twice.],
 [Outside both windows],[Ignore the packet.])
#footvn[Nếu ACK bị mất, A có thể gửi lại gói B đã giao. B cần xác nhận lại để A ngừng gửi bản sao.]

#pagebreak(weak:true)

#trap[In *GBN*, ACK 1 includes packet 1. In *TCP*, ACK 100 means byte 100 is expected next. #s[3-35, 3-41]]
#vn[GBN báo số gói cuối đã nhận liền mạch. TCP báo byte kế tiếp còn chờ.]

== When can the SR window move? #label("sr-case")

#block(breakable:false, width:100%)[
  #text(10pt, fill:luma(75))[Sender window, $N=4$ #h(1fr) #s[3-37, 3-38]]
  #v(5pt)
  #table(columns:(1fr,50pt,50pt,50pt,50pt),align:(left,center,center,center,center),inset:7pt,stroke:0.5pt+luma(170),
    fill:(x,y)=>{if x==0 {rgb("#f3f6fa")} else if y==1 and x>1 {rgb("#dcefe8")} else if y < 2 and x==1 {rgb("#fbe7d8")} else {white}},
    [After ACK 0 and ACK 1],[*2*],[3],[4],[5],
    [After ACK 3, 4 and 5],[*2*],[3 ✓],[4 ✓],[5 ✓],
    [After ACK 2 finally arrives],[*6*],[7],[8],[9])
  #vn[Dấu ✓ là gói đã được xác nhận. Dù 3–5 đã có dấu ✓, mép trái vẫn mắc ở gói 2. Khi ACK 2 về, cửa sổ nhảy thẳng đến 6.]
]

*At B*, receiving the missing packet lets B deliver 2, 3, 4 and 5 to the application. B sends ACK 2. *At A*, only the arrival of that ACK lets the sender advance past all four packets. #s[3-37, 3-38]
#vn[B giao dữ liệu ngay khi nhận đủ. A phải chờ ACK quay về mới biết B đã nhận.]

== Selective Repeat window-size dilemma #s[3-38, 3-39]

Use sequence numbers 0, 1, 2, 3 and a window of three. B accepts 0, 1 and 2. Its new window contains 3, 0 and 1. All ACKs are lost, so A retransmits the old packet 0. B could mistake it for a new packet. #s[3-39]
#vn[Gói 0 cũ vẫn nằm trong cửa sổ mới. Giới hạn dưới đây giữ hai cửa sổ không chồng lên nhau.]

$ "window size" <= ("size of sequence number space") / 2 $

With four possible numbers, the maximum SR window size is two.#kr[235]

// ============================================================================
// 3.6
// ============================================================================
#sec([3.6 TCP overview and segment structure], [3-40], lbl: "t6")

TCP gives an application a continuous stream of bytes. The sender can split a write across segments or combine data from several writes.

#key[TCP provides a #sl[*reliable, in-order* byte steam] with #sl[no "*message boundaries*"] #s[3-40]
#vn[Slide 3-40 in nhầm “byte steam”. Học đúng là *byte stream*. Một lần ghi của ứng dụng có thể được chia thành nhiều segment.]#kr[243]]

Key properties of TCP from slide `[3-40]`:

- *Point-to-point:* #sl[*one sender, one receiver*] (no multicasting).
- *Connection-oriented:* #sl[*handshaking* (exchange of control messages) initializes sender, receiver state before data exchange].
- *Full duplex data:* #sl[*bi-directional* data flow in same connection] (A can send data to B while B sends data to A).
- *MSS* (#sl[maximum segment size]) counts application data. A 1500-byte IP packet with a 20-byte IP header and a 20-byte TCP header can carry 1460 data bytes.#kr[240]
- *Cumulative ACKs & Pipelining:* #sl[TCP congestion and flow control set *window size*].
- *Flow controlled:* #sl[sender will not *overwhelm* receiver].

#tbl(columns: (1.05fr, 1.95fr), [*TCP header field (20 B base)*], [*What it does* #s[3-40]#kr[241–242]],
  [Source & destination port (16 + 16 bits)], [Identify the local and remote endpoints for multiplexing/demultiplexing],
  [Sequence number (32 bits)], [Byte-stream number of the *first data byte* in this segment],
  [Acknowledgement number (32 bits)], [Byte-stream number of the *next byte expected* from the other side],
  [`ACK`, `SYN`, `FIN`, `RST` flag bits], [`ACK`: ACK field valid; `SYN`: setup; `FIN`: close; `RST`: reset connection],
  [Receive window `rwnd` (16 bits)], [Flow control: number of free buffer bytes the receiver is willing to accept],
  [Internet checksum (16 bits)], [Detects bit errors across header and payload (mandatory in TCP)])
#vn[Một segment có thể vừa chở dữ liệu đi, vừa xác nhận dữ liệu nhận từ chiều ngược lại.]
// ============================================================================
// 3.7
// ============================================================================
#sec([3.7 TCP sequence numbers and ACKs], [3-41], lbl: "t7")

Return to the chat on page #pg("intro"). A sends HELLO followed by WORLD, one byte per letter. Start at byte 100.
- Segment 1 carries bytes `100..104` $arrow.r$ its *Sequence number* is `100` (its *first* byte).
- Segment 2 carries bytes `105..109` $arrow.r$ its *Sequence number* is `100 + 5 = 105`.
- Once Host B receives `"HELLO"` (`100..104`), what byte is B waiting for next? Byte `105` $arrow.r$ B sends *`ACK = 105`*!

#key[*Sequence numbers:* #sl[byte stream "number" of *first byte* in segment’s data] #s[3-41]

*Acknowledgements:* #sl[seq \# of *next byte expected* from other side] (*cumulative ACK*) #s[3-41]
#vn[TCP đánh số từng *byte* dữ liệu chứ không đánh số gói (segment). Nhận xong đến byte `104` thì gửi `ACK = 105` ("tôi đang chờ byte 105 trở đi").]]

For consecutive segments of *new data* from the same host, with no SYN or FIN,
$ "Seq"_"next" = "Seq"_"current" + "DataLength"_"current" $

#block(breakable:false,width:100%,above:4pt,below:6pt)[
 #table(columns:(1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr),stroke:0.5pt+luma(167),inset:(y:5pt),align:center,
   fill:(x,y)=>if x < 5 {ice} else {mint},
   ..("H","E","L","L","O","W","O","R","L","D").map(it=>strong(it)),..range(100,110).map(it=>[ #it ]))
 #footvn[Năm ô đầu là 100 đến 104. Byte 105 thuộc chữ W của segment tiếp theo. B có thể gửi dữ liệu của mình cùng lúc với ACK 105.]
]
== Which segments use sequence numbers?

#tbl(columns: (1.15fr, 0.7fr, 1.55fr), [*Segment type*], [*Seq consumed*], [*Rule for next segment from the same host*],
  [Normal data segment ($L > 0$ bytes)], [*$L$ bytes*], [Next new data segment starts at $"Seq" + L$ #s[3-41]],
  [*Pure ACK* (`SYN=0, FIN=0`, $0$ data bytes)], [*$0$ bytes*], [An ACK alone leaves the next new data Seq unchanged.#kr[245–246, 298]],
  [*SYN or FIN* (0 data bytes)], [1 per flag], [A SYN at `x` is acknowledged by `x + 1`. Each FIN uses one number too. #s[3-52]#kr[260–261] †],
  [*Retransmission* of lost data], [*$0$ new*], [Reuses the *exact original `Seq`* of the missing bytes #s[3-44, 3-45]])
#footvn[Bit ACK bằng 1 chỉ báo trường ACK có hiệu lực. Một gói như vậy vẫn có thể mang dữ liệu. Muốn biết Seq có tăng không, nhìn số byte mới và hai cờ SYN, FIN.]
*Piggybacking* means sending an ACK with data. #s[3-41]#kr[245–246] In this Telnet example, A sends the letter C at byte 42. B echoes C at byte 79 and acknowledges A in the same segment. A then sends a *pure ACK*.

#seqd(steps: true, h: 25pt, (
  ("1", "r", [*Seq = 42*, ACK = 79, data = `'C'` (1 byte)], true),
  ("2", "l", [Seq = 79, *ACK = 43*, data = `'C'` (1 byte)], true),
  ("3", "r", [Seq = 43, *ACK = 80*, no data (pure ACK)], true),
))

#vn[B nhận byte 42 nên chờ 43. A nhận byte 79 nên chờ 80. ACK cuối không mang dữ liệu nên byte tiếp theo A gửi vẫn là 43.]

== Cumulative ACKs and gaps #s[3-41] #label("gap")

ACK 350 confirms all bytes through 349. If 390–439 arrive before 350–389, B still needs byte 350. A receiver that buffers the later bytes can acknowledge through 439 once the gap is filled.#kr[244, 257]

#block(breakable:false)[
#grid(columns:(1fr,1fr,1.2fr),stroke:0.5pt+luma(145),inset:7pt,align:center,fill:(x,y)=>if x==1 and y==0 {rgb("#fce7d8")} else {rgb("#e4eff6")},
 [300–349 ✓],[350–389 ?],[390–439 buffered],
 [300–349 ✓],[350–389 ✓],[390–439 ✓])
#vn[B đã giữ 390–439 nhưng còn thiếu 350–389 nên ACK vẫn là 350. Nhận bù đúng 40 byte đó, B có đủ đến 439 và chuyển thẳng sang ACK 440.]
]

#trap[A SYN uses one sequence number. If the SYN carries `Seq = x`, the first data byte is `x + 1`. #s[3-52] For data-only exercises, state how you interpret the initial value.]
#vn[Bài 3–5 dưới đây quy ước số cho sẵn là số của byte dữ liệu đầu. Nếu đề cho Seq của SYN, nhớ cộng 1 trước khi tính dữ liệu.]

// ============================================================================
// 3.8
// ============================================================================
#sec([3.8 RTT estimation and timeout], [3-42 to 3-43], lbl: "t8")

*The problem.* How long should TCP wait before declaring a segment lost? The timeout must be #sl[longer than RTT, but RTT varies] with router queueing #s[3-42]:
- #sl[too short: *premature timeout*, unnecessary *retransmissions*] #s[3-42]
- #sl[too long: *slow reaction* to segment loss] #s[3-42]

#key[*Timeout interval:* #sl[EstimatedRTT plus "*safety margin*"] #s[3-43]
$ "TimeoutInterval" = "EstimatedRTT" + 4 dot "DevRTT" $
#vn[EstimatedRTT là thời gian khứ hồi ước tính. DevRTT đo độ dao động. Mạng càng thất thường, TCP càng chừa thêm thời gian chờ.]]

*SampleRTT* is the #sl[measured time from *segment transmission* until *ACK receipt*]. The slide says to #sl[ignore retransmissions]. #s[3-42]
#vn[Gửi hai lần rồi chỉ nhận một ACK, ta khó biết phải tính từ lần gửi nào.]#note-src[KR8e P33, PDF pp. 246, 305]

+ *Smooth the average* with an *EWMA* (#sl[*exponential weighted moving average*], typical $alpha = 0.125 = 1/8$) #s[3-42]:
  $ "EstimatedRTT"_"new" = (1 - alpha) dot "EstimatedRTT"_"old" + alpha dot "SampleRTT" $
+ *Track variability* with *DevRTT* (#sl[EWMA of SampleRTT *deviation* from EstimatedRTT], typical $beta = 0.25 = 1/4$) #s[3-43]:
  $ "DevRTT"_"new" = (1 - beta) dot "DevRTT"_"old" + beta dot abs("SampleRTT" - "EstimatedRTT"_"new") $

#trap[Use the *new* EstimatedRTT in the absolute difference for DevRTT.]

// ============================================================================
// 3.9
// ============================================================================
#sec([3.9 TCP reliable data transfer and fast retransmit], [3-43 to 3-45], lbl: "t9")

How can the sender notice a missing segment before the retransmission timer expires?

A single timer tracks the *oldest unACKed segment*. When it expires, #sl[retransmit segment that caused timeout] and #sl[restart timer]. #s[3-43] Repeated timeouts can double the interval each time.#kr[252–253]

#tbl(columns: (1.25fr, 1.35fr), [*Event at TCP receiver*], [*TCP receiver action* #s[3-44]],
  [In-order segment with expected seq \#; all earlier data already ACKed], [#sl[*delayed ACK*. Wait up to *500ms* for next segment]. If none arrives, send ACK.],
  [In-order segment with expected seq \#; one earlier segment has ACK pending], [#sl[immediately send single *cumulative ACK*], ACKing both in-order segments.],
  [Out-of-order segment with higher-than-expected seq \# (*gap detected*)], [#sl[immediately send *duplicate ACK*, indicating seq. \# of next expected byte].],
  [Segment arrives that partially or completely fills the gap], [#sl[*immediate send ACK*], provided segment starts at the lower end of the gap.])

== Fast retransmit #s[3-45]

#key[*TCP fast retransmit:* #sl[if sender receives 3 additional ACKs for same data ("*triple duplicate ACKs*"), resend *unACKed segment with smallest seq \#*] — *before* the timer expires! #s[3-45]
#vn[Trong ví dụ này, ACK đầu là xác nhận bình thường. Chỉ ba ACK lặp phía sau mới kích hoạt gửi lại nhanh.]]

*Why wait for three?* #sl[Receipt of three duplicate ACKs indicates *3 segments received after a missing segment* – lost segment is likely.] #s[3-45]
#vn[Một ACK trùng có thể do gói tới trễ. Khi ba gói sau đều tới trước, khả năng gói đó bị mất cao hơn.]#note-src[Reasoned answer to KR8e P36, PDF pp. 255, 305]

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
)) #label("fastfig")

#trap[The first ACK 100 is the original. Only the three repeats count as duplicates. In a different trace, if ACK 100 is lost but ACK 120 arrives in time, ACK 120 already covers the earlier bytes. #s[3-45]]

// ============================================================================
// 3.10
// ============================================================================
#sec([3.10 TCP flow control], [3-46 to 3-49], lbl: "t10")

TCP keeps incoming data in a *receive buffer* until the application reads it. What if the #sl[network layer delivers data faster than application layer removes data from *socket buffers*]? #s[3-46]

#key[*Flow control:* #sl[*receiver controls sender*, so sender won’t *overflow* receiver’s *buffer* by transmitting too much, too fast] #s[3-48] _(formula:#kr[258])_
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
#vn[Trong ngoặc là số byte đã nhận nhưng ứng dụng chưa đọc. Lấy dung lượng bộ đệm trừ số đó, ta được chỗ trống rwnd.]]

#block(sticky:true)[*How TCP enforces flow control* #s[3-48]]
- #sl[TCP receiver "*advertises*" *free buffer space* in *rwnd* field in TCP header] of every segment it sends back.
- #sl[sender limits amount of *unACKed* (“*in-flight*”) data to received *rwnd*].#kr[259]
- #sl[guarantees *receive buffer* will not overflow].

*Zero window.* If `rwnd = 0`, normal transmission pauses. In the textbook example A sends periodic one-byte probes so B reports its current window.#kr[259]
#vn[B có thể đã đọc bớt dữ liệu nhưng chưa gửi gì về. Gói thăm dò giúp A biết khi nào B lại còn chỗ.]
#footvn[*rwnd* là chỗ trống do máy nhận báo. *cwnd* là giới hạn do bên gửi tự đặt theo tình trạng mạng. Số byte chưa được xác nhận chiếm chỗ trong cả hai giới hạn.]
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

When both windows limit the sender, use the smaller value.#kr[275]
$ "InFlight" &= "LastByteSent" - "LastByteAcked" \
   "Room for new data" &= max(0, min("cwnd", "rwnd") - "InFlight") $
#text(8.5pt,fill:luma(110))[† Derived from the in-flight limit in KR8e, PDF p. 275.]

// ============================================================================
// 3.11
// ============================================================================
#sec([3.11 Opening and closing a TCP connection], [3-49 to 3-53], lbl: "t11")

A delayed copy of an old connection request can arrive after the client has left. A server that accepts after two messages might keep a *half-open connection* or accept duplicate data. #s[3-50, 3-51]

#key[*TCP 3-way handshake:* `SYN` $arrow.r$ `SYNACK` $arrow.r$ `ACK` #s[3-49, 3-52]

Before sending data, client and server #sl[agree to *establish connection*] and #sl[agree on *connection parameters* (e.g., *starting seq \#s*)] #s[3-49].
#vn[Mỗi bên dùng một số thứ tự cho SYN. Bước ba cho server biết client đã nhận được phản hồi, tránh mở nhầm kết nối do yêu cầu cũ tới trễ.]]

#seqd(h: 27pt, (
  ("1", "r", [`SYNbit = 1, Seq = x` (client chooses ISN `x`, no data)], true),
  ("2", "l", [`SYNbit = 1, Seq = y, ACKbit = 1, ACKnum = x + 1` (no data)], true),
  ("3", "r", [`SYNbit = 0, Seq = x + 1, ACKbit = 1, ACKnum = y + 1` (may carry data)], true),
))
#footvn[ISN là số thứ tự ban đầu (Initial Sequence Number). ACKbit chỉ có giá trị 0 hoặc 1. ACKnum ở bước hai mới là số thứ tự tiếp theo server chờ từ client.]
- Receiving the SYN-ACK in Step 2 #sl[indicates *server is live*]. #s[3-52]
- Acknowledging the SYN-ACK in step 3 #sl[indicates *client is live*]. This segment may carry application data, starting at byte `x + 1`. #s[3-52]#kr[260–261]

== Closing a TCP connection #s[3-53]

Because TCP is *full duplex*, closing one direction does not automatically shut the other. Thus, #sl[client, server *each close their side* of connection] #s[3-53]:
- Either side finishes sending and transmits: #sl[send TCP segment with *FIN bit = 1*] #s[3-53].
- The peer must #sl[respond to received FIN with *ACK*]. The #sl[ACK can be *combined with own FIN*]. #s[3-53] A FIN consumes one sequence number.†
#vn[FIN chỉ đóng chiều gửi của một bên. Bên kia vẫn có thể gửi nốt dữ liệu rồi mới đóng chiều của mình.]
// ============================================================================
// 3.12
// ============================================================================
#sec([3.12 Principles of congestion control], [3c-2 to 3c-8], lbl: "t12")

Even a fast receiver can see long delays when many senders share the same bottleneck link.

#key[*Congestion:* #sl[*too many sources* sending *too much data too fast* for *network* to handle] #s[3c-2]
#vn[Flow control lo máy nhận đọc không kịp. Congestion control lo nhiều luồng dồn vào mạng quá nhanh.]]

Two direct symptoms at routers #s[3c-2]:
- #sl[*long delays* (*queueing* in router buffers)]
- #sl[*packet loss* (*buffer overflow* at routers)]

== How to read the three congestion scenarios

#tbl(columns:(0.7fr,1.45fr,1.6fr),[*Symbol*],[*Count this*],[*Meaning*],
  [$lambda_("in")$],[Original data],[Application input rate],
  [$lambda'_("in")$],[Original data + resends],[Load offered to the network],
  [$lambda_("out")$],[Useful data delivered],[Receiver throughput])
#vn[Gửi một gói hai lần làm tăng lượng dữ liệu trên đường truyền. Ứng dụng bên nhận vẫn chỉ nhận được một gói mới.]

#block(breakable:false)[
*1 · One router, infinite buffer* #s[3c-2]

Two identical flows share a link of capacity $R$ equally. For each flow, #sl[*throughput* can never exceed *capacity*] and #sl[*delay increases* as capacity approached]. The limit here is $R/2$ per flow. #s[3c-7]

#block(breakable:false,width:100%,height:134pt,above:9pt,below:6pt,{
  set text(size:9.5pt)
  place(dx:14pt,dy:0pt,strong[Useful throughput per flow])
  place(dx:261pt,dy:0pt,strong[Queueing delay])
  for ox in (0pt,235pt) {
    place(line(start:(ox+36pt,19pt),end:(ox+36pt,103pt),stroke:0.8pt))
    place(line(start:(ox+36pt,103pt),end:(ox+218pt,103pt),stroke:0.8pt))
    place(line(start:(ox+158pt,19pt),end:(ox+158pt,103pt),stroke:(dash:"dashed",paint:luma(130),thickness:0.7pt)))
    place(dx:ox+150pt,dy:108pt,[$R/2$])
    place(dx:ox+188pt,dy:107pt,[$lambda_("in")$])
  }
  place(line(start:(36pt,103pt),end:(158pt,37pt),stroke:2pt+blue))
  place(line(start:(158pt,37pt),end:(217pt,37pt),stroke:2pt+blue))
  place(line(start:(36pt,37pt),end:(158pt,37pt),stroke:(dash:"dotted",paint:luma(110),thickness:0.7pt)))
  place(dx:7pt,dy:32pt,[$R/2$])
  place(dx:9pt,dy:15pt,[$lambda_("out")$])
  place(curve(stroke:2pt+rgb("#994314"), curve.move((271pt,102pt)),curve.cubic((355pt,101pt),(381pt,94pt),(389pt,20pt))))
})
#vn[Đọc hai hình tại cùng một mức tải. Khi gần $R/2$, mỗi luồng khó tăng tốc độ nhận thêm, còn hàng đợi kéo dài rất nhanh.]]

*2 · One router, finite buffer* #s[3c-3 to 3c-5]

#tbl(columns:(0.6fr,1.4fr,1.8fr),[*Case*],[*Sender knows*],[*What costs capacity?*],
 [2a],[Knows when space is free],[Waits for room. No retransmissions.],
 [2b],[Knows which packets were dropped],[Resends only lost data. Fewer slots remain for new packets.],
 [2c],[Only knows a timer expired],[May resend a delayed packet. Both copies can arrive.])
#vn[2b gửi lại vì gói đã mất. 2c có thể gửi lại oan vì gói chỉ đến muộn. Cùng tải đầu vào, 2c có thể chuyển được ít dữ liệu mới hơn.]

#block(breakable:false,width:100%)[
*3 · Multiple hops, four senders* #s[3c-6]
#v(6pt)
#grid(columns:(auto,1fr,auto),column-gutter:12pt,align:horizon,
  block(width:205pt,height:122pt,{
    set text(size:9pt)
    place(dx:10pt,dy:0pt,strong[Useful throughput of one flow])
    place(line(start:(29pt,21pt),end:(29pt,96pt),stroke:0.8pt))
    place(line(start:(29pt,96pt),end:(199pt,96pt),stroke:0.8pt))
    place(curve(stroke:2pt+blue,curve.move((29pt,96pt)),curve.cubic((67pt,70pt),(98pt,41pt),(114pt,48pt)),curve.cubic((131pt,53pt),(115pt,92pt),(195pt,95pt))))
    place(dx:3pt,dy:19pt,[$lambda_("out")$])
    place(dx:44pt,dy:102pt,[Offered load including retries])
  }),
  [Traffic on the final shared link can crowd out a flow that already crossed several routers. Its useful throughput can approach zero even as offered load rises.],[])
#vn[Gói bị bỏ ở chặng cuối thì công truyền qua các chặng trước cũng mất. Đẩy thêm gói vào mạng lúc này có thể làm lượng dữ liệu tới đích giảm.]
]
#text(9pt, fill:luma(80))[Qualitative curves redrawn from 3c-2 and 3c-6. The curves illustrate trends, not measured values.]
#key[#sl[*loss/retransmission* decreases effective throughput] #s[3c-7] \
#sl[*un-needed duplicates* further decreases effective throughput] #s[3c-7] \
#sl[*upstream* transmission capacity / buffering *wasted* for packets lost downstream] #s[3c-7]]

#pagebreak(weak:true)
#tag[CONGESTION    /    WORKED EXAMPLE] #h(1fr) #note-src[Based on 3c-2 to 3c-7]
== What does an extra transmission cost? #label("costs")
Two students are sending files through one router. Its outgoing link can carry 12 Mbit/s. Assume the two flows share it equally. Neither receiver is short of buffer space.

#grid(columns:(1fr,25pt,1.15fr,25pt,1.1fr),align:center+horizon,gutter:4pt,
  unit([Flow A \ 8 Mbit/s]),[↘],grid.cell(rowspan:2,unit([*Router queue* \ Packets wait here],bg:sand)),grid.cell(rowspan:2,[→]),grid.cell(rowspan:2,unit([*One link* \ 12 Mbit/s],bg:mint)),
  unit([Flow B \ 8 Mbit/s]),[↗])
#footvn[Hai máy gửi tổng cộng 16 Mbit mỗi giây. Đường ra chỉ chuyển được 12 Mbit, nên nếu còn chỗ thì sau mỗi giây có thêm 4 Mbit nằm chờ.]

*1   Find the bottleneck.* In the infinite-buffer case the queue can keep growing. With equal sharing, each flow reaches at most half the link rate. #s[3c-2]
$ "maximum per flow" &= (12 "Mbit/s")/2 = 6 "Mbit/s" \
  "extra backlog in 3 seconds" &= (16-12) "Mbit/s" times 3 "s" \
  &= 12 "Mbit" $
#footvn[Bộ đệm lớn giúp giữ gói, nhưng đường ra vẫn chỉ truyền được 12 Mbit/s. Gói đến sau phải chờ lâu hơn.]

*2   Count new data.* Now consider a finite buffer. Send four distinct packets. Count attempts at the source until all four reach B. #s[3c-3 to 3c-5]
#block(width:100%,inset:9pt,fill:mist,radius:4pt)[
 #let tile(v,bg) = block(width:100%,inset:5pt,fill:bg,stroke:0.55pt+rgb("#7d8ea1"),radius:2pt,align(center,v))
 #grid(columns:(1.64fr,..(0.52fr,)*5,1.15fr),align:horizon,gutter:4pt,
  [*What happens*],grid.cell(colspan:5,align(center,[*Transmission attempts*])),align(right,[*New packets*]),
  [No loss],tile([A],ice),tile([B],ice),tile([C],ice),tile([D],ice),[],align(right,[4 from 4]),
  [B dropped],tile([A],ice),tile([B ×],sand),tile([C],ice),tile([D],ice),tile([B],mint),align(right,[4 from 5]),
  [B only delayed],tile([A],ice),tile([B],ice),tile([C],ice),tile([D],ice),tile([B′],sand),align(right,[4 from 5]))
]
#footvn[Hàng hai cần gửi lại B vì bản đầu bị mất. Hàng ba gửi thêm B′ vì hết giờ. Cả hai bản đều tới nơi, nhưng ứng dụng vẫn chỉ nhận một B. Cùng 5 lượt gửi, nguyên nhân lại khác.]

*3   Locate the drop.* A packet crosses two links before the next router drops it. The next attempt must use those two links again. #s[3c-6, 3c-7]
#grid(columns:(1fr,1fr,1fr),column-gutter:8pt,align:center,
 unit([1  ·  Link used →]),unit([2  ·  Link used →]),unit([3  ·  Queue full ×],bg:sand))
#footvn[Đếm cả công đã tốn ở các chặng trước. Một gói mất gần đích có thể buộc nhiều đường truyền phải làm lại.]
#trap[Count *distinct* data at the application. Two delivered copies of the same packet take up capacity but contribute only one packet of useful data.]
#pagebreak(weak:true)

== Where does feedback come from?

#tbl(columns: (auto, 1fr, 1fr), [*Control approach*], [*End-to-end* #s[3c-7]], [*Network-assisted* #s[3c-8]],
  [Router feedback], [#sl[no *explicit feedback* from network]], [#sl[*routers* provide *direct feedback*] to hosts],
  [How sender adapts], [#sl[congestion *inferred* from observed *loss, delay*]], [#sl[may indicate *congestion level* or explicitly set *sending rate*]],
  [Examples], [Classic TCP (Tahoe, Reno)], [TCP ECN (*Explicit Congestion Notification*), ATM])

// ============================================================================
// 3.13
// ============================================================================
#sec([3.13 TCP congestion control], [3c-9 to 3c-12], lbl: "t13")

Classic TCP uses a local *congestion window* (cwnd). The sender treats loss as a signal to slow down. A missing ACK alone does not tell the sender which router, if any, dropped a packet.#kr[275–276]

#key[#sl[*cwnd* is *dynamically adjusted* in response to observed network congestion] #s[3c-9]
$ "TCP sending rate" approx "cwnd" / "RTT" "bytes/sec" $
#vn[Nếu cwnd là giới hạn chính và bên gửi luôn có dữ liệu, mỗi RTT gửi được xấp xỉ một cửa sổ. Đổi cwnd sang byte trước khi tính tốc độ theo byte/s.]]

== From slow start to congestion avoidance

#sl[When connection begins, increase rate *exponentially*]. In the slide model, start at 1 MSS. Each new ACK adds 1 MSS. With one ACK per segment, the window doubles each RTT. #s[3c-10]
#vn[Cửa sổ có 4 gói, nhận đủ 4 ACK mới thì tăng thêm 4 thành 8. Slow start khởi đầu nhỏ nhưng tăng rất nhanh.]

At the *slow-start threshold*, #sl[when *cwnd ≥ ssthresh*], switch to congestion avoidance. Increase the window by about *1 MSS per RTT*. #s[3c-11]

#block(breakable:false)[
  #text(10pt,weight:"bold",fill:blue)[TCP RENO     /     STATE TRANSITIONS] #label("reno") #h(1fr) #s[3c-12]
  #v(7pt)
  #grid(columns:(1fr,1.12fr,1.1fr),align:center+horizon,gutter:3pt,
    rect(width:100%,fill:rgb("#e6eef8"),inset:8pt,radius:5pt)[*Slow start* \
    ×2 per RTT],
    [#text(10pt)[cwnd ≥ ssthresh] \
    #text(blue)[→]],
    rect(width:100%,fill:rgb("#e2f2ea"),inset:8pt,radius:5pt)[*Congestion avoidance* \
    +1 MSS per RTT],
    [#text(10pt)[From either state \
    3 duplicate ACKs ↘]],[],
    [#text(10pt)[↗ New ACK covers \
    missing segment]],
    [],rect(width:100%,fill:rgb("#fcead8"),inset:8pt,radius:5pt)[*Fast recovery* \
    ssthresh + 3 MSS],[])
  #v(8pt)
  #align(center)[*Timeout in any state* → slow start at 1 MSS]
]

#pagebreak(weak:true)
#tag[TCP RENO    /    FROM ONE ACK TO A FULL ROUND] #h(1fr) #s[3c-9 to 3c-12]
== Follow a connection from 1 to 12 MSS #label("rounds")
#key[*cwnd* limits the data in flight. *ssthresh* tells TCP when to change the growth rule. Each row in the diagram below is the window at the *start* of a round.
#vn[Hãy ghi hai số riêng. Cửa sổ cho biết đang được gửi bao nhiêu. Ngưỡng cho biết còn tăng nhanh hay đã chuyển sang tăng chậm.]]

Assume a full window, one ACK per full-sized segment and no loss through round 7. Let `ssthresh = 8 MSS`. In this round model, count one RTT per row.#note-src[Example from 3c-10 to 3c-12]
#block(width:100%,above:7pt,below:8pt)[
 #let bars= (1,2,4,8,9,10,11,12)
 #grid(columns:(42pt,64pt,1fr,122pt),row-gutter:5pt,align:horizon,
  [*Round*],[*cwnd*],[*One square = 1 MSS*],[*What happens next*],
  ..bars.enumerate().map(((i,w))=>(
   [#(i+1)],[#w MSS],
   grid(columns:(14pt,)*12,column-gutter:2pt,
    ..range(w).map(j=>rect(width:100%,height:13pt,fill:if i < 3 {ice} else {mint},stroke:0.6pt+blue,radius:1pt))),
   text(10pt,if i < 3 {[Slow start  →  #(2*w)]} else if i < 7 {[Avoidance  →  #(w+1)]} else [*Loss detected*])
  )).flatten())
]
#vn[Vòng 3 bắt đầu với 4 MSS. Bốn ACK mới đưa cửa sổ lên 8. Ngay ở vòng 4 đã chạm ngưỡng nên sang vòng 5 chỉ lên 9.]

== Why a new ACK does not always add 1 MSS
*In slow start*, four full-sized segments generate four new ACKs. Watch the window after each one. #s[3c-10]
#grid(columns:(1fr,1fr,1fr,1fr,1fr),column-gutter:5pt,align:center,
 unit([Start \ *4*],bg:mist),unit([1st ACK \ *5*]),unit([2nd ACK \ *6*]),unit([3rd ACK \ *7*]),unit([4th ACK \ *8*],bg:mint))

*In congestion avoidance*, the increase per new ACK is smaller. Use bytes for both quantities below. #s[3c-12]#kr[278]
$ Delta "cwnd" &= "MSS" times "MSS" / "cwnd" \
 &= (1000 "B" times 1000 "B") / (8000 "B") \
 &= 125 "B" quad "for the first new ACK" $
#footvn[Với cửa sổ 8.000 byte và MSS 1.000 byte, ACK đầu chỉ cộng 125 byte. Các ACK sau dùng cửa sổ vừa cập nhật. Cả vòng tăng xấp xỉ một MSS.]

#trap[At the end of round 8, take 12 MSS as the window just before loss. A timeout and three duplicate ACKs give the same new threshold, but different immediate windows. #s[3c-12]]
#pagebreak(weak:true)

#block(breakable:false)[
#sl[On loss event, *ssthresh* is set to *1/2 of cwnd* just before loss event]. #s[3c-11]
$ "ssthresh"_"new" = ("cwnd"_"before loss") / 2 $
#vn[Lấy một nửa cửa sổ ngay trước khi mất gói. Đừng chia đôi ngưỡng cũ.]]

== A complete fast recovery example #s[3c-12]#kr[279–280]
Continue from round 8 with *12 MSS*. Assume a single loss. The third duplicate ACK triggers fast retransmit. Read each row as an event within recovery.#note-src[Worked example]

#tbl(columns:(1.15fr,1fr,1.3fr),[*Event*],[*cwnd in MSS*],[*State after event*],
  [Third duplicate ACK],[$12/2 + 3 = 9$],[Fast recovery],
  [One more duplicate ACK],[$9+1=10$],[Fast recovery],
  [New ACK covers the loss],[$"ssthresh" = 6$],[Congestion avoidance],
  [If a timeout occurs instead],[1],[Slow start])

#vn[ACK trùng thứ ba đưa cửa sổ lên mức tạm thời 9. Thêm một ACK trùng thì lên 10. ACK mới xác nhận phần thiếu đưa cửa sổ về ngưỡng 6.]

*Why react differently?* Duplicate ACKs indicate that later segments are reaching the receiver. A timeout gives the sender less evidence of progress, so Reno takes the more conservative action.#kr[279]

== Reading a round-by-round plot #s[3c-12] #label("plot")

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
  place(dx: 120pt, dy: 138pt, text(8.5pt)[Transmission round · cwnd in MSS · Reno (solid), Tahoe (dotted) #note-src[Example based on 3c-12]])

  // Initial ssthresh = 8 dashed line (rounds 1..8)
  place(line(start: (gx(0.5), gy(8)), end: (gx(8), gy(8)), stroke: (paint: rgb("#b45309"), thickness: 0.8pt, dash: "dashed")))
  place(dx: gx(0.7), dy: gy(8) - 11pt, text(fill: rgb("#b45309"), weight: "bold")[initial `ssthresh = 8`])

  // New ssthresh = 6 dashed line (rounds 8..13)
  place(line(start: (gx(8), gy(6)), end: (gx(15), gy(6)), stroke: (paint: rgb("#b45309"), thickness: 0.8pt, dash: "dashed")))
  place(dx: gx(5.15), dy: gy(5.4), text(fill: rgb("#944306"), weight: "bold")[`ssthresh = 6` →])

  // Tahoe dashed curve after round 8
  let tahoe = ((8,12),(9,1),(10,2),(11,4),(12,6),(13,7),(14,8),(15,9))
  for i in range(tahoe.len() - 1) {
    let (a, b) = (tahoe.at(i), tahoe.at(i + 1))
    place(line(start: (gx(a.at(0)), gy(a.at(1))), end: (gx(b.at(0)), gy(b.at(1))), stroke: (paint: luma(140), thickness: 0.9pt, dash: "dotted")))
  }
  place(dx: gx(9.9), dy: gy(1.2), text(8.5pt, fill: luma(85))[Tahoe → 1])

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
  place(dx: gx(3.78), dy: gy(3.2), text(fill: blue, weight: "bold")[Slow start (×2)])
  place(dx: gx(4.1), dy: gy(8) + 3pt, text(fill: blue, weight: "bold")[Avoidance (+1)])
  place(dx: gx(6.3), dy: 1pt, text(fill: rgb("#b42318"), weight: "bold")[3 dup ACKs → 9])
  place(dx: gx(12.2), dy: 2pt, text(fill: rgb("#b42318"), weight: "bold")[Timeout → 1])
})

*AIMD* means #sl[*Additive Increase Multiplicative Decrease*]. #s[3c-10, 3c-11]
- Additive Increase — #sl[increase sending rate by *1 MSS* every RTT until loss detected].
- Multiplicative Decrease — #sl[cut sending rate *in half* at each loss event]. The slide uses this to describe the sawtooth pattern. For a timeout, use the explicit reset rule above.

#trap[The round plot shows 9 after a drop from 12. In the event table, 9 is the window *on entry* to fast recovery. A new ACK covering the loss brings it to 6. #s[3c-12, 3c-13]]
#vn[Đồ thị theo vòng dùng mô hình giản lược. Nếu đề kể từng ACK, hãy theo bảng sự kiện. Tahoe về 1 MSS khi gặp cả hai kiểu báo mất gói.]#kr[281]

// ============================================================================
// PART II: QUESTIONS AND EXERCISES
#block(sticky:true)[#text(9pt,fill:blue,weight:"bold")[PRACTICE     /     TỰ LÀM TRƯỚC KHI XEM LỜI GIẢI]]
#sec([Questions and worked exercises], [Exam practice], lbl: "pb")

#block(breakable:false)[
== Answer, evidence, rule

Give your answer first. Quote the bytes or events that justify it, then name the rule.
#vn[Viết đáp án trước, tiếp theo là số liệu trong đề, cuối cùng là quy tắc. Hai hoặc ba câu thường đủ cho một ý.]

*Example*   _B sends ACK 250. Bytes 250–279 are missing even though bytes 280–319 have arrived. TCP uses cumulative ACKs, so B still expects byte 250._
]

== 1. TCP, UDP, sockets and checksum #label("ex-udp")

#q[Multiple choice 1.][Two clients connect to one web server on port 80. What distinguishes their TCP connections? \
A. Destination port alone    B. Source IP alone    C. The 4-tuple    D. Seq][*C.* Each connection is identified by the source and destination IP addresses and port numbers. #s[3-11, 3-12]
#vn[Cùng đến cổng 80 vẫn có thể thuộc hai kết nối khác nhau. So cả bốn giá trị.]]

#q[Explain.][Why does a small DNS query commonly use UDP?][UDP avoids the connection setup delay of a new TCP connection. A short query can fit in one datagram. If the reply is lost, the application can retry. #s[3-13, 3-14]
#vn[Gói nhỏ, cần nhanh, mất thì hỏi lại. DNS cũng có thể dùng TCP.]]

#q[Explain.][Why might a live call use UDP?][Live audio is delay-sensitive and can tolerate some loss. Waiting for a missing packet may delay the next words beyond their playback time. #s[3-14]
#vn[Âm thanh tới sau lúc cần phát có thể đã quá muộn để dùng.]]

#q[Checksum.][Use 8-bit words for practice. Add `1101 0101` and `0110 1110`, wrap the carry and compute the checksum. Does a match guarantee error-free delivery?][
  #grid(columns:(1fr,1fr),column-gutter:12pt,
    [1. Add \
     2. Wrap the carry \
     3. Flip the bits],
    [`1 0100 0011` \
     `  0100 0100` \
     *`  1011 1011`*])
  Two opposite bit errors can cancel. A match alone cannot guarantee correct delivery. #s[3-17, 3-18]
  #vn[Đưa bit nhớ 1 về cộng bên phải rồi mới đảo bit. Bài này dùng 8 bit để nhẩm, checksum trên slide dùng 16 bit.]]

== 2. Draw a TCP exchange from the question #label("ex-seq")

#key[For each direction track two values, *NextSeq* and *Expect*.
#vn[Làm nháp hai số cho mỗi bên. Seq là byte tiếp theo mình sẽ gửi nếu gửi dữ liệu mới. ACK là byte đầu tiên mình còn chờ từ bên kia.]]

#tbl(columns:(1.06fr,1.8fr),[*Event*],[*What to write or update*],
  [Start],[Record the first data byte for each host. If the problem gives the SYN sequence number, add one.],
  [Send $L$ new bytes],[Write Seq = NextSeq and ACK = Expect. Increase only the sender’s NextSeq by $L$.],
  [Pure ACK or resend],[A pure ACK consumes no number. A retransmission reuses the original Seq.],
  [In-order arrival],[Move Expect past all consecutive bytes, including any already buffered.],
  [Gap],[Keep Expect at the first missing byte and repeat that ACK. Buffer later bytes if the problem specifies it.])

#vn[Trong các ví dụ bỏ qua bắt tay, mình lấy số đề cho làm byte dữ liệu đầu và giả sử bên nhận giữ gói đến sớm, trừ khi đề nói khác.]

#q[Multiple choice 2.][A sends three 50-byte TCP segments starting at 100, 150 and 200. The middle segment is lost. Which ACK does B send after receiving the third?
  #linebreak() A. 100 #h(1.5em) B. 150 #h(1.5em) C. 200 #h(1.5em) D. 250][*B.* Bytes 100–149 arrived. The gap starts at 150. TCP asks for that byte even though 200–249 arrived. #s[3-41, 3-44]
#vn[Đừng cộng chiều dài gói đến sớm vào ACK khi phía trước vẫn còn thiếu byte.]]

#q[Lecturer’s Exercise 2.#box(width:0pt)[]<ex-e2>][A sends two consecutive TCP segments starting at Seq 90 and Seq 110. \
(a) How many bytes are in the first segment? \
(b) The first is lost and the second reaches B. What ACK does B send?][
*(a)* The first segment carries bytes 90–109.
$ L = 110 - 90 = 20 "bytes" $
*(b)* B sends *ACK 90*. The first missing byte is 90. #s[3-41, 3-44]
#vn[Lấy số đầu gói sau trừ số đầu gói trước. Byte 110 đã thuộc gói sau nên không cộng thêm 1.]]

== Worked example · A gap in the byte stream
A starts at byte 200 and B at 700. B buffers data received out of order. A sends 50 bytes, B replies with 30, then A sends 40 and 60. The 40-byte segment is lost. B sends a pure ACK. A resends the missing data, and B acknowledges it. Draw the six steps.
#footvn[Vẽ A và B thành hai đường dọc, thời gian đi từ trên xuống. Mũi tên xuất phát khi gửi và chạm đường bên kia khi tới. Đánh dấu × nếu gói mất. Ghi Seq, ACK và số byte lên từng mũi tên.]
#footvn[Điền bốn ô đầu trước khi xem lời giải. Mỗi cột theo dõi riêng một bên.]
#table(columns:(1.4fr,1fr,1fr),inset:7pt, stroke:0.5pt+luma(160),
  [*After delivery*],[*A’s next Seq*],[*B’s next Seq*],
  [A’s first 50 bytes],[],[],
  [B’s 30-byte reply],[],[])
#block(breakable:false)[
#cover-line
#sol-box[
  *First two rows*   (250, 700) then (250, 730).
  #seqd(h: 23pt, (
    ("1", "r", [Seq = 200, ACK = 700, 50 bytes], true),
    ("2", "l", [Seq = 700, ACK = 250, 30 bytes], true),
    ("3", "r", [Seq = 250, ACK = 730, 40 bytes (lost)], false),
    ("3", "r", [Seq = 290, ACK = 730, 60 bytes], true),
    ("4", "l", [Seq = 730, ACK = 250, 0 bytes (dup ACK)], true),
    ("5", "r", [Seq = 250, ACK = 730, 40 bytes (timeout resend)], true),
    ("6", "l", [Seq = 730, ACK = 350, 0 bytes], true),
  ))
  - *Step 4.* B has 290–349 but still needs 250–289. A pure ACK uses no sequence number, so B can use 730 again.
  - *Step 5.* One duplicate ACK is insufficient for fast retransmit. A resends after timeout.
  - *Step 6.* The missing bytes complete the stream through 349. B sends ACK 350.
  #vn[B giữ sẵn 290–349. Nhận bù 250–289 là đủ đến 349, vì vậy ACK nhảy thẳng từ 250 lên 350.]
]]

#q[Multiple choice 3.][A has outstanding data. It receives ACK 500 four times in a row, one new ACK followed by three duplicates. What happens? \
A. Send new data only    B. Resend Seq 500    C. Wait for timeout    D. Reset][*B.* The third duplicate ACK triggers fast retransmit of the earliest missing segment. #s[3-45]
#vn[Đếm số lần lặp sau ACK đầu tiên. Bốn ACK giống nhau ở đây mới có ba lần trùng.]]

== 3. Lecturer’s Exercise 3 · Eight steps #label("ex-e3")

*20 marks.* A and B have established a TCP connection. Both begin data at byte 0. Write Seq, ACK and payload size for each transmission.
- *Step 1:* Host A sends Segment 1 (`A1`) with `20 bytes` of data.
- *Step 2:* After receiving `A1`, Host B sends Segment 1 (`B1`) with `10 bytes` of data (starting at B's ISN `0`) and an ACK.
- *Step 3:* After receiving `B1`, Host A sends Segments 2 and 3 (`A2, A3`) simultaneously, `30 bytes` each, with ACKs.
- *Step 4:* After receiving `A2` and `A3`, Host B sends Segments 2 and 3 (`B2, B3`) simultaneously, `20 bytes` each, with ACKs. *Segment `B3` is lost in transit.*
- *Step 5:* After receiving `B2` (`B3` lost), Host A sends Segment 4 (`A4`) with `40 bytes` of data and an ACK.
- *Step 6:* After receiving `A4`, Host B sends Segment 4 (`B4`) with `30 bytes` of data and an ACK.
- *Step 7:* After receiving `B4`, Host A sends Segments 5, 6, and 7 (`A5, A6, A7`) simultaneously, `20 bytes` each, with ACKs.
- *Step 8:* Upon receiving `A5, A6, A7`, Host B transmits a segment *immediately*.
*(a)* Which segment does B send immediately in step 8? Explain. (5 marks) \
*(b)* Draw the eight steps. Label each arrow with Seq, ACK and data size. (15 marks)

#cover-line
#sol-box[
  #block(sticky: true)[*Working assumptions.*#box(width:0pt)[]<answer3> First data byte 0 in each direction. Use the exercise’s simplified repeated-ACK rule. #s[3-45]]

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

  *(a)* B retransmits *B3*, Seq 30, length 20 bytes, ACK 180. A lacks bytes 30–49. Under the slide’s simplified rule, three additional ACKs for the same byte trigger fast retransmit. #s[3-45]
  #vn[A4 mang ACK 30 lần đầu. A5, A6 và A7 mới là ba lần trùng. ACK 180 trong gói gửi lại là cho chiều ngược lại.]
  *Why does B4 start at 50?* B sent bytes 30–49 and has not yet detected the loss.
  #vn[B4 gửi dữ liệu mới nên bắt đầu ở 50. Đến lúc gửi lại B3, B mới dùng lại Seq 30.]
]

== 4. Lecturer’s Exercise 4 · Out-of-order delivery #label("ex-e4")

*20 marks.* First data bytes are 500 at A and 1200 at B. The handshake is omitted.
- *1*   A sends A1 with 100 bytes.
- *2*   B replies with B1, carrying 50 bytes and an ACK for A1.
- *3*   A sends A2 (60 bytes) and A3 (80 bytes) back to back. Both acknowledge B1.
- *4*   A3 reaches B first. B buffers A3 and immediately sends a pure ACK.
- *5*   A2 arrives. B replies with B2, 40 bytes, acknowledging all in-order bytes.
- *6*   A receives B2 and sends A4 with 120 bytes.
- *7*   B receives A4 and sends B3 with 60 bytes and an updated ACK.

*(a)* What ACK number does B send in step 4? (5 marks) \
*(b)* Draw the seven steps. Label each arrow with Seq, ACK and data size. (15 marks)

#block(breakable:false)[
#cover-line
#sol-box[
  *(a) ACK 600.* #box(width:0pt)[]<answer4> A1 delivered bytes 500–599. B buffers A3, but 600–659 are missing. A cumulative ACK names the first missing byte. #s[3-41, 3-44]
  #vn[Nét đậm là A2. Bên A, đọc điểm xuất phát từ trên xuống để thấy A2 gửi trước A3. Bên B, nhìn đầu mũi tên để thấy A3 đến trước A2.]
  *(b)*   Read each label as *Seq / ACK / data size*.

  #seqd-flex(total-rows: 9.2, h: 28pt, xa: 74pt, xb: 342pt, (
    ("Step 1", "r", 0.0, 0.7, [A1: Seq = 500, ACK = 1200, 100 B], true, 0.50, [B gets 500..599]),
    ("Step 2", "l", 0.9, 1.6, [B1: Seq = 1200, ACK = 600, 50 B], true, 0.50, [A gets 1200..1249]),
    ("Step 3", "r", 1.80, 5.20, [*A2* · 600 / 1250 / 60 B], true, 0.23, [A2 arrives]),
    ("",       "r", 3.10, 3.70, [*A3* · 660 / 1250 / 80 B], true, 0.765, [B buffers 660..739]),
    ("Step 4", "l", 4.00, 4.65, [*Pure ACK* · 1250 / *600* / 0 B], true, 0.68, [gap 600..659]),
    ("Step 5", "l", 5.60, 6.30, [B2: Seq = 1250, *ACK = 740*, 40 B], true, 0.50, [now expects 740]),
    ("Step 6", "r", 6.65, 7.35, [A4: Seq = 740, ACK = 1290, 120 B], true, 0.50, [B gets 740..859]),
    ("Step 7", "l", 7.70, 8.40, [B3: Seq = 1290, ACK = 860, 60 B], true, 0.50, [confirms up to 859]),
  ))
  #vn[B đã giữ sẵn 660–739. Khi A2 bù đủ 600–659, B chờ luôn byte 740. ACK thuần ở bước 4 không dùng số thứ tự nên B2 vẫn có Seq 1250.]
  #tbl(columns: (auto, auto, auto, auto, auto, 1fr), [*Step*], [*Pkt*], [*Seq*], [*ACK*], [*Data*], [*Step-by-step check*],
    [1], [`A1`], [`500`], [`1200`], [`100`], [Bytes `500..599` → B expects 600],
    [2], [`B1`], [`1200`], [`600`], [`50`], [Bytes `1200..1249` → `NextSeq_B = 1250`, `A expects 1250`],
    [3], [`A2`], [`600`], [`1250`], [`60`], [Bytes `600..659` sent first, delayed in network],
    [3], [`A3`], [`660`], [`1250`], [`80`], [Bytes `660..739` ($600 + 60 = 660$); arrives at B before `A2`],
    [4], [`ACK`], [`1250`], [*`600`*], [`0`], [Pure ACK ($0$ B) consumes *0* seq numbers → `NextSeq_B` stays `1250`!],
    [5], [`B2`], [`1250`], [*`740`*], [`40`], [`A2` fills `600..659` + buffered `660..739` → `ACK = 740`; `B2` still starts at `1250`],
    [6], [`A4`], [`740`], [`1290`], [`120`], [$1250 + 40 = 1290$; A sends bytes `740..859`],
    [7], [`B3`], [`1290`], [`860`], [`60`], [$740 + 120 = 860$; B sends bytes `1290..1349`])
  #vn[Đọc riêng từng chiều. Seq của các gói dữ liệu mới bên A phải nối nhau theo thứ tự gửi, kể cả khi B nhận sai thứ tự.]
]]

#block(sticky:true)[#heading(level:2)[5. Lecturer’s Exercise 5 · Cumulative ACKs]#label("ex-e5")]
#block(breakable:false)[

*20 marks.* A starts data at 100 and B at 300. B buffers out-of-order data.
- *Step 1:* Host A sends Segment 1 (`A1`) with `40 bytes` of data.
- *Step 2:* Host B acknowledges `A1` by returning Segment 1 (`B1`) with `30 bytes` of data.
- *Step 3:* Host A receives `B1` and transmits a burst of 3 segments (`A2, A3, A4`) carrying `50 bytes`, `50 bytes`, and `100 bytes`.
- *Step 4:* Host B receives all 3 segments and sends *one single cumulative ACK* inside Segment 2 (`B2`), which carries `40 bytes` of B's own data.
- *Step 5:* Host A receives `B2` and sends Segments 5 and 6 (`A5, A6`) simultaneously, `80 bytes` each.
- *Step 6:* *`A5` is lost in transit*, while `A6` arrives at Host B. Host B sends an immediate pure ACK (`0 bytes`).
- *Step 7:* Host A receives B's Step 6 ACK and retransmits `A5` (`80 bytes`).
*(a)* What ACK number does B send in step 6? (5 marks) \
*(b)* Make a seven-step trace showing Seq, ACK and data size for each packet. (15 marks)
]

#cover-line
#sol-box[
  *(a) ACK 340.* B has received 240 contiguous bytes starting at 100. A6 starts at 420 and cannot fill the gap at 340. TCP uses cumulative ACKs. #s[3-41, 3-44]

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

  *After Step 7*, once A5 reaches B, the next ACK is 500.
  #vn[A5 thiếu 340–419, còn A6 đã nằm sẵn trong bộ đệm. Nhận lại A5 thì B có đủ đến 499 và chờ 500.]
]
#trap[If a problem *tells* you that A retransmits, record that action. If it asks whether one duplicate ACK *triggers* fast retransmit, the answer under the lecture rule is no. #s[3-45]]
#footvn[Phân biệt sự kiện đề cho sẵn và điều mình phải suy ra. Câu 5 cho sẵn hành động gửi lại. Câu 3 bắt mình suy ra hành động đó từ các ACK.]

== 6. Opening and closing a connection (Handshake & FIN) #label("ex-hs")

#q[Worked exercise (3-way handshake).][Client chooses `x = 1000` and server chooses `y = 4000`. Write the flag bits, `Seq`, and `ACKnum` of all 3 handshake segments, plus the `Seq` of the client's first 50-byte data segment sent afterward.][
  1. Client $arrow.r$ Server: *`SYN = 1, ACK = 0, Seq = 1000`* ($0$ data bytes; `SYN` consumes seq `1000`). \
  2. Server $arrow.r$ Client: *`SYN = 1, ACK = 1, Seq = 4000, ACKnum = 1001`* ($0$ data bytes; `SYN` consumes seq `4000`). \
  3. Client $arrow.r$ Server: *`SYN = 0, ACK = 1, Seq = 1001, ACKnum = 4001`* #s[3-52]#kr[261]. \
  Step 3 carries no data. The next data segment starts at Seq 1001.
  #vn[SYN dùng một số thứ tự. ACK thuần không dùng thêm số nào. Vì thế ACK cuối và gói dữ liệu đầu có thể cùng Seq 1001.]
  *Try it.* Repeat with $x = 700$ and $y = 9000$.
  #linebreak() #text(9.5pt,fill:luma(85))[Check    SYN 700   →   SYN-ACK 9000, ACK 701   →   Seq 701, ACK 9001.]
]

#q[Explain.][Why use a third handshake message?][An old request may arrive after the client has left. The final ACK confirms that the client received the server’s current reply. #s[3-51, 3-52]
#vn[Gói xin kết nối cũ có thể tới trễ. Bước ba giúp server kiểm tra phía client còn đang tham gia.] ]

#q[Explain.][Why does each side send FIN?][TCP is full duplex. Each FIN closes only one sending direction. The peer may still have data to send. #s[3-53]
#vn[A gửi FIN nghĩa là A đã gửi xong. A vẫn có thể nhận phần B chưa gửi hết.]]

== 7. Timeout and RTT calculations #label("ex-rtt")

#q[Update the timeout.][EstimatedRTT is 100 ms and DevRTT is 10 ms. The new SampleRTT is 120 ms. Use $alpha = 1/8$ and $beta = 1/4$. #s[3-42, 3-43]][
  $ "EstimatedRTT"_"new" &= 7/8 dot 100 + 1/8 dot 120 \
     &= bold(102.5 "ms") \
     "DevRTT"_"new" &= 3/4 dot 10 + 1/4 dot abs(120 - 102.5) \
     &= bold(11.875 "ms") \
     "TimeoutInterval" &= 102.5 + 4 dot 11.875 \
     &= bold(150 "ms") $
  #vn[Tính EstimatedRTT mới trước. Thay 102,5 vào dấu giá trị tuyệt đối rồi mới tính DevRTT. Dùng 100 ở bước này sẽ sai.]
  *Try it.* Start from 80 ms and 8 ms. Use a new SampleRTT of 64 ms. #linebreak()
  #text(9.5pt, fill:luma(80))[Check    EstimatedRTT 78 ms   →   DevRTT 9.5 ms   →   TimeoutInterval 116 ms]
]

#q[Explain.][Why add a safety margin?][An average cannot cover all normal delays. A larger DevRTT gives variable delays more room before a timeout. #s[3-42, 3-43]
#vn[Thời gian chờ quá ngắn khiến bên gửi tưởng gói bị mất dù nó chỉ tới trễ.]]

== 8. Flow control (`rwnd`) vs Congestion control (`cwnd`) #label("ex-flow")

#q[Worked exercise.][At B, `RcvBuffer = 4000`, `LastByteRcvd = 3000` and `LastByteRead = 1000`. A has `cwnd = 1500` with 500 bytes unACKed. All values are in bytes. How many more bytes can A send now?][
  $ "rwnd" &= 4000 - (3000 - 1000) = 2000 "bytes" \
    "Max in-flight" &= min(1500, 2000) = 1500 "bytes" \
    "Can send now" &= 1500 - 500 = bold(1000 "bytes") $
  The network limits this sender because cwnd is smaller.
  #vn[Lấy cửa sổ nhỏ hơn rồi trừ số byte đang chờ ACK. Được giữ tổng cộng 1.500 byte trên đường truyền, nên lúc này chỉ được gửi thêm 1.000 byte.]
  *Try it:* `RcvBuffer = 6000`, `LastByteRcvd = 5200`, `LastByteRead = 1000`, `cwnd = 3000`, unACKed `= 1200`. How much more can A send? \
  #text(9.5pt, fill: luma(90))[*Check*   The receiver limits A to 1800 bytes in flight, leaving 600 bytes for new data.]
]

#q[Slide Homework 1 #s[3c-13].][How are `cwnd` and `rwnd` related?][*Both limit unacknowledged data.* The sender must obey the smaller window.#kr[275]
  $ "LastByteSent" - "LastByteAcked" <= min("cwnd", "rwnd") $
  The receiver advertises rwnd to protect its buffer. The sender adjusts cwnd to avoid overloading the network. #s[3-48, 3c-2]
  #vn[rwnd do bên nhận báo. cwnd do bên gửi tự điều chỉnh. Giới hạn nhỏ hơn có hiệu lực trước.]]

== 9. Congestion control & Slide Homework 2 (`cwnd` graph) #label("ex-cwnd")

#block(breakable:false)[Assume TCP Reno. Justify each answer using the plot. #s[3c-13]
- *(a–b)* Identify the slow start and congestion avoidance intervals.
- *(c–d)* How did the sender detect loss after rounds 16 and 22?
- *(e–g)* Find ssthresh initially and at rounds 18 and 24.#kr[307]]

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
  for (r,n,dx,dy) in ((6,32,-9pt,-13pt),(16,42,-5pt,-13pt),(17,24,-3pt,5pt),(22,29,-6pt,-13pt)) {
    place(dx:px(r)+dx,dy:py(n)+dy,text(8.4pt,fill:blue,weight:"bold",str(n)))
  }
  place(dx: px(8.2), dy: HH + 18pt, text(8.8pt)[Transmission round · cwnd in MSS #s[3c-13]])
})

#cover-line
#sol-box[
  - *(a)* Slow start in rounds 1–6 and 23–26. The window doubles each round.
  - *(b)* Congestion avoidance in rounds 6–16 and 17–22. The window gains 1 MSS per round.
  - *(c)* Three duplicate ACKs after round 16. On this plot the window drops from 42 to 24 MSS.
    $ "cwnd" = 42/2 + 3 = 24 "MSS" $
  - *(d)* Timeout after round 22. The window drops from 29 to 1 MSS.
  - *(e–g)* At 32 MSS growth turns linear. After each loss halve the previous window. At round 18 the threshold is 21 MSS. At round 24 it is 14.5 MSS before rounding.
  #vn[Nhìn điểm ngay sau chỗ rơi. Từ 42 xuống 24 vẫn truyền được nhiều gói. Từ 29 xuống 1 là quay về slow start.]
]

#q[Practice #box(width:0pt)[]<trace> (`cwnd` table trace).][TCP Reno starts at `cwnd = 1 MSS` with `ssthresh = 8 MSS`. Triple duplicate ACKs occur right after round 8, and a timeout occurs right after round 10. Trace `cwnd` for rounds `1–14`.][
  #table(columns: 15, inset: (x: 3.8pt, y: 4.5pt), align: center,
    [*Round*], ..range(1, 15).map(i => [#i]),
    [*cwnd*], ..(1,2,4,8,9,10,11,12,9,10,1,2,4,5).map(i => [#i]))
  $ "Round 8" quad "ssthresh" &= 12/2 = 6 quad quad "cwnd" = 6 + 3 = 9 \
    "Round 10" quad "ssthresh" &= 10/2 = 5 quad quad "cwnd" = 1 $
  #vn[Ở đây dùng quy ước theo vòng. Dừng đà tăng gấp đôi tại ngưỡng 5. Sau ba ACK trùng, dùng giá trị trên đồ thị giản lược, không chèn thêm một ACK mới.]
  *Try it.* Under Tahoe, what would rounds 9 and 10 show? #linebreak()
  #text(9.5pt,fill:luma(80))[Check    Tahoe returns to 1 MSS, then doubles to 2.]
]

== 10. Lecturer's Exercise 1 — Go-Back-N vs Selective Repeat #label("ex-gbn")

*Problem.* A sends packets 0, 1, 2, 3, … using Go-Back-N with `N = 4`. Packet 2 is lost on its first transmission. All other packets and ACKs arrive. Trace the window, ACKs and retransmissions. Compare this with SR on the same loss.

#cover-line
#sol-box[
  #tbl(columns:(1.7fr,1fr,1fr),[*Event · GBN*],[*Feedback*],[*Window at A*],
   [A sends 0–3. Packet 2 is lost.],[B sends ACK 0, 1],[`[0,1,2,3]`],
   [A receives ACK 0 and sends 4.],[ACK 0],[`[1,2,3,4]`],
   [A receives ACK 1 and sends 5.],[ACK 1],[`[2,3,4,5]`],
   [B discards 3, 4 and 5.],[ACK 1 three times],[`[2,3,4,5]`],
   [Timer for 2 expires. A resends 2–5.],[B sends ACK 2–5],[`[2,3,4,5]`],
   [A receives ACK 2, then ACK 3.],[A sends 6, 7],[`[3..6]` → `[4..7]`],
   [A receives ACK 4, then ACK 5.],[A may send 8, 9],[`[5..8]` → `[6..9]`])

  *Selective Repeat* buffers 3–5 and acknowledges them individually. At timeout the sender resends only 2. Once ACK 2 joins the previous ACKs, the sender advances to base 6.
  #vn[Ở ví dụ GBN, B bỏ 3–5 nên A phải gửi lại cả 2–5. Với SR, B đã giữ 3–5 nên chỉ cần bù gói 2.]
]

#q[Explain.][Why can a *Selective Repeat* window of three fail with sequence numbers 0–3?][After receiving 0–2, B accepts 3, 0 and 1. If every ACK is lost, the old 0 looks new. A window of at most two avoids that overlap. #s[3-39]#kr[235]
#vn[Chỉ có bốn số để xoay vòng. Hai cửa sổ, mỗi cửa sổ ba số, chắc chắn dùng chung số cũ.]]

#pagebreak(weak:true)
#practicehead([11. Mixed practice · New data],"new-test",[†   SELF-TEST    /    1])
#footvn[Thử trên giấy, chưa mở trang #pg("new-answer"). Dùng số đầu tiên của mỗi bên làm số của byte dữ liệu đầu. Viết một câu tiếng Anh giải thích cho mỗi kết quả.]

== A    One gap closes in two steps
A starts at byte 830 and B at byte 2400. The connection is open. B buffers out-of-order data. No packets are lost. #s[3-41, 3-44]
+ A sends 70 bytes. B replies with 35 bytes and an ACK.
+ After receiving B’s reply, A sends A2, A3 and A4 in that order. Their lengths are 45, 25 and 30 bytes. All three acknowledge B’s reply.
+ B receives *A4 first*, then *A2*, then *A3*. B sends a pure ACK after each of the first two arrivals. After A3, B sends an ACK with 15 new bytes.
+ A receives all three replies in order and sends one final pure ACK.

*Complete the table.* Why does B’s last ACK advance by more bytes than the size of A3? Mark the order of arrival on your own diagram.
#block(above:6pt,below:6pt)[
 #table(columns:(1.7fr,0.9fr,0.9fr,0.85fr,1.5fr),inset:(x:6pt,y:6pt),align:(left,center,center,center,left),stroke:0.5pt+luma(175),fill:(x,y)=>if y==0 {ice} else if x==0 {mist},
  [*Transmission*],[*Seq*],[*ACK*],[*Bytes*],[*Byte range sent*],
  ..([A1],[B1],[A2],[A3],[A4],[B after A4],[B after A2],[B after A3],[A final ACK]).map(t=>(t,[],[],[],[])).flatten())
]
#footvn[Cột cuối chỉ ghi byte dữ liệu. Khi tính ACK của B, đánh dấu những phần B đã nhận và tìm ô trống đầu tiên.]

== B    The first packet in the window is lost
A sends 10, 11 and 12 with $N=3$. B already has everything through packet 9. Packet 10 is lost. All other packets and ACKs arrive. Use GBN with discard, then SR with buffering. #s[3-35 to 3-38]

For each protocol, list B’s replies to 11 and 12, the packets resent on timeout and A’s window when ACK 10 arrives. Assume the replies for 11 and 12 reach A before timeout. Stop when ACK 10 arrives, before any further replies.

== C    One loss, two different signals
Reno has `cwnd = 18 MSS`. Write the new threshold and follow the window through the third duplicate ACK, one more duplicate ACK and an ACK covering the loss. What if the first loss signal had instead been a timeout? #s[3c-11, 3c-12]

#pagebreak(weak:true)
#practicehead([Mixed practice · Worked answers],"new-answer",[†   SELF-TEST    /    1])
== A    Track each direction separately #s[3-41, 3-44]
#table(columns:(1.5fr,0.8fr,0.8fr,0.8fr,1.65fr),align:(left,center,center,center,left),inset:6pt,stroke:(x,y)=>(bottom:0.5pt+luma(180)),fill:(x,y)=>if y==0 {ice} else if x==2 and y in (6,7,8) {mint},
 [*Transmission*],[*Seq*],[*ACK*],[*Bytes*],[*Byte range sent*],
 [A1],[830],[2400],[70],[830–899],
 [B1],[2400],[900],[35],[2400–2434],
 [A2],[900],[2435],[45],[900–944],
 [A3],[945],[2435],[25],[945–969],
 [A4],[970],[2435],[30],[970–999],
 [B after A4],[2435],[*900*],[0],[—],
 [B after A2],[2435],[*945*],[0],[—],
 [B after A3],[2435],[*1000*],[15],[2435–2449],
 [A final ACK],[1000],[2450],[0],[—])
#block(above:10pt,below:8pt)[
 #grid(columns:(1.1fr,1fr,1fr,1fr,1.1fr),align:center+horizon,stroke:0.5pt+luma(172),inset:6pt,
  fill:(x,y)=>if y==0 {mist} else if x in (1,2,3) {if (y==1 and x < 3) or (y==2 and x==2) {sand} else {mint}},
  [*B receives*],[900–944],[945–969],[970–999],[*B sends*],
  [A4],[Missing],[Missing],[Held],[ACK 900],
  [A2],[Received],[Missing],[Held],[ACK 945],
  [A3],[Received],[Received],[Received],[ACK 1000])
]
#sol-box[*The ACK advances by 55 bytes.* A3 fills 25 missing bytes. B already holds 30 more bytes from A4, so the next missing byte moves from 945 to 1000.
#footvn[A4 đến trước, nằm chờ trong bộ đệm. Hai ACK thuần đều giữ Seq 2435. Chỉ khi B gửi thêm 15 byte thì số tiếp theo mới thành 2450.]]

== B    The oldest gap decides the left edge #s[3-35 to 3-38]
#tbl(columns:(1.3fr,1fr,1fr),[*At the sender*],[*GBN*],[*SR*],
 [ACKs for 11 and 12],[9, 9],[11, 12],
 [Resend on timeout],[10, 11, 12],[10],
 [After ACK 10],[11, 12, 13],[13, 14, 15])
*SR advances to 13* because 11 and 12 are already marked. GBN still needs their ACKs.
#footvn[GBN mới biết đến gói 10. Với SR, A đã đánh dấu 11 và 12 trước đó nên đi thẳng tới 13.]

== C    Apply the events in order #s[3c-12]
#grid(columns:(1fr,1fr,1fr,1fr),column-gutter:5pt,align:center,
 unit([Threshold \ *9 MSS*],bg:mist),unit([3rd duplicate \ *12 MSS*]),unit([4th duplicate \ *13 MSS*]),unit([New ACK \ *9 MSS*],bg:mint))
#v(4pt)
*A timeout would reset cwnd to 1 MSS.* Both cases halve the old window to set the threshold.
#footvn[Ngưỡng mới bằng nửa 18. Lúc phục hồi cộng tạm 3, thêm một ACK trùng cộng 1. Nếu tín hiệu ban đầu là timeout thì ngưỡng vẫn là 9, còn cwnd về 1 MSS.]



#pagebreak(weak:true)
#practicehead([12. Multiple choice · One best answer],"quiz",[†   SELF-TEST    /    2])
#footvn[Khoanh một đáp án cho mỗi câu. Ghi thêm dữ kiện quyết định lựa chọn. Lời giải ở trang #pg("quiz-key").]

#let mc(n,prompt,a,b,c,d) = block(width:100%,breakable:false,above:8pt,below:7pt,stroke:(top:0.45pt+luma(195)),inset:(top:5pt))[
 #grid(columns:(22pt,1fr),align:top,text(fill:blue,weight:"bold")[#n.],[
 #prompt
 #v(1pt)
 #grid(columns:(1fr,1fr,1fr,1fr),column-gutter:5pt,
  [*A*  #a],[*B*  #b],[*C*  #c],[*D*  #d])])]
#mc(1,[Two TCP clients share a source port and connect to the same server IP and port. Which field distinguishes the connections?],[Server IP],[Client IP],[Server port],[Payload size])
#mc(2,[For a 4-bit checksum exercise, add `1011` and `1001`. Wrap the carry and take the one’s complement. What is the checksum?],[`0100`],[`0101`],[`1011`],[`1010`])
#mc(3,[An rdt 2.2 receiver expects packet 1 but gets a valid packet 0. How does it respond?],[ACK 0, discard],[ACK 1, deliver],[NAK, discard],[ACK 0, deliver])
#mc(4,[An rdt 3.0 sender waits for ACK 1. A valid ACK 0 arrives before timeout. What should the sender do now?],[Resend 0],[Resend 1],[Keep waiting],[Stop the timer])
#mc(5,[Transmission takes 2 ms per packet. RTT is 18 ms. With a full window of 4, no loss and negligible ACK transmission time, what is sender utilization?],[10%],[40%],[44%],[80%])
#mc(6,[A Selective Repeat protocol uses sequence numbers 0 through 15. What is the largest safe window in the model used in this chapter?],[4],[7],[8],[15])
#mc(7,[A sends a SYN with Seq 399. The handshake carries no data. A then sends 30 bytes in order. What ACK number covers those bytes?],[430],[429],[431],[400])
#mc(8,[B sends a pure ACK with Seq 710, then a FIN with no data. No other B data is sent. Which ACK number confirms the FIN?],[709],[710],[712],[711])
#mc(9,[A receives a new ACK 840 followed by two more ACKs for 840. No timer has expired. How many more duplicate ACKs trigger the rule on slide 3-45?],[0],[1],[2],[3])
#mc(10,[EstimatedRTT is 80 ms, DevRTT is 4 ms and SampleRTT is 96 ms. With the slide weights and updated estimate, find TimeoutInterval.],[96 ms],[100 ms],[108 ms],[110 ms])
#mc(11,[B’s buffer holds 8000 bytes in total, with 4200 unread. A has cwnd 5000 bytes and 1300 unACKed bytes. How many more bytes may A send?],[2500],[3700],[3800],[5000])
#mc(12,[Reno has cwnd 20 MSS just before a third duplicate ACK. A new ACK then covers the loss. What is cwnd just after this new ACK?],[1 MSS],[13 MSS],[20 MSS],[10 MSS])

#pagebreak(weak:true)
#practicehead([Multiple choice · Answer key],"quiz-key",[†   SELF-TEST    /    2])
#footvn[Đọc lý do rồi quay lại trang ghi bên phải nếu chọn sai. Các ký hiệu trong ngoặc vuông chỉ slide.]
#let reason(n,ans,body,vi,ref) = block(width:100%,breakable:false,above:7pt,below:7pt,inset:(top:6pt),stroke:(top:0.5pt+luma(190)))[
 #grid(columns:(46pt,1fr,37pt),column-gutter:7pt,
  block(inset:(y:6pt,x:3pt),radius:3pt,width:100%,fill:ice,align(center,strong[#n · #ans])),
  [#body #v(2pt) #text(size:10.5pt,fill:blue,vi)],
  align(right,text(size:10pt)[tr. #pg(ref)]))]
#reason(1,[B],[Only the client IP can differ in this *4-tuple*. #s[3-11, 3-12]],[Hai cổng và IP đích trùng nhau. Chỉ còn IP nguồn để phân biệt.],"t1")
#reason(2,[D],[The raw sum is `1 0100`. Adding the carry gives `0101`. Flipping all four bits gives *1010*. #s[3-17, 3-18]],[Bỏ qua bước cộng nhớ sẽ dẫn đến đáp án C.],"cksum")
#reason(3,[A],[Packet 0 was already delivered. The receiver repeats *ACK 0* and continues to wait for 1. #s[3-28, 3-29]],[B xác nhận lại để A ngừng gửi bản sao.],"rdt-twos")
#reason(4,[C],[The ACK names the wrong packet. In rdt 3.0 the timer keeps running. #s[3-31]],[Trong 2.2, A sẽ gửi lại ngay. Bản 3.0 chờ ACK đúng hoặc hết giờ.],"rdtfig")
#reason(5,[B],[Four transmissions occupy 8 ms of a 20 ms cycle. The first ACK releases a slot after that cycle. #s[3-33, 3-34]],[Tử số là 8 ms. Mẫu số là 18 ms cộng thời gian phát một gói.],"t4")
#reason(6,[C],[There are 16 possible numbers. The two windows must fit without overlap. #s[3-39]#kr[235]],[Đếm cả số 0. Một nửa của 16 là 8.],"sr-case")
#reason(7,[A],[SYN consumes 399. Data spans 400–429. The receiver expects byte 430 next. #s[3-41, 3-52]],[Cộng 1 cho SYN rồi mới tính 30 byte dữ liệu.],"gap")
#reason(8,[D],[A pure ACK uses no sequence number. FIN uses 710, so its ACK is 711. #s[3-53] †],[Số 710 vẫn còn nguyên sau ACK thuần. FIN mới dùng số này.],"gap")
#reason(9,[B],[Two repeats have arrived. The third repeat triggers fast retransmit under the slide rule. #s[3-45]],[ACK đầu là mốc. Phải có thêm ba lần lặp cùng giá trị.],"fastfig")
#reason(10,[C],[The new estimate is 82 ms. The 14 ms deviation gives a new DevRTT of 6.5 ms. The margin is 26 ms. #s[3-42, 3-43]],[Thay 82 vào bước tính độ lệch. Dùng 80 sẽ ra 110 ms.],"ex-rtt")
#reason(11,[A],[The receiver has 3800 bytes free. This is below cwnd. The 1300 bytes in flight leave room for 2500 more. #s[3-48]#kr[275]],[Tính chỗ trống trước, chọn giới hạn nhỏ hơn rồi trừ dữ liệu đang chờ ACK.],"ex-flow")
#reason(12,[D],[The threshold is 10 MSS. The new ACK ends recovery, so cwnd drops from 13 to 10 MSS. #s[3c-12]],[Câu hỏi lấy thời điểm sau ACK mới, khi cửa sổ đã về 10.],"plot")

#pagebreak(weak:true)
#block(breakable:false)[
== 13. Fill in the blanks #label("ex-fib")

#vn[Che cột bên phải. Điền đúng từ tiếng Anh rồi đọc lại cả cụm. Nếu còn phân vân, xem số trang slide ghi ở cuối dòng.]

#table(columns: (1fr, 4.4cm), stroke: (x, y) => (bottom: if y == 0 { 1pt } else { 0.5pt + luma(200) }), inset: (x: 6pt, y: 5.4pt),
  table.header([*Slide phrase*], [*Answer*]),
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
]
