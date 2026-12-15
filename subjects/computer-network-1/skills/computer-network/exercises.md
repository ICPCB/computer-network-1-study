# Exercises của thầy, đã giải

Nguồn: `/Users/icpcb/orca/workspaces/Study/Computer-Network/docs/bai-tap/Exercises.docx`

**Quy ước:** data bắt đầu ngay tại ISN, bỏ qua SYN, vì Câu 3 cho Segment 1 mang "initial sequence number". Nếu thầy tính SYN thì cộng 1 vào mọi Seq và ACK của data ở Câu 3–5. **Chưa hỏi thầy.**

## Câu 1: Go-Back-N, N = 4, mất gói 2

| Sự kiện | Cửa sổ sender |
|---|---|
| Gửi 0, 1, 2 (mất), 3 | [0,1,2,3] |
| Nhận ACK 0, gửi 4 | [1,2,3,4] |
| Nhận ACK 1, gửi 5 | [2,3,4,5] |
| Receiver nhận 3, 4, 5: bỏ, gửi ACK 1 ba lần | [2,3,4,5] |
| Timeout gói 2: gửi lại 2, 3, 4, 5 | [2,3,4,5] |
| Nhận ACK 2, gửi 6 | [3,4,5,6] |
| Nhận ACK 3, gửi 7 | [4,5,6,7] |
| Nhận ACK 4, gửi 8 | [5,6,7,8] |
| Nhận ACK 5, 6, 7, 8 | cuối cùng [9,10,11,12] |

## Câu 2: Seq 90 và 110

a) 110 − 90 = **20 bytes**. b) Segment đầu mất, B vẫn chờ byte 90: **ACK = 90**.

## Câu 3: ISN = 0

| Bước | Gói | Seq | ACK | Len |
|---|---|---|---|---|
| 1 | A1 | 0 | 0 | 20 |
| 2 | B1 | 0 | 20 | 10 |
| 3 | A2 | 20 | 10 | 30 |
| 3 | A3 | 50 | 10 | 30 |
| 4 | B2 | 10 | 80 | 20 |
| 4 | B3 (mất) | 30 | 80 | 20 |
| 5 | A4 | 80 | 30 | 40 |
| 6 | B4 | 50 | 120 | 30 |
| 7 | A5 | 120 | 30 | 20 |
| 7 | A6 | 140 | 30 | 20 |
| 7 | A7 | 160 | 30 | 20 |
| 8 | B3 gửi lại | 30 | 180 | 20 |

a) B gửi lại ngay **Segment 3**: A4 mang ACK 30, rồi A5, A6, A7 lặp lại thành 3 duplicate ACK, kích hoạt fast retransmit.

## Câu 4: ISN A = 500, B = 1200

| Bước | Gói | Seq | ACK | Len |
|---|---|---|---|---|
| 1 | A1 | 500 | 1200 | 100 |
| 2 | B1 | 1200 | 600 | 50 |
| 3 | A2 (tới trễ) | 600 | 1250 | 60 |
| 3 | A3 | 660 | 1250 | 80 |
| 4 | B, chỉ ACK | 1250 | 600 | 0 |
| 5 | B2 | 1250 | 740 | 40 |
| 6 | A4 | 740 | 1290 | 120 |
| 7 | B3 | 1290 | 860 | 60 |

a) **ACK = 600**: A3 bắt đầu ở 660 nhưng B còn chờ byte 600.

## Câu 5: ISN A = 100, B = 300

| Bước | Gói | Seq | ACK | Len |
|---|---|---|---|---|
| 1 | A1 | 100 | 300 | 40 |
| 2 | B1 | 300 | 140 | 30 |
| 3 | A2 | 140 | 330 | 50 |
| 3 | A3 | 190 | 330 | 50 |
| 3 | A4 | 240 | 330 | 100 |
| 4 | B2 | 330 | 340 | 40 |
| 5 | A5 (mất) | 340 | 370 | 80 |
| 5 | A6 | 420 | 370 | 80 |
| 6 | B, chỉ ACK | 370 | 340 | 0 |
| 7 | A5 gửi lại | 340 | 370 | 80 |

a) **ACK = 340**: thiếu byte 340–419. Sau bước 7, ACK kế tiếp của B là 500.
