#import "style.typ": *
#set document(title: "Computer Network 1 - Chapter 3")
#show: d => doc-style("Chapter 3", d)
#let pg(l) = context str(query(label(l)).first().location().page())

#text(24pt, weight: "bold")[Chapter 3: Transport Layer]

#block(above: 14pt, below: 10pt, {
  let it = (("3.1 Transport services, multiplexing", "t1"), ("3.2 UDP and checksum", "t2"), ("3.3 Reliable data transfer (rdt)", "t3"), ("3.4 Stop-and-wait, pipelining", "t4"), ("3.5 Go-Back-N, Selective Repeat", "t5"), ("3.6 TCP segment structure", "t6"), ("3.7 Sequence numbers and ACKs", "t7"), ("3.8 RTT and timeout", "t8"), ("3.9 TCP reliable transfer", "t9"), ("3.10 Flow control", "t10"), ("3.11 Opening, closing a connection", "t11"), ("3.12 Principles of congestion control", "t12"), ("3.13 TCP congestion control", "t13"), ("Questions and exercises", "pb"))
  for (a, l) in it { block(above: 6pt, below: 6pt, [#a #box(width: 1fr, repeat(text(fill: luma(150))[ .])) #pg(l)]) }
})
#text(9pt, fill: luma(90))[Slide numbers are on the right of each title: 3-44 = Transport Layer PDF, page 44; 3c-12 = TCP Congestion Control PDF, page 12. Definitions use the exact words of the slides, with the keywords in bold. † = not stated in the slides (textbook or explanation).]

#sec([3.1 Transport services and multiplexing], [3-2 to 3-12], lbl: "t1")

#key[Transport layer: #sl[communication between *processes*]

Network layer: #sl[communication between *hosts*]
#vn[Tầng network đưa gói tới đúng máy, tầng transport đưa tới đúng ứng dụng trong máy.]]

Transport protocols #sl[provide *logical communication* between application processes running on different hosts].

- Sender: #sl[breaks application messages into *segments*, passes to network layer]
- Receiver: #sl[*reassembles* segments into messages, passes to application layer]

#tbl(columns: (1.1fr, 1fr, 1fr), [], [*TCP*], [*UDP*],
  [Connection], [Setup first], [Connectionless],
  [Delivery], [Reliable, in order], [Unreliable, unordered],
  [Flow control], [Yes], [No],
  [Congestion control], [Yes], [No],
  [Delay or bandwidth guarantee], [No], [No])

== Multiplexing and demultiplexing

- *Multiplexing* as sender: #sl[handle data from multiple *sockets*, add *transport header* (later used for demultiplexing)]
- *Demultiplexing* as receiver: #sl[use *header info* to deliver received segments to correct *socket*]
- UDP: #sl[demultiplexing using *destination port number* (only)]
- TCP: #sl[demultiplexing using *4-tuple*: source and destination IP addresses, and port numbers]

#vn[Nhờ 4-tuple, web server nhận nhiều khách cùng ở port 80 mà không lẫn dữ liệu.]

#sec([3.2 UDP and checksum], [3-13 to 3-18], lbl: "t2")

#key[UDP: #sl["*no frills*," "*bare bones*" Internet transport protocol]

#sl["*best effort*" service, UDP segments may be: lost, delivered *out-of-order* to app]
#vn[Gửi đi và hy vọng tới nơi. Cần tin cậy thì ứng dụng phải tự lo.]]

Why do we still need UDP?

- #sl[no *connection establishment* (which can add RTT delay)]
- #sl[simple: no *connection state* at sender, receiver]
- #sl[small *header size*]: source port, destination port, length, checksum
- #sl[no *congestion control*], so #sl[UDP can blast away as fast as desired!]

UDP is *connectionless*: #sl[no *handshaking* between UDP sender, receiver]. It is used by streaming multimedia, DNS, SNMP and HTTP/3. HTTP/3 adds reliability and congestion control at the application layer.

== Internet checksum

Goal: #sl[*detect errors* (i.e., flipped bits) in transmitted segment].

+ Split the segment into 16-bit integers and add them.
+ Add any carry from the top bit back to the result (*wraparound*).
+ Flip all the bits (*one's complement*).

#block(breakable: false, above: 12pt, below: 12pt, align(center, {
  set text(font: "Menlo", size: 10pt)
  table(columns: (auto, auto, auto), stroke: none, inset: (x: 6pt, y: 3.5pt), align: (left, right, right),
    text(font: "Arial")[First number], [], [1110 0110 0110 0110],
    text(font: "Arial")[Second number], [+], [1101 0101 0101 0101],
    table.hline(start: 1),
    text(font: "Arial")[Sum], [1], [1011 1011 1011 1011],
    text(font: "Arial")[Wraparound], [+], [1],
    table.hline(start: 1),
    text(font: "Arial")[Result], [], [1011 1011 1011 1100],
    text(font: "Arial")[*Checksum* (flip bits)], [], [*0100 0100 0100 0011*])
}))

#trap[If the checksum does not match, there is an error. If it matches, there may still be an error, because two bit flips can cancel each other.]

#sec([3.3 Reliable data transfer], [3-20 to 3-32], lbl: "t3")

#key[The complexity of a reliable data transfer protocol depends on the #sl[characteristics of *unreliable channel* (*lose, corrupt, reorder* data?)]
#vn[Kênh truyền có thể làm hỏng, làm mất hoặc đảo thứ tự gói.]]

The sender and receiver cannot see each other's state, so they must exchange messages such as ACKs. Each rdt version adds one mechanism to solve a new problem.

#tbl(columns: (auto, 1fr, 1fr), [*Version*], [*Problem*], [*New mechanism*],
 [rdt 1.0], [None: perfect channel], [None],
 [rdt 2.0], [Bit errors in data], [Checksum, ACK, NAK],
 [rdt 2.1], [ACK or NAK is corrupted], [Sequence numbers 0 and 1],
 [rdt 2.2], [Same as 2.1, without NAK], [Duplicate ACK replaces NAK],
 [rdt 3.0], [Packets or ACKs are lost], [Countdown timer])

- *ACKs* (acknowledgements): #sl[receiver explicitly tells sender that pkt *received OK*]
- *NAKs* (negative acknowledgements): #sl[receiver explicitly tells sender that pkt *had errors*]
- rdt 2.1: #sl[sender adds *sequence number* to each pkt], and the #sl[receiver *discards* (doesn’t deliver up) *duplicate* pkt]
- rdt 2.2, NAK-free: #sl[instead of NAK, receiver sends *ACK for last pkt received OK*]
- rdt 3.0: #sl[sender waits "reasonable" amount of time for ACK], using a *countdown timer*

#vn[Timer xử lý mất gói. Sequence number xử lý gói trùng, vì gửi lại có thể tạo ra gói trùng.]

== What can go wrong in rdt 3.0

- *Packet lost:* no ACK comes back, the timer expires, and the sender resends.
- *ACK lost:* the sender also resends. The receiver detects the duplicate, discards it and sends the ACK again.
- *Premature timeout:* the ACK is only late. The sender resends too early, and the receiver discards the duplicate.

The sender cannot tell these three cases apart, so it always does the same thing: resend after the timeout.

#sec([3.4 Stop-and-wait and pipelining], [3-32 to 3-34], lbl: "t4")

#key[*Utilization:* #sl[fraction of time sender *busy sending*]
$ U = (L \/ R) / ("RTT" + L \/ R) $
#vn[L: kích thước gói (bit). R: tốc độ đường truyền (bit/s).]]

*Stop and wait:* #sl[sender sends *one packet*, then *waits* for receiver response]. rdt 3.0 works this way.

*Example.* The link rate is $R = 1 "Gbps"$, the propagation delay is $15 "ms"$ and the packet size is $L = 8000 "bits"$.

$ L / R &= 8000 / 10^9 = 8 times 10^(-6) "s" = 0.008 "ms" \
  "RTT" &= 2 times 15 = 30 "ms" \
  U &= 0.008 / (30 + 0.008) = 0.00027 $

#vn[Sender chỉ bận 0.027% thời gian, còn lại ngồi chờ ACK.]

== Pipelining

*Pipelining:* #sl[sender allows multiple, "*in-flight*", *yet-to-be-acknowledged* packets]. With $N$ packets in flight: †

$ U = (N dot L \/ R) / ("RTT" + L \/ R) , quad U <= 1 $

It has two costs: #sl[range of *sequence numbers* must be increased], and #sl[*buffering* at sender and/or receiver].

#trap[Use the same time unit everywhere, and convert bytes to bits: $1 "byte" = 8 "bits"$.]

#sec([3.5 Go-Back-N and Selective Repeat], [3-35 to 3-39], lbl: "t5")

#key[*Go-Back-N*, timeout(n): #sl[retransmit packet n and *all higher seq \# packets in window*]

*Selective repeat*, timeout: #sl[retransmits *single unACKed packet* associated with timeout]]

Both are pipelining protocols with a sender "window" of size N.

- Go-Back-N uses *cumulative ACK*: #sl[ACK(n): ACKs *all packets up to*, including seq \# n]
- Go-Back-N has a #sl[timer for *oldest in-flight packet*]
- Selective repeat: #sl[receiver *individually ACKs* all correctly received packets] and #sl[*buffers* packets, as needed, for in-order delivery to upper layer]

#tbl(columns: (auto, 1fr, 1fr), [], [*Go-Back-N*], [*Selective Repeat*],
 [ACK(n) means], [All packets up to n arrived (cumulative)], [Only packet n arrived (individual)],
 [Timer], [One, for the oldest unACKed packet], [One for each unACKed packet],
 [Out-of-order packet], [Discarded (or buffered), last in-order packet ACKed again], [Buffered and ACKed],
 [Cost], [Many retransmissions], [More timers and a receiver buffer])

*Example.* $N = 4$ and packet 2 is lost. Packets 3, 4 and 5 arrive.

- *Go-Back-N:* the receiver discards 3, 4, 5 and sends ACK 1 each time. The sender resends 2, 3, 4, 5.
- *Selective Repeat:* the receiver buffers 3, 4, 5 and sends ACK 3, 4, 5. The sender resends only 2.

== Window size in Selective Repeat

$ "window size" <= "number of sequence numbers" / 2 $

This rule answers the question on slide 3-39. † If the window is larger, the receiver cannot tell an old retransmitted packet from a new packet with the same number. With sequence numbers 0 to 3, the window can be at most 2.

#vn[Số thứ tự quay vòng, nên gói 0 cũ có thể bị nhận nhầm thành gói 0 mới.]

#sec([3.6 TCP overview and segment structure], [3-40], lbl: "t6")

#key[TCP: #sl[*reliable, in-order* byte steam: no "*message boundaries*"]
#vn["steam" là lỗi gõ trong slide, đúng phải là "byte stream".]]

- *Point-to-point:* #sl[*one sender, one receiver*]
- *Connection-oriented:* #sl[*handshaking* (exchange of control messages) initializes sender, receiver state before data exchange]
- *Full duplex data:* #sl[*bi-directional* data flow in same connection]
- *Pipelining:* #sl[TCP congestion and flow control set *window size*]
- *Flow controlled:* #sl[sender will not *overwhelm* receiver]
- *MSS:* #sl[*maximum segment size*], the largest amount of application data in one segment †

#tbl(columns: (auto, 1fr), [*Header field*], [*Purpose*],
 [Source and destination port], [Identify the sockets],
 [Sequence number], [First data byte in this segment],
 [Acknowledgement number], [Next byte expected from the other side],
 [ACK bit], [The ACK number is valid],
 [SYN, FIN, RST bits], [Open, close or reset a connection],
 [Receive window], [Bytes the receiver will accept (flow control)],
 [Checksum], [Detect bit errors])

#vn[Một segment vừa chở dữ liệu, vừa chở ACK cho chiều ngược lại.]

#sec([3.7 Sequence numbers and ACKs], [3-41], lbl: "t7")

#key[*Sequence numbers:* #sl[byte stream "number" of *first byte* in segment’s data]

*Acknowledgements:* #sl[seq \# of *next byte expected* from other side]
#vn[TCP đếm theo byte, không đếm theo segment.]]

$ "Seq"_"next" = "Seq"_"previous" + "data size"_"previous" $

A segment without data does not increase Seq. Each side has its own sequence numbers.

#seqd(steps: false, (("", "r", [*Seq 42*, ACK 79, 1 byte], true), ("", "l", [Seq 79, *ACK 43*, 1 byte], true), ("", "r", [Seq 43, *ACK 80*, no data], true)))

#vn[B nhận byte 42 nên chờ byte 43. A nhận byte 79 nên chờ byte 80.]

== ACKs are cumulative

TCP uses *cumulative ACK*: ACK 80 confirms every byte before 80. If a segment in the middle is missing, the ACK stays at the missing byte, even if later segments have arrived. How does the receiver handle *out-of-order segments*? #sl[TCP spec doesn’t say, - up to *implementor*].

#trap[Does data start at the initial sequence number (ISN) or at ISN + 1? If SYN is shown, use ISN + 1. If not, write: _"Assume the first data byte uses the ISN."_]

#sec([3.8 RTT and timeout], [3-42, 3-43], lbl: "t8")

#key[*Timeout interval:* #sl[EstimatedRTT plus "*safety margin*"]
$ "TimeoutInterval" = "EstimatedRTT" + 4 dot "DevRTT" $
#vn[Mạng càng dao động thì DevRTT càng lớn, nên phải chờ lâu hơn.]]

The timeout must be #sl[longer than RTT, but RTT varies].

- #sl[too short: *premature timeout*, unnecessary *retransmissions*]
- #sl[too long: *slow reaction* to segment loss]

*SampleRTT:* #sl[measured time from *segment transmission* until *ACK receipt*], #sl[ignore retransmissions]. *EstimatedRTT* is an #sl[*exponential weighted moving average* (EWMA)]:

$ "EstimatedRTT" = (1 - alpha) dot "EstimatedRTT" + alpha dot "SampleRTT", quad alpha = 1/8 $

*DevRTT:* #sl[EWMA of SampleRTT *deviation* from EstimatedRTT]:

$ "DevRTT" = (1 - beta) dot "DevRTT" + beta dot abs("SampleRTT" - "EstimatedRTT"), quad beta = 1/4 $

#trap[Calculate the new EstimatedRTT first, then use it to calculate DevRTT.]

#sec([3.9 TCP reliable data transfer], [3-43 to 3-45], lbl: "t9")

#key[*TCP fast retransmit:* #sl[if sender receives 3 additional ACKs for same data ("*triple duplicate ACKs*"), resend *unACKed segment with smallest seq \#*]]

TCP resends a segment in two cases: a timeout, or triple duplicate ACKs. The timer is #sl[for *oldest unACKed segment*]. On timeout, the sender must #sl[retransmit segment that caused timeout] and #sl[restart timer].

== When does the receiver send an ACK?

#tbl(columns: (1.25fr, 1fr), [*What arrives*], [*What the receiver does*],
 [In-order segment, everything before it ACKed], [#sl[*delayed ACK*. Wait up to *500ms* for next segment]],
 [In-order segment, one earlier ACK still waiting], [#sl[immediately send single *cumulative ACK*]],
 [Out-of-order segment: a gap], [#sl[immediately send *duplicate ACK*, indicating seq. \# of next expected byte]],
 [Segment that fills the start of the gap], [#sl[*immediate send ACK*]])

== Fast retransmit

Why after three? #sl[Receipt of three duplicate ACKs indicates *3 segments received after a missing segment* – lost segment is likely. So *retransmit*!] The sender does not wait for the timeout.

#seqd((
  ("1", "r", [Seq 92, 8 bytes], true),
  ("2", "r", [Seq 100, 20 bytes (lost)], false),
  ("3", "l", [ACK 100], true),
  ("4", "r", [three more segments arrive], true),
  ("5", "l", [ACK 100, ACK 100, ACK 100], true),
  ("6", "r", [*Seq 100*, 20 bytes (fast retransmit)], true)), h: 26pt)

#trap[Three _duplicate_ ACKs means four equal ACKs in total: one original and three copies.]

If an ACK is lost but a later ACK arrives before the timeout, nothing is resent, because the later ACK also covers the earlier bytes.

#sec([3.10 Flow control], [3-46 to 3-48], lbl: "t10")

#key[*Flow control:* #sl[*receiver controls sender*, so sender won’t *overflow* receiver’s *buffer* by transmitting too much, too fast]
$ "rwnd" = "RcvBuffer" - ("LastByteRcvd" - "LastByteRead") $
#vn[Phần trong ngoặc là dữ liệu đã nhận nhưng ứng dụng chưa đọc. Công thức này lấy từ giáo trình. †]]

The problem is that the #sl[network layer delivers data faster than application layer removes data from *socket buffers*]. TCP solves it in three steps:

- #sl[TCP receiver "*advertises*" *free buffer space* in *rwnd* field in TCP header]
- #sl[sender limits amount of *unACKed* ("*in-flight*") data to received *rwnd*]
- #sl[guarantees *receive buffer* will not overflow]

When rwnd = 0, the sender stops sending normal data. It sends 1-byte probe segments to learn when there is free space again. †

== Flow control and congestion control

#tbl(columns: (auto, 1fr, 1fr), [], [*Flow control*], [*Congestion control*],
 [Protects], [The receiver], [The network],
 [Problem], [One sender is too fast for one receiver], [Too many senders send too fast],
 [Window], [rwnd, advertised by the receiver], [cwnd, calculated by the sender])

The sender must respect both limits:

$ "LastByteSent" - "LastByteAcked" <= min("cwnd", "rwnd") $

#sec([3.11 Opening and closing a connection], [3-49 to 3-53], lbl: "t11")

#key[*TCP 3-way handshake:* SYN, SYNACK, ACK

Both sides #sl[agree to *establish connection*] and #sl[agree on *connection parameters* (e.g., *starting seq \#s*)]
#vn[Hai bên đồng ý kết nối và thống nhất số thứ tự bắt đầu.]]

#seqd((
  ("1", "r", [SYN = 1, Seq = x], true),
  ("2", "l", [SYN = 1, Seq = y, ACK = 1, ACKnum = x + 1], true),
  ("3", "r", [ACK = 1, ACKnum = y + 1 (may carry data)], true)))

Step 2: receiving SYNACK #sl[indicates *server is live*]. Step 3: receiving the ACK #sl[indicates *client is live*].

== Why is a 2-way handshake not enough?

The network has #sl[*variable delays*], #sl[*retransmitted messages*] and #sl[*message reordering*], and one side #sl[can’t "see" other side]. With only two messages, an old connection request can create a *half-open connection* with no client, and the server can accept *duplicate data*.

#vn[Gói xin kết nối cũ tới trễ, server tưởng là khách mới. Bước 3 giúp server chắc chắn client còn đó.]

== Closing

#sl[client, server *each close their side* of connection]:

- #sl[send TCP segment with *FIN bit = 1*]
- #sl[respond to received FIN with *ACK*]
- #sl[on receiving FIN, ACK can be *combined with own FIN*]

#sec([3.12 Principles of congestion control], [3c-2 to 3c-8], lbl: "t12")

#key[*Congestion:* #sl[*too many sources* sending *too much data too fast* for *network* to handle]
#vn[Router như ngã tư: xe tới nhiều hơn xe đi thì phải xếp hàng, hết chỗ thì gói bị bỏ.]]

Congestion shows up as:

- #sl[*long delays* (*queueing* in router buffers)]
- #sl[*packet loss* (*buffer overflow* at routers)]

It also has costs:

- #sl[*throughput* can never exceed *capacity*]
- #sl[*delay increases* as capacity approached]
- #sl[*loss/retransmission* decreases effective throughput]
- #sl[*un-needed duplicates* further decreases effective throughput]
- #sl[*upstream* transmission capacity / buffering *wasted* for packets lost downstream]

There are two approaches to control it.

#tbl(columns: (auto, 1fr, 1fr), [], [*End-to-end*], [*Network-assisted*],
 [Feedback], [#sl[no *explicit feedback* from network]], [#sl[*routers* provide *direct feedback*]],
 [How the sender knows], [#sl[congestion *inferred* from observed *loss, delay*]], [#sl[may indicate *congestion level* or explicitly set *sending rate*]],
 [Example], [TCP], [TCP ECN, ATM])

#sec([3.13 TCP congestion control], [3c-9 to 3c-12], lbl: "t13")

#key[#sl[*cwnd* is *dynamically adjusted* in response to observed network congestion]
$ "TCP rate" approx "cwnd" / "RTT" "bytes/s" $
#vn[Không ai báo cho TCP biết mạng nghẽn. Nó tăng dần để thử, gặp mất gói thì lùi lại.]]

== Three phases

*Slow start:* #sl[when connection begins, increase rate *exponentially*]. Initially cwnd = *1 MSS*, then #sl[*double* cwnd every *RTT*]. #sl[initial rate is *slow*, but ramps up *exponentially fast*].

*Congestion avoidance:* starts #sl[when *cwnd ≥ ssthresh*]. Then #sl[increase sending rate by *1 MSS every RTT* until loss detected] (linear).

*Fast recovery:* after 3 duplicate ACKs, TCP Reno sets cwnd = ssthresh + 3 and returns to congestion avoidance, not to slow start.

== Reaction to loss (TCP Reno)

In both cases, #sl[on loss event, *ssthresh* is set to *1/2 of cwnd* just before loss event]:

$ "ssthresh" = "cwnd" / 2 $

#tbl(columns: (1fr, 1fr, 1fr), [*Loss detected by*], [*New cwnd*], [*Next phase*],
 [3 duplicate ACKs], [ssthresh + 3 MSS], [Fast recovery, then congestion avoidance],
 [Timeout], [1 MSS], [Slow start])

*Why are the reactions different?* † Duplicate ACKs show that later segments still reach the receiver, so the congestion is less serious. With a timeout, no useful ACK came back in time, so the congestion may be serious.

*AIMD* has two parts:

- *Additive Increase:* #sl[increase sending rate by *1 MSS* every RTT until loss detected]
- *Multiplicative Decrease:* #sl[*cut* sending rate *in half* at each loss event]

This gives the #sl[AIMD *sawtooth* behavior: *probing* for bandwidth].

#trap[On a cwnd graph: doubling is slow start, +1 is congestion avoidance, a drop to about half is three duplicate ACKs, and a drop to 1 is a timeout.]

#sec([Questions and exercises], [], lbl: "pb")

== How to write an explanation

+ *Answer:* the number or the term.
+ *Evidence:* the numbers given in the question.
+ *Rule:* the TCP rule that connects them.

*Example.* #emph["The ACK number is 600. Segment 3 starts at byte 660, but B has only received data up to byte 599. TCP uses cumulative ACKs, so B must keep asking for byte 600."]

#vn[Viết đáp án trước, rồi số liệu trong đề, rồi quy tắc. Thường 2–3 câu là đủ ý.]



== TCP, UDP and sockets

#q[Multiple choice.][Two clients connect to the same web server on port 80. How does the server separate their TCP segments?
  #linebreak() A. By destination port only #h(1em) B. By source IP only #h(1em) C. By the 4-tuple #h(1em) D. By sequence number][*C.* Both segments have destination port 80, so the port alone is not enough. A TCP socket is identified by all four values.]

#q[Explain.][Why does DNS use UDP instead of TCP?][A DNS query is small and needs a fast reply. UDP has no handshake, so it saves one RTT before sending the query. If the query is lost, the application can send it again.
#vn[Ý chính: gói nhỏ, cần nhanh, mất thì hỏi lại.]]

#q[Explain.][A live video call can use UDP even though UDP loses packets. Why?][The application is loss tolerant but delay sensitive. A lost packet only causes a small glitch. With TCP, waiting for a retransmission would delay the later data, because TCP must deliver bytes in order.]

== Sequence numbers and ACKs

#q[Multiple choice.][A sends three segments of 50 bytes with Seq = 100, 150 and 200. The second one is lost. Which ACK does B send after receiving the third?
  #linebreak() A. 100 #h(1.5em) B. 150 #h(1.5em) C. 200 #h(1.5em) D. 250][*B.* B has bytes 100–149, so the next byte it needs is 150. ACK 250 would mean that bytes 150–199 also arrived.]

#q[Short answer (lecturer's Exercise 2).][A sends two segments back to back, with Seq = 90 and Seq = 110. (a) How much data is in the first segment? (b) The first is lost and the second arrives. Which ACK does B send?][(a) 110 − 90 = *20 bytes*. The second segment starts right after the first one ends.

(b) *ACK = 90.* Byte 90 is still missing. ACKs are cumulative, so B cannot acknowledge bytes 110 and above yet.]

#q[Explain.][What happens if an ACK is lost, but a later ACK arrives before the timeout?][Nothing has to be retransmitted. For example, if ACK 100 is lost but ACK 120 arrives, ACK 120 already confirms all bytes before 120, because ACKs are cumulative. #s[3-45]]

== Exercise: draw a TCP data exchange

+ Draw two vertical lines, A and B. Write each side's initial Seq.
+ For each arrow write *Seq, ACK, data size*.
+ After each arrow, update the sender's next Seq and the receiver's next expected byte.
+ If a segment is lost, the receiver's ACK stays at the missing byte.
+ When the missing segment arrives, the ACK jumps over all buffered data.

#vn[Làm nháp hai số cho mỗi bên: "Seq kế tiếp của mình" và "byte đang chờ từ bên kia".]

== Worked example: one lost segment

Host A starts at 200, Host B starts at 700. A sends 50 bytes, B replies with 30 bytes. A then sends 40 and 60 bytes. The 40-byte segment is lost.

#seqd(h: 25pt, (
  ("1", "r", [Seq = 200, ACK = 700, 50 bytes], true),
  ("2", "l", [Seq = 700, ACK = 250, 30 bytes], true),
  ("3", "r", [Seq = 250, ACK = 730, 40 bytes (lost)], false),
  ("3", "r", [Seq = 290, ACK = 730, 60 bytes], true),
  ("4", "l", [Seq = 730, ACK = 250, no data], true),
  ("5", "r", [Seq = 250, ACK = 730, 40 bytes (retransmission)], true),
  ("6", "l", [Seq = 730, ACK = 350, no data], true),
))

#q[Explain step 4.][Why is the ACK 250?][Segment 290 arrived, but bytes 250–289 are missing. B immediately sends a duplicate ACK for the next byte it expects, 250.]

#q[Explain step 6.][Why is the ACK 350 and not 290?][B buffered bytes 290–349 in step 4. The retransmission fills the gap 250–289, so B now has everything up to byte 349. The next expected byte is 350.
#vn[Đây là giả định B có buffer gói tới sớm. Đề của thầy (câu 4) cũng ghi B buffer.]]

#q[Explain step 5.][Is this a fast retransmit?][No. A received only one duplicate ACK. Fast retransmit needs three, so A retransmits after a timeout.]

== Loss and retransmission

#q[Explain.][Why does TCP wait for three duplicate ACKs instead of one?][One or two duplicate ACKs can be caused by reordering: a segment is only late, not lost. Three duplicate ACKs mean three later segments have arrived, so the missing segment is probably lost. †
#vn[Gửi lại quá sớm thì phí băng thông vì gói có thể chỉ tới trễ.]]

#q[Explain.][Why is fast retransmit useful?][The timeout interval is often long. Three duplicate ACKs show the loss earlier, so the sender can repair it sooner and reduce delay.]

#q[Multiple choice.][A receives ACK 500, ACK 500, ACK 500, ACK 500. What does A do?
  #linebreak() A. Sends new data only #linebreak() B. Resends the segment with Seq = 500 #linebreak() C. Closes the connection #linebreak() D. Waits for the timeout][*B.* The first ACK is normal and the next three are duplicates. That triggers a fast retransmit of the segment starting at byte 500.]

== Lecturer's Exercise 3

Both hosts start at 0. Data starts at the initial sequence number.

#seqd(h: 28pt, (
  ("1", "r", [A1: Seq = 0, ACK = 0, 20 bytes], true),
  ("2", "l", [B1: Seq = 0, ACK = 20, 10 bytes], true),
  ("3", "r", [A2: Seq = 20, ACK = 10, 30 bytes], true),
  ("3", "r", [A3: Seq = 50, ACK = 10, 30 bytes], true),
  ("4", "l", [B2: Seq = 10, ACK = 80, 20 bytes], true),
  ("4", "l", [B3: Seq = 30, ACK = 80, 20 bytes (lost)], false),
  ("5", "r", [A4: Seq = 80, ACK = 30, 40 bytes], true),
  ("6", "l", [B4: Seq = 50, ACK = 120, 30 bytes], true),
  ("7", "r", [A5: Seq = 120, ACK = 30, 20 bytes], true),
  ("7", "r", [A6: Seq = 140, ACK = 30, 20 bytes], true),
  ("7", "r", [A7: Seq = 160, ACK = 30, 20 bytes], true),
  ("8", "l", [B3 again: Seq = 30, ACK = 180, 20 bytes], true),
))

#q[Question (a).][Which segment does Host B send immediately in step 8?][*Segment 3 (Seq = 30, 20 bytes).* A never received bytes 30–49, so segments A5, A6 and A7 all repeat ACK = 30. These are three duplicate ACKs after the first ACK = 30 in A4. B therefore performs a fast retransmit without waiting for the timeout.
#vn[A4 mang ACK 30 lần đầu, chưa tính là trùng. A5, A6, A7 mới là 3 lần trùng.]]

#q[Why is B4's Seq 50 and not 30?][][B has already sent bytes 30–49 in segment B3. B does not know yet that B3 was lost, so it continues with the next new byte, 50.]

== Opening and closing a connection

#q[Exercise.][The client chooses x = 1000 and the server chooses y = 4000. Write the three segments.][(1) SYN, Seq = 1000. #h(0.8em) (2) SYN-ACK, Seq = 4000, ACKnum = 1001. #h(0.8em) (3) ACK, Seq = 1001, ACKnum = 4001.]

#q[Explain.][Why is a 2-way handshake not enough?][The server would open a connection as soon as it receives a request. If that request is an old, delayed copy and the client has already left, the server keeps a half-open connection with no client. It could also accept duplicate data. The third message proves that the client is still there. #s[3-51]
#vn[Bước 3 giúp server biết client còn sống, không phải gói cũ đi lạc.]]

#q[Explain.][Why must both sides send a FIN?][TCP is full duplex: data flows in both directions. One FIN only says "I have no more data to send". The other side may still have data, so it closes its direction with its own FIN.]

== Lecturer's Exercise 4: segments arrive out of order

A starts at 500, B starts at 1200. A3 arrives before A2.

#tbl(columns: (auto, auto, auto, auto, auto, 1fr), [*Step*], [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why*],
 [1],[A1],[500],[1200],[100],[First data from A],
 [2],[B1],[1200],[600],[50],[500 + 100 = 600],
 [3],[A2],[600],[1250],[60],[Arrives late],
 [3],[A3],[660],[1250],[80],[Arrives first],
 [4],[B (ACK only)],[1250],[*600*],[0],[Byte 600 is missing],
 [5],[B2],[1250],[740],[40],[A2 fills the gap: 660 + 80 = 740],
 [6],[A4],[740],[1290],[120],[1250 + 40 = 1290],
 [7],[B3],[1290],[860],[60],[740 + 120 = 860])

#q[Question (a).][What ACK does B send in step 4?][*ACK = 600.* A3 starts at byte 660, but B is still waiting for byte 600. B buffers A3 and immediately sends a duplicate ACK for 600.]

== Lecturer's Exercise 5: cumulative ACK and a lost segment

A starts at 100, B starts at 300. A5 is lost.

#tbl(columns: (auto, auto, auto, auto, auto, 1fr), [*Step*], [*Segment*], [*Seq*], [*ACK*], [*Data*], [*Why*],
 [1],[A1],[100],[300],[40],[First data from A],
 [2],[B1],[300],[140],[30],[100 + 40 = 140],
 [3],[A2],[140],[330],[50],[Burst of three],
 [3],[A3],[190],[330],[50],[],
 [3],[A4],[240],[330],[100],[],
 [4],[B2],[330],[340],[40],[One ACK covers all three],
 [5],[A5 (lost)],[340],[370],[80],[],
 [5],[A6],[420],[370],[80],[],
 [6],[B (ACK only)],[370],[*340*],[0],[Byte 340 is missing],
 [7],[A5 again],[340],[370],[80],[Same Seq as before])

#q[Question (a).][What ACK does B send in step 6?][*ACK = 340.* B received bytes 420–499, but bytes 340–419 are missing. ACKs are cumulative, so B asks again for byte 340. After step 7 arrives, B's next ACK is 500 if it buffered A6.]

== Timeout and RTT

#q[Exercise.][EstimatedRTT = 100 ms, DevRTT = 10 ms. A new SampleRTT is 120 ms. Find the new TimeoutInterval.][
$ "EstimatedRTT" &= 7/8 dot 100 + 1/8 dot 120 = 102.5 "ms" \
  "DevRTT" &= 3/4 dot 10 + 1/4 dot abs(120 - 102.5) = 11.875 "ms" \
  "TimeoutInterval" &= 102.5 + 4 dot 11.875 = 150 "ms" $
#vn[Tính EstimatedRTT mới trước rồi dùng nó cho DevRTT, đúng thứ tự trong slide. Ghi đủ từng bước để thầy thấy cách làm.]]

#q[Explain.][Why does TCP add 4 × DevRTT instead of using EstimatedRTT as the timeout?][EstimatedRTT is only an average, so many normal RTTs are longer than it. Without a safety margin, TCP would often time out too early. When the RTT varies more, DevRTT grows and the margin becomes larger.]

#q[Explain.][Why does TCP ignore retransmitted segments when measuring SampleRTT?][If a segment was sent twice, the sender cannot tell which copy the ACK belongs to. The measured RTT could be wrong. †]

== Flow control

#q[Exercise.][RcvBuffer = 4000 bytes, LastByteRcvd = 3000, LastByteRead = 1000. The sender has cwnd = 1500 bytes and 500 unACKed bytes. How much more can it send now?][
$ "rwnd" &= 4000 - (3000 - 1000) = 2000 "bytes" \
  "limit" &= min(1500, 2000) = 1500 "bytes" \
  "can send" &= 1500 - 500 = 1000 "bytes" $
It can send *1000 more bytes*. Here cwnd is the smaller window, so the network is the limit, not the receiver.]

#q[Explain (slide homework 1).][What is the relation between cwnd and rwnd?][Both limit how much unACKed data the sender can have in flight. The sender uses the smaller one: $ "LastByteSent" - "LastByteAcked" <= min("cwnd", "rwnd") $ rwnd protects the receiver's buffer, and cwnd protects the network.]

#q[Explain.][The receiving application stops reading data. What happens to rwnd and the sender?][The buffer fills up, so rwnd decreases and can reach 0. The sender must then stop sending normal data. It still sends 1-byte probe segments, so it can learn when rwnd becomes larger than 0. †]

== Congestion control

#q[Explain.][Why does TCP react more strongly to a timeout than to three duplicate ACKs?][Duplicate ACKs show that later segments still reach the receiver, so the network is still delivering some data. With a timeout, no useful ACK came back in time, which suggests more serious congestion. So TCP sets cwnd to 1 MSS after a timeout, but only to about half after three duplicate ACKs.]

#q[Compare.][cwnd = 16 MSS when a loss happens. Give ssthresh and cwnd for both types of loss.][In both cases:
$ "ssthresh" = 16 / 2 = 8 "MSS" $
After three duplicate ACKs, $"cwnd" = 8 + 3 = 11 "MSS"$. After a timeout, $"cwnd" = 1 "MSS"$.]

#q[Explain.][What is AIMD?][Additive Increase, Multiplicative Decrease. TCP adds 1 MSS per RTT while there is no loss, and cuts cwnd in half when three duplicate ACKs show a loss. It searches for free bandwidth slowly and backs off quickly.]

== Slide homework 2: read a cwnd graph (TCP Reno) #s[3c-13]

#let pts = ((1,1),(2,2),(3,4),(4,8),(5,16),(6,32),(7,33),(8,34),(9,35),(10,36),(11,37),(12,38),(13,39),(14,40),(15,41),(16,42),(17,24),(18,25),(19,26),(20,27),(21,28),(22,29),(23,1),(24,2),(25,4),(26,8))
#let W = 400pt
#let HH = 145pt
#let px(r) = 34pt + (r / 26) * (W - 40pt)
#let py(c) = HH - (c / 45) * (HH - 8pt)
#block(width: W, height: HH + 34pt, breakable: false, {
  for c in (0, 10, 20, 30, 40) { place(line(start: (px(0), py(c)), end: (px(26), py(c)), stroke: 0.4pt + luma(200))); place(dx: 14pt, dy: py(c) - 4pt, text(8.5pt, str(c))) }
  for r in (1, 6, 10, 16, 17, 22, 23, 26) { place(dx: px(r) - 4pt - (if r in (16, 22) { 3pt } else { 0pt }) + (if r in (17, 23) { 2pt } else { 0pt }), dy: HH + 5pt, text(8.5pt, str(r))) }
  for i in range(pts.len() - 1) { let (a, b) = (pts.at(i), pts.at(i + 1)); place(line(start: (px(a.at(0)), py(a.at(1))), end: (px(b.at(0)), py(b.at(1))), stroke: 1.1pt)) }
  for p in pts { place(dx: px(p.at(0)) - 1.8pt, dy: py(p.at(1)) - 1.8pt, circle(radius: 1.8pt, fill: black)) }
  place(dx: px(9), dy: HH + 20pt, text(9pt)[Transmission round (y: cwnd in MSS)])
})

*a. Slow start: rounds 1–6 and 23–26.* cwnd doubles each round: 1, 2, 4, 8, 16, 32 and then 1, 2, 4, 8.

*b. Congestion avoidance: rounds 6–16 and 17–22.* cwnd increases by 1 MSS each round.

*c. After round 16: three duplicate ACKs.* cwnd falls from 42 to 24, not to 1:
$ 42 / 2 + 3 = 24 $

*d. After round 22: timeout.* cwnd falls to 1 MSS and slow start begins again.

#q[Practice.][ssthresh = 8 MSS and cwnd starts at 1 MSS. Three duplicate ACKs arrive after round 8, and a timeout occurs after round 10. Find cwnd for rounds 1–14.][
#table(columns: 15, inset: (x: 4pt, y: 5pt), align: center, [*Round*], ..range(1, 15).map(i => [#i]), [*cwnd*], ..(1,2,4,8,9,10,11,12,9,10,1,2,4,5).map(i => [#i]))
$ "After round 8:" quad "ssthresh" &= 12 / 2 = 6, quad "cwnd" = 6 + 3 = 9 \
  "After round 10:" quad "ssthresh" &= 10 / 2 = 5, quad "cwnd" = 1 $
In round 14, doubling would give 8, but cwnd stops at ssthresh = 5 and congestion avoidance begins.]

== Lecturer's Exercise 1: Go-Back-N, N = 4, packet 2 is lost

#tbl(columns: (1fr, auto), [*Event*], [*Sender window after it*],
 [Send 0, 1, 2 (lost), 3], [0 1 2 3],
 [Receive ACK 0, send 4], [1 2 3 4],
 [Receive ACK 1, send 5], [2 3 4 5],
 [Receiver gets 3, 4, 5: discards them and sends ACK 1 each time], [2 3 4 5],
 [Timeout for packet 2: resend 2, 3, 4, 5], [2 3 4 5],
 [Receive ACK 2, send 6], [3 4 5 6],
 [Receive ACK 3, send 7], [4 5 6 7])

#q[Explain.][Why does Go-Back-N resend packets 3, 4 and 5 although they arrived?][The receiver discarded them because packet 2 was missing, and it only accepts packets in order. With Selective Repeat, the receiver would buffer them, so the sender would resend only packet 2.]

#q[Compare.][When is Selective Repeat better?][When the window is large and packets are often lost. Go-Back-N may resend many packets for one loss. The cost of Selective Repeat is more complexity: a timer per packet and a receiver buffer.]

#q[Explain.][Sequence numbers are 0–3 and the window size is 3. What can go wrong in Selective Repeat?][If all ACKs are lost, the sender resends old packet 0, but the receiver is already waiting for a new packet 0 and accepts the old one as new data. To avoid this, the window size must be at most half of the sequence number space, here 2. #s[3-39]]

== Fill in the blanks

The sentences use the words of the slides.

#vn[Che cột phải để tự kiểm tra. Đáp án là đúng keyword của thầy.]

#table(columns: (1fr, 4.4cm), stroke: (x, y) => (bottom: if y == 0 { 1pt } else { 0.5pt + luma(200) }), inset: (x: 6pt, y: 6pt), [*Sentence*], [*Answer*],
 [Transport protocols provide \_\_\_\_ between application processes running on different hosts], [logical communication],
 [sender: breaks application messages into \_\_\_\_, passes to network layer], [segments],
 [UDP: demultiplexing using \_\_\_\_ (only)], [destination port number],
 [TCP: demultiplexing using \_\_\_\_: source and destination IP addresses, and port numbers], [4-tuple],
 [no \_\_\_\_ between UDP sender, receiver], [handshaking],
 [detect errors (i.e., \_\_\_\_) in transmitted segment], [flipped bits],
 [sender sends one packet, then \_\_\_\_ for receiver response], [waits],
 [pipelining: sender allows multiple, "\_\_\_\_", yet-to-be-acknowledged packets], [in-flight],
 [\_\_\_\_ ACK: ACK(n): ACKs all packets up to, including seq \# n], [cumulative],
 [receiver \_\_\_\_ ACKs all correctly received packets], [individually],
 [\_\_\_\_: bi-directional data flow in same connection], [full duplex data],
 [byte stream "number" of \_\_\_\_ in segment’s data], [first byte],
 [seq \# of \_\_\_\_ expected from other side], [next byte],
 [EstimatedRTT plus "\_\_\_\_"], [safety margin],
 [too short: \_\_\_\_, unnecessary retransmissions], [premature timeout],
 [resend unACKed segment with \_\_\_\_ seq \#], [smallest],
 [TCP receiver "\_\_\_\_" free buffer space in rwnd field in TCP header], [advertises],
 [sender limits amount of unACKed ("in-flight") data to received \_\_\_\_], [rwnd],
 [on receiving FIN, ACK can be \_\_\_\_ with own FIN], [combined],
 [long delays (\_\_\_\_ in router buffers)], [queueing],
 [packet loss (\_\_\_\_ at routers)], [buffer overflow],
 [congestion \_\_\_\_ from observed loss, delay], [inferred],
 [when connection begins, increase rate \_\_\_\_], [exponentially],
 [on loss event, ssthresh is set to \_\_\_\_ of cwnd just before loss event], [1/2],
 [\_\_\_\_ Decrease: cut sending rate in half at each loss event], [Multiplicative])
