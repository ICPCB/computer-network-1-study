# Chapter 4 IP addressing.pdf

Chữ trích từ PDF, không có hình. PDF: `/Users/icpcb/orca/workspaces/Study/Computer-Network/docs/slides/Chapter 4 IP addressing.pdf`

## Trang 1

```text
1
IP Addressing
IP Addresses
• Structure of an IP address
• Classful IP addresses
• Limitations and problems with classful IP addresses
• Subnetting
• CIDR
• IP planning
```

## Trang 2

```text
2
IP Addresses
Application dataTCP HeaderEthernet Header Ethernet Trailer
Ethernet frame
IP Header
version
(4 bits)
header
length
Type of Service/TOS
(8 bits)
Total Length (in bytes)
(16 bits)
Identification (16 bits) flags (3 bits) Fragment Offset (13 bits)
Source IP address (32 bits)
Destination IP address (32 bits)
TTL Time-to-Live
(8 bits)
Protocol
(8 bits) Header Checksum (16 bits)
 32 bits
IP Addresses
Application dataTCP HeaderEthernet Header Ethernet Trailer
Ethernet frame
IP Header
0x4 0x5 0x00 4410
9d08 0102 00000000000002
128.143.137.144
128.143.71.21
12810 0x06 8bff
 32 bits
```

## Trang 3

```text
3
Dotted Decimal Notation
• IP addresses are written in a so-called dotted decimal
notation
• Each byte is identified by a decimal number in the range
[0..255]:
• Example:
1000111110000000 10001001 10010000
1st Byte
= 128
2nd Byte
= 143
3rd Byte
= 137
4th Byte
= 144
128.143.137.144
• The network prefix identifies a network and the host number
identifies a specific host (actually, interface on the network).
• Network prefix = Network part
• How do we know how long the network prefix is?
– Before 1993: The network prefix is implicitly defined (see
class-based addressing)
– After 1993: The network prefix is indicated by a netmask
(or subnetmask).
Network prefix and Host number
network prefix host number
```

## Trang 4

```text
4
IP Addresses and networks
Internet
mobile network
home network
enterprise
network
national or global ISP
local or
regional
ISP
datacenter
network
content
provider
network
 IP address is 32-bit identifier
for each host or router interface
 interface: connection
between host/router and
physical link
• routers typically have multiple
interfaces
• host typically has one or two
interfaces (e.g., wired Ethernet,
wireless 802.11)
 IP addresses of hosts which are
the same network should have the
same network prefix (network part)
• Example:
• Network prefix is: 128.143.0.0
• Host number is: 137.144
• How do we know the network address of a given IP
address?
Example
128.143 137.144
```

## Trang 5

```text
5
The old way: Classful IP Adresses
• When Internet addresses were standardized (early 1980s),
the Internet address space was divided up into classes:
– Class A: Network prefix is 8 bits long
– Class B: Network prefix is 16 bits long
– Class C: Network prefix is 24 bits long
• Each IP address contained a key which identifies the class:
– Class A: IP address starts with “0”
– Class B: IP address starts with “10”
– Class C: IP address starts with “110”
The old way: Internet Address Classes
Class C network id host11 0
Network Prefix
24 bits
Host Number
8 bits
bit # 0 1 23 242 313
Class B 1 network id host
bit # 0 1 15 162
Network Prefix
16 bits
Host Number
16 bits
0
31
Class A 0
Network Prefix
8 bits
bit # 0 1 7 8
Host Number
24 bits
31
```

## Trang 6

```text
6
Class D multicast group id11 1
bit # 0 1 2 313
0
4
Class E (reserved for future use)11 1
bit # 0 1 2 313
1
4
0
5
The old way: Internet Address Classes
IP Address Classes Exercise
Address Class Network Host
10.2.1.1
128.63.2.100
201.222.5.64
192.6.141.2
130.113.64.16
256.241.201.10
```

## Trang 7

```text
7
IP Address Classes Exercise Answers
Address Class Network Host
10.2.1.1
128.63.2.100
201.222.5.64
192.6.141.2
130.113.64.16
256.241.201.10
A
B
C
C
B
Nonexistent
10.0.0.0
128.63.0.0
201.222.5.0
192.6.141.0
130.113.0.0
2.1.1
2.100
64
2
64.16
11111111
Determining Available Host Addresses
172     16   0           0
10101100 00010000 00000000 00000000
16
15
14
13
12
11
10
9
8
7
6
5
4
3
2
1
Network Host
00000000 00000001
11111111 11111111
11111111 11111110
...
...
00000000 00000011
11111101
1
2
3
65534
65535
65536
-
...
2
65534
N
2N-2 = 216-2 = 65534
• The first address is
network address
• The last address is
network broadcast
```

## Trang 8

```text
8
Special IP Addresses
1. IP address of a network
– Host number is set to all zeros, e.g., 128.143.0.0
2. Broadcast address
– Host number is all ones, e.g., 128.143.255.255
– Broadcast goes to all hosts on the network
– Often ignored due to security concerns
The old way: Internet Address Classes
Class A
– 27 network, each network supports 224-2 devices
– Class A addresses are intended for huge networks and
companies
• Class B
– 214 networks, each network supports 216-2 devices
– Class B addresses are intended for medium networks and
companies
• Class C
– 221 networks, each network supports 28-2 devices
– Class C addresses are intended for small networks and
companies
```

## Trang 9

```text
9
Exercises
1. Given the address 23.56.7.91, find the beginning address
(network address) and broadcast address of this network.
2. Given the address 201.180.56.5, find the beginning
address (network address) and broadcast address of this
network.
3. Given the address 132.6.17.85, find the beginning address
(network address) and broadcast address of this network
Problems with Classful IP Addresses
• The original classful address scheme had a number
of problems
Problem 1. Too few network addresses for large
networks
– Class A and Class B addresses are gone
Problem 2. Two-layer hierarchy is not appropriate
for large networks with Class A and Class B
addresses.
– Fix #1: Subnetting
```

## Trang 10

```text
10
Problems with Classful IP Addresses
Problem 3. Inflexible. Assume a company requires 2,000
addresses
– Class A and B addresses are overkill
– Class C address is insufficient (requires 8 Class C
addresses)
– Fix #2: Classless Interdomain Routing (CIDR)
Problems with Classful IP Addresses
Problem 4: Exploding Routing Tables: Routing on the
backbone Internet needs to have an entry for each network
address. In 1993, the size of the routing tables started to
outgrow the capacity of routers.
– Fix #2: Classless Interdomain Routing (CIDR)
```

## Trang 11

```text
11
Subnetting
Subnetting
• Problem: Organizations
have multiple networks
which are independently
managed
– Solution 1: Allocate one or
more Class C address for
each network
• Difficult to manage
– Solution 2: Add another
level of hierarchy to the
IP addressing structure
University NetworkUniversity Network
Medical
School
Library
Engineering
School
Basic Idea of Subnetting
• Split the host number portion of an IP address into a
subnet number and a (smaller) host number.
• Result is a 3-layer hierarchy
• Then:
• Subnets can be freely assigned within the organization
• Internally, subnets are treated as separate networks
• Subnet structure is not visible outside the organization
network prefix host number
subnet numbernetwork prefix host number
extended network prefix
```

## Trang 12

```text
12
• Routers and hosts use an extended network prefix (subnet
mask) to identify the start of the host numbers
* There are different ways of subnetting. Commonly used netmasks for university
networks with /16 prefix (Class B) are 255.255.255.0 and 255.255.0.0
Class B network host
16 bits
with
subnetting
host
Subnet
mask
(255.255.255.0)
network subnet
Network Prefix (16 bits)
1
1111111111111111111111100000000
0
10
Extended Network Prefix (24 bits)
Subnet Masks
• Network 172.16.0.0
172.16.0.0
Addressing without Subnets
172.16.0.1 172.16.0.2 172.16.0.3
…...
172.16.255.253 172.16.255.254
Network has flat address space
```

## Trang 13

```text
13
• Network 172.16.0.0
Addressing with Subnets
172.16.1.0 172.16.2.0
172.16.3.0
172.16.4.0
Two
subnets are
connected
through a
router
Example: Subnet and subnet mask
• 172.16.0.0 (255.255.0.0): IP address of this network
Subnet 1:
• 172.16.1.0 (255.255.255.0): IP address of a subnet
• 172.16.1.1: IP address of a host inside this subnet
• 172.16.1.255: Broadcast address of this subnet
• How about other subnets?
```

## Trang 14

```text
14
Advantages of Subnetting
• With subnetting, IP addresses use a 3-layer hierarchy:
» Network
» Subnet
» Host
• Improves efficiency of IP addresses by not consuming an
entire Class B or Class C address for each physical network/
• Reduces router complexity. Since external routers do not
know about subnetting, the complexity of routing tables at
external routers is reduced.
• Note: Length of the subnet mask need not be identical at all
subnetworks.
CIDR - Classless Interdomain Routing
• Goals:
– Restructure IP address assignments to increase efficiency
– Hierarchical routing aggregation to minimize route table
entries
• CIDR (Classless Interdomain routing) abandons the notion of
classes:
Key Concept: The length of the network id (prefix) in the IP
addresses is kept arbitrary
- Address format: a.b.c.d/x, where x is # bits in subnet
portion of address
• Consequence: Routers advertise the IP address and the
length of the prefix
```

## Trang 15

```text
15
CIDR Example
• CIDR notation of a network address:
192.0.2.0/18
"18" says that the first 18 bits are the network part of the
address (and 14 bits are available for specific host addresses)
• CIDR notation can replace the use of subnetmasks (but is
more general)
– IP address 128.143.137.144 and subnetmask 255.255.255.0
becomes 128.143.137.144/24.
• Existing classful addresses are converted to CIDR addresses:
Class A: 10.123.15.9 -> 10.123.15.9/8
Class B: 128.143.137.144 -> 128.143.137.144/16
Class C: 192.168.5.10 -> 192.168.5.10/24
CIDR:  Prefix Size vs. Network Size
CIDR Block Prefix                # of Host Addresses
/27 32 hosts
/26 64 hosts
/25 128 hosts
/24 256 hosts
/23 512 hosts
/22 1,024 hosts
/21 2,048 hosts
/20 4,096 hosts
/19 8,192 hosts
/18 16,384 hosts
/17 32,768 hosts
/16 65,536 hosts
/15 131,072 hosts
/14 262,144 hosts
/13 524,288 hosts
```

## Trang 16

```text
16
CIDR and Address assignments
• Backbone ISPs obtain large block of IP addresses space and
then reallocate portions of their address blocks to their
customers.
Example:
• Assume that an ISP owns the address block 206.0.64.0/18, which
represents 16,384 (214) IP addresses
• Suppose a client requires 800 host addresses
• With classful addresses: need to assign a class B address (and
waste ~64,700 addresses)  or four individual Class Cs (and introducing 4
new routes into the global Internet routing tables)
• With CIDR: Assign a /22 block, e.g., 206.0.68.0/22, and allocated a
block of 1,024 (210) IP addresses.
Decimal Equivalents of Bit Patterns
1 0 0 0 0 0 0 0 = 128
1 1 0 0 0 0 0 0 = 192
1 1 1 0 0 0 0 0 = 224
1 1 1 1 0 0 0 0 = 240
1 1 1 1 1 0 0 0 = 248
1 1 1 1 1 1 0 0 = 252
1 1 1 1 1 1 1 0 = 254
1 1 1 1 1 1 1 1 = 255
128  64 32 16 8 4 2 1
```

## Trang 17

```text
17
• Network number extended by eight bits
How do we determine the network address
from given IP address: logical AND
16
Network Host
172.16.2.160172.16.2.160
255.255.255.0255.255.255.0
172 2 0
10101100
11111111
10101100
00010000
11111111
00010000
11111111
00000010
10100000
00000000
00000000
00000010
Subnet
Network
Number
128
192
224
240
248
252
254
255
172.16.2.160/24
How do we determine the network address
from given IP address: logical AND (cont.)
Network Host
172.16.2.160172.16.2.160
255.255.255.192255.255.255.192
10101100
11111111
10101100
00010000
11111111
00010000
11111111
00000010
10100000
11000000
10000000
00000010
Subnet
• Network number extended by ten bits
16172 2 128
Network
Number
128
192
224
240
248
252
254
255
128
192
224
240
248
252
254
255
172.16.2.160/26
```

## Trang 18

```text
18
Addressing Summary Example
16172 2 160
10101100 00010000 1010000000000010 Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
4
1
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
00000010 Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
16172 2 160
```

## Trang 19

```text
19
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
00000010 Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
7
16172 2 160
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
10000000
00000010 Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
4
16172 2 160
```

## Trang 20

```text
20
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
10000000
00000010
10111111
Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
4
5
6
16172 2 160
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
10000000
00000010
10111111
10000001
Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
4
5
6
16172 2 160
```

## Trang 21

```text
21
Addressing Summary Example
10101100
11111111
00010000
11111111 11111111
10100000
11000000
10000000
00000010
10111111
10000001
10111110
Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
4
5
6
7
16172 2 160
Addressing Summary Example
10101100
11111111
10101100
00010000
11111111
00010000
11111111
00000010
10100000
11000000
10000000
00000010
10101100 00010000 00000010 10111111
10101100 00010000 00000010 10000001
10101100 00010000 00000010 10111110
Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
1
2
3
4
5
6
7
8
16172 2 160
```

## Trang 22

```text
22
Addressing Summary Example
10101100
11111111
10101100
00010000
11111111
00010000
11111111
00000010
10100000
11000000
10000000
00000010
10101100 00010000 00000010 10111111
10101100 00010000 00000010 10000001
10101100 00010000 00000010 10111110
Host
Mask
Subnet
Broadcast
Last
First
172.16.2.160
255.255.255.192
172.16.2.128
172.16.2.191
172.16.2.129
172.16.2.190
1
2
3
4
5
6
7
89
16172 2 160
1. IP Address: 192.168.20.121/248
• Number of network part =?
• Subnet Address = ?
• Host Addresses = ?
• Broadcast Address = ?
Subnet Examples
2. Two hosts has two IP addresses: 192.168.1.10/25 and 192.168.1.130/25.
Are they in the same network?
```

## Trang 23

```text
23
IP Planning
Other
subnets
192.168.5.16
192.168.5.32 192.168.5.48
Given a block of addresses:192.168.5.0/24. We want to divide it into
20 subnets
IP Planning
20 subnets -> we need 5 bits for subnet, 3 remaining
bits for hosts:
• First subnet: 192.168.5.0 -> 192.168.5.7
– What is the address of this subnet?
– What is the broadcast address of this subnet?
• Second subnet: 192.168.5.8 -> 192.168.5.15
• ….
```

## Trang 24

```text
24
Variable Length Subnet Mask (VLSM )
• It allows using different subnet masks within the same network.
• Developed to improve IP address utilization and reduce wastage.
• Example: Some subnets need 100 hosts, some only 10
—VLSM lets you assign accordingly.
• Enables hierarchical design — large, medium, and small
subnets.
• Essential for efficient IP planning and routing summarization
How to use VLSM
Start from a large network:
• List required number of IP addresses for each subnet
• Allocate addresses starting from the largest subnet to smallest.
• Each subnet uses its own mask (/25, /26, /27, etc.)
• Ensure no overlap between subnets.
Example:
Given: 192.168.10.0/24
Needs:
• Subnet A requires 100 IP addresses
• Subnet B requires 50 IP addresses
• Subnet C requires 25 IP addresses
• Subnet D requires 10 IP addresses
```

## Trang 25

```text
25
How to use VLSM (con’t)
1.Sort by host requirement: A > B > C > D
2. Subnet A → Need 100 → /25 (128 addresses)
192.168.10.0 – 192.168.10.127
3. Subnet B → Needs 50 → /26 (64 addresses)
192.168.10.128 – 192.168.10.191
4. Subnet C → Needs 25  → /27 (32 addresses)
192.168.10.192 – 192.168.10.223
5. Subnet D → Needs 10  → /28 (16 addresses)
192.168.10.224 – 192.168.10.239
| Subnet | Range                          | Mask| Hosts   |
|-----------|-------------------------------|--------|-----------|
| A           | 192.168.10.0–127       | /25   | 126      |
| B          | 192.168.10.128–191   | /26    | 62        |
| C          | 192.168.10.192–223   | /27    | 30        |
| D          | 192.168.10.224–239   | /28    | 14        |
Benefits and Limitations of VLSM
Benefits:
• Efficient IP address utilization.
• Flexibility to design for varying subnet sizes.
• Enables route summarization.
Limitations:
• Complex planning and documentation.
• Requires routers that support CIDR/VLSM.
• Harder troubleshooting if poorly designed.
```

## Trang 26

```text
26
Example
Given network:
172.16.100.0/24
Subnets required:
Buildings Needed Addresses
Admin 80
Building 1 40
Building 2 20
Building 3 10
Building 4 5
Given a topology, how to determine Subnets
223.1.1.1
223.1.1.2
223.1.1.3
223.1.1.4 223.1.2.9
223.1.2.2
223.1.2.1
223.1.3.2223.1.3.1
223.1.3.27
 What’s a subnet ?
• device interfaces that can
physically reach each other
without passing through an
intervening router
network consisting of 3 subnets
 IP addresses have structure:
• subnet part: devices in same subnet
have common high order bits
• host part: remaining low order bits
```

## Trang 27

```text
27
Number of Subnets
223.1.1.1
223.1.1.2
223.1.1.3
223.1.1.4 223.1.2.9
223.1.2.2
223.1.2.1
223.1.3.2223.1.3.1
223.1.3.27
Recipe for defining subnets:
detach each interface from its
host or router, creating
“islands” of isolated networks
each isolated network is
called a subnet
subnet mask: /24
(high-order 24 bits: subnet part of IP address)
subnet
223.1.3.0/24
subnet 223.1.1.0/24
subnet 223.1.2.0/24
Number of Subnets
 where are the
subnets?
 what are the
/24 subnet
addresses?
223.1.1.1
223.1.1.3
223.1.1.4
223.1.2.2
223.1.2.6
223.1.3.2223.1.3.1
223.1.3.27
223.1.1.2
223.1.7.0
223.1.7.1
223.1.8.0223.1.8.1
223.1.9.1
223.1.9.2
223.1.2.1
subnet 223.1.1/24
subnet 223.1.7/24
subnet 223.1.3/24subnet 223.1.2/24
subnet 223.1.9/24
subnet 223.1.8/24
```

## Trang 28

```text
28
Exercise
Answer
```

## Trang 29

```text
29
CIDR and Routing Information
206.0.64.0/18
204.188.0.0/15
209.88.232.0/21
Internet
Backbone
ISP X owns:
Company X :
206.0.68.0/22
ISP y :
209.88.237.0/24
Organization z1 :
209.88.237.192/26
Organization z2 :
209.88.237.0/26
CIDR and Routing Information
206.0.64.0/18
204.188.0.0/15
209.88.232.0/21
Internet
Backbone
ISP X owns:
Company X :
206.0.68.0/22
ISP y :
209.88.237.0/24
Organization z1 :
209.88.237.192/26
Organization z2 :
209.88.237.0/26
Backbone sends everything
which matches the prefixes
206.0.64.0/18, 204.188.0.0/15,
209.88.232.0/21 to ISP X.
ISP X sends everything which
matches the prefix:
206.0.68.0/22  to Company X,
209.88.237.0/24 to ISP y
Backbone routers do not know
anything about Company X, ISP
Y, or Organizations z1, z2.
ISP X does not know about
Organizations z1, z2.
ISP y sends everything which matches
the prefix:
209.88.237.192/26 to Organizations z1
209.88.237.0/26 to Organizations z2
```

## Trang 30

```text
30
CIDR and Forwarding
• Aggregation of routing table entries:
– 128.143.0.0/16 and 128.144.0.0/16 are represented as
128.142.0.0/15
• Longest prefix match: Forwarding table lookup finds the
routing entry that matches the longest prefix
What is the outgoing interface for
128.143.137.0/24 ?
Prefix Interface
128.0.0.0/4 interface #5
128.128.0.0/9 interface #2
128.143.128.0/17 interface #1
Routing table
Routable and Nonroutable Addresses
• Nonroutable Address [RFC 1918]
– Internet Router ignore the following addresses.
• 10.0.0.0/8
• 172.16.0.0/12
• 192.168.0.0/16
– Millions of networks can exist with the same nonroutable
address.
– “Intranet” : Internal Internet
– NAT (Network Address Translation)
– Side benefit : “Security”
```

## Trang 31

```text
31
Homework
1. Question: Given IP 172.16.20.45/28, find:
• Network address
• First usable host
• Last usable host
• Broadcast address
2. Question: Are 10.0.0.5/24 and 10.0.0.250/25 in the same
subnet?
Homework
3. Question: You have 172.16.0.0/12. Using VLSM to assign IP
addresses for this network: A has 500 hosts, B has 200 hosts, C
has 100 hosts and D has 50 hosts.
A
B
C
D
```
