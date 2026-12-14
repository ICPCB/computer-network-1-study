# Chapter 3 TCP Congestion Control.pdf

Chữ trích từ PDF, không có hình. PDF: `/Users/icpcb/orca/workspaces/Study/Computer-Network/docs/slides/Chapter 3 TCP Congestion Control.pdf`

## Trang 1

```text
10/13/2026
1
TCP Congestion Control
Dr. Truong Dinh Huy
Outline
 Principles of congestion control
 Causes and costs of congestion
 Approaches for dealing with congestion
 TCP congestion control
 Slow start
 Congestion avoidance
 Fast recovery
```

## Trang 2

```text
10/13/2026
2
Congestion:
 Informally: “too many sources sending too much data too fast for
network to handle”
 Different from flow control.
 Problems:
• long delays (queueing in router buffers)
• packet loss (buffer overflow at routers)
Principles of congestion control
congestion control:
too many senders,
sending too fast
flow control: one sender
too fast for one receiver
Causes/costs of congestion: scenario 1
Idealized scenario:
maximum per-connection
throughput: R/2
Host A
Host B
throughput: lout
large delays as arrival rate
lin approaches capacity
Q: What happens as
arrival rate lin
increases ?
original data: lin
R two flows
 one router, infinite buffers
 input, output link capacity: R infinite shared output link buffers
R no retransmissions needed
R/2
delay
lin
R/2
R/2
lout
lin
throughput:
```

## Trang 3

```text
10/13/2026
3
Causes/costs of congestion: scenario 2
 one router, finite buffers
Host A
Host B
lin : original data
l'in
finite shared output
link buffers
lout
RR
 application-layer input: lin
 application-layer output: lout
 transport-layer input : l’in
Host A
Host B
lin : original data
l'in
finite shared output
link buffers
Causes/costs of congestion: scenario 2a
copy
free buffer space!
Idealization: perfect knowledge
 sender sends only when router buffers available
 l’in = lin
lout
RR
R/2lin
R/2
loutthroughput:
```

## Trang 4

```text
10/13/2026
4
Host A
Host B
lin : original data
l'in: original data, plus
retransmitted data
finite shared output
link buffers
RR
Causes/costs of congestion: scenario 2b
copy
no buffer space!
More realistic: some knowledge
 packets can be lost (dropped at router) due  to
full buffers
 sender knows when packet has been dropped:
only resends if packet known to be lost
Host A
Host B
lin : original data
l'in: original data, plus
retransmitted data
finite shared output
link buffers
RR
Causes/costs of congestion: scenario 2b
free buffer space!
More realistic:
 packets can be lost (dropped at router) due  to
full buffers
 sender knows when packet has been dropped:
only resends if packet known to be lost
when sending at
R/2, some packets
are needed
retransmissions
lin
R/2
loutthroughput:
R/2
“wasted” capacity due
to retransmissions
```

## Trang 5

```text
10/13/2026
5
Host A
Host B
lin : original data
l'in: original data, plus
retransmitted data
finite shared output
link buffers
RR
Causes/costs of congestion: scenario 2c
copy
timeout
Realistic scenario: un-needed duplicates
 packets can be lost, dropped at router due  to
full buffers – requiring retransmissions
 but sender times can time out prematurely,
sending two copies, both of which are delivered
free buffer space!
when sending at
R/2, some packets
are retransmissions,
including needed
and un-needed
duplicates, that are
delivered!
“wasted” capacity due
to un-needed
retransmissions
lin
R/2
loutthroughput:
R/2
Causes/costs of congestion: scenario 2
“costs” of congestion:
 more work (retransmission) for given receiver throughput
 unneeded retransmissions: link carries multiple copies of a packet
• decreasing maximum achievable throughput
Realistic scenario: un-needed duplicates
 packets can be lost, dropped at router due  to
full buffers – requiring retransmissions
 but sender times can time out prematurely,
sending two copies, both of which are delivered when sending at R/2, some packets
are retransmissions,
including needed
and un-needed
duplicates, that are
delivered!
“wasted” capacity due
to un-needed
retransmissions
lin
R/2
loutthroughput:
R/2
```

## Trang 6

```text
10/13/2026
6
Causes/costs of congestion: scenario 3
 four senders
 multi-hop paths
 timeout/retransmit
Q: what happens as lin and lin ’increase ?
A: as red  lin ’increases, all arriving blue pkts at upper
queue are dropped, blue throughput g 0
finite shared
output link buffers
Host A
lout
Host B
Host C
Host D
lin : original data
l'in: original data, plus retransmitted data
R1R2
R3
R4
Causes/costs of congestion: scenario 3
another “cost” of congestion:
 when packet dropped, any upstream transmission capacity and
buffering used for that packet was wasted!
R/2
R/2
lout
lin ’
```

## Trang 7

```text
10/13/2026
7
Causes/costs of congestion: insights
 upstream transmission capacity / buffering
wasted for packets lost downstream
R/2
R/2
lout
lin’
 delay increases as capacity approached
R/2
delay
lin
 un-needed duplicates further decreases
effective throughput
lin
R/2
loutthroughput:
R/2
 loss/retransmission decreases effective
throughput
lin
R/2
loutthroughput:
R/2
 throughput can never exceed capacity
R/2lin
R/2
loutthroughput:
End-end congestion control:
 no explicit feedback from
network
 congestion inferred from
observed loss, delay
 approach taken by TCP
Approaches towards congestion control
datadataACKs ACKs
```

## Trang 8

```text
10/13/2026
8
• TCP ECN, ATM
Approaches towards congestion control
datadataACKs ACKs
explicit congestion info
Network-assisted congestion
control:
 routers provide direct feedback
to sending/receiving hosts with
flows passing through congested
router
 may indicate congestion level or
explicitly set sending rate
TCP Congestion Control
 TCP: Reliable data transfer protocol
 Question:
• How does TCP perceive congestion ?
• How does TCP increase/decrease sending rate ?
• When does TCP increase/decrease sending rate ?
```

## Trang 9

```text
10/13/2026
9
How to perceive congestion ?
• Implicit End-to-End Feedback
• ACK Received
• ACK Not Received
How to increase/decrease Sending Rate ?
 TCP sender limits transmission:
 cwnd is dynamically adjusted in response to observed
network congestion (implementing TCP congestion control)
LastByteSent- LastByteAcked < cwnd
last byte
ACKed
last byte sent
cwnd
sender sequence number space
available but
not used
TCP sending behavior:
 roughly: send cwnd bytes,
wait RTT for ACKS, then
send more bytes
TCP rate ~~ cwnd RTT bytes/secsent, but not- yet ACKed
(“in-flight”)
```

## Trang 10

```text
10/13/2026
10
When does TCP increase/decrease Sending
Rate ?
 Goal
 Fast but not too fast
 How to find good rate just below congestion level ?
 Slow start
 Congestion avoidance: Additive Increase Multiplicative Decrease (AIMD)
 Fast recovery
TCP slow start
 when connection begins,
increase rate exponentially:
• initially cwnd = 1 maximum
segment size (MSS)
• double cwnd every RTT
• done by incrementing cwnd
for every ACK received
Host A Host B
RTT
time
 summary: initial rate is
slow, but ramps up
exponentially fast
```

## Trang 11

```text
10/13/2026
11
TCP: from slow start to congestion avoidance
Q: when should the exponential
increase stop?
A: when cwnd ≥ ssthresh
before timeout.
Implementation:
 variable ssthresh
 on loss event, ssthresh is set to
1/2 of cwnd just before loss event
TCP congestion avoidance: AIMD
 approach: senders can increase sending rate until packet loss
(congestion) occurs, then decrease sending rate on loss event
AIMD sawtooth
behavior: probing
for bandwidth
TCP sender  Sending rate
time
increase sending rate by 1 MSS
every RTT until loss detected
(linear)
Additive Increase
cut sending rate in half at
each loss event
Multiplicative Decrease
```

## Trang 12

```text
10/13/2026
12
Reacting to loss event: fast recovery
 Loss indicated by time out (TCP
Tahoe)
 ssthresh = cwnd/2
 cwnd set to 1 MSS
 Return to slow start
 Loss indicated by 3 duplicate
ACKs (TCP Reno)
 ssthresh = cwnd/2
 cwnd = ssthresh + 3
 Return congestion avoidance
Summary: TCP congestion control
timeout
ssthresh = cwnd/2
cwnd = 1 MSS
dupACKcount = 0
retransmit missing segment
L
cwnd > ssthresh
congestion
avoidance
cwnd = cwnd + MSS    (MSS/cwnd)
dupACKcount = 0
transmit new segment(s), as allowed
new ACK
.
dupACKcount++
duplicate ACK
fast
recovery
cwnd = cwnd + MSS
transmit new segment(s), as allowed
duplicate ACK
ssthresh= cwnd/2
cwnd = ssthresh + 3
retransmit missing segment
dupACKcount == 3
timeout
ssthresh = cwnd/2
cwnd = 1
dupACKcount = 0
retransmit missing segment
ssthresh= cwnd/2
cwnd = ssthresh + 3
retransmit missing segment
dupACKcount == 3cwnd = ssthresh dupACKcount = 0
New ACK
slow
start
timeout
ssthresh = cwnd/2
cwnd = 1 MSS
dupACKcount = 0
retransmit missing segment
cwnd = cwnd+MSS
dupACKcount = 0
transmit new segment(s), as allowed
new ACKdupACKcount++
duplicate ACK
L
cwnd = 1 MSS
ssthresh = 64 KB
dupACKcount = 0
New
ACK!
New
ACK!
New
ACK!
```

## Trang 13

```text
10/13/2026
13
HomeWorks
• 1. What is the relation between cwnd and rwnd?
• 2. Consider the figure. Assuming TCP Reno is the protocol
experiencing the behavior shown above, answer the
following questions. In all cases, you should provide a short
discussion justifying your answer.
• a. Identify the intervals of time when TCP slow start is
operating.
• b. Identify the intervals of time when TCP congestion
avoidance is operating.
• c. After the 16th transmission round, is segment loss
detected by a triple duplicate ACK or by a timeout?
• d. After the 22nd transmission round, is segment loss
detected by a triple duplicate ACK or by a timeout?
```
