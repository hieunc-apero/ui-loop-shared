# Các phiên bản

Bản hiện tại: **v3.0** (file [`VERSION`](../VERSION)). Mỗi phiên bản lớn có một mục tiêu, một
khoảng thời gian, và một git tag ở cả repo bộ máy lẫn repo dữ liệu, nên mở lại được đúng bản cũ.

## Quy ước

- **Lên số lớn** (v3 → v4) khi đổi *cách loop chạy* với người dùng: thêm bước, thêm tầng luật,
  thêm file người dùng phải có, đổi skill dựng. Có mục tiêu đo được và hạn chót **trước khi** bắt đầu.
- **Giữa hai số lớn** chỉ ghi mục có ngày trong `CHANGELOG.md`, không đánh số nhỏ: luật mới từ
  một lượt chạy, bẫy mới, sửa chữ. Không dùng v3.1.2.
- **Đóng một phiên bản:** ghi kết quả so với mục tiêu ở bảng dưới, gắn `git tag -a vN.0` ở cả hai
  repo, rồi push tag.
- Nhãn `v0.1`…`v0.28` trong CHANGELOG là cách đánh số cũ. Chúng thuộc v1 và v2 như bảng dưới.

## Mở lại bản cũ

```sh
git -C ~/.claude/skills/ui-loop tag -l 'v*'                        # các bản có tag
git -C ~/.claude/skills/ui-loop worktree add ../ui-loop-v2 v2.0   # bản v2 ở thư mục riêng, bản đang dùng không đổi
git -C ~/.claude/skills/ui-loop diff v2.0 v3.0 --stat             # v3 đổi những gì
```

Muốn *chạy* bản cũ: trỏ thư mục skill sang worktree đó, rồi chạy lại `setup/install.sh` để
chép agent tương ứng. Muốn quay lại: chạy `install.sh` từ bản mới.

## Lịch sử

| Bản | Thời gian | Mục tiêu | Có gì | Kết quả |
|---|---|---|---|---|
| **v1.0** "Bản đầu người xem đã được chấm" | 14–19/10/2026 · nhãn cũ v0.1–v0.21 | Người không phải chỉ lỗi mà máy tự thấy được | Vòng dựng → critic → sửa (≤4 vòng); agent critic không đọc code; gu thành luật có ngưỡng đo; eval từ lịch sử git | Critic bắt lại lỗi cũ trong lịch sử git; tag chỉ ở repo dữ liệu của người duy trì (lúc đó chưa tách bộ máy) |
| **v2.0** "Bộ máy dùng chung" | 19–21/10/2026 · nhãn cũ v0.22–v0.28 | Người khác cài một câu là dùng được; mỗi lượt rẻ hơn | Tách bộ máy public + dữ liệu private từng người; cài bằng một câu; làn nhỏ/vừa/lớn; vòng chấm scoped/verify; giới hạn dung lượng; `ui-check` đo 19 luật trong 1 giây | Lỗi người còn phải chỉ sau bàn giao giảm từ 1,13 xuống 0,61 mỗi lượt; vòng chấm từ 2,8 xuống 2,4 (`evals/2026-10-26-effectiveness` trong repo dữ liệu) |
| **v3.0** "Chọn skill bằng đo, gu dùng chung" | 22–31/10/2026 | Người mới không có gu vẫn ra bản tốt; chọn skill dựng bằng eval chứ không theo cảm tính | Eval 4 skill dựng → impeccable + design-taste-frontend; gu nền ẩn danh cho mọi người; `ui-check` U20–U34 rút từ gu; tự dựng server cục bộ cho critic; luật "desktop từ app là bản riêng"; đo tỉ lệ tự động hoá (`tools/coverage`) | 81% danh mục việc lặp tự động (đếm theo bước, có trọng số tần suất) |
| **v4.0** "Luật theo bề mặt: email, funnel theo họ, luồng Figma" | 01/11–22/12/2026 · hạn 14/11, trễ 5 tuần | 4 mục tiêu ở dưới | Surface email + `tools/email-shots`; blueprint cho một họ funnel, mỗi lượt tự cập nhật; luật luồng (mũi tên từ nút, chip quyết định, chip thoát); ≈40 bẫy Figma tách sang `figma-gotchas.md`; công thức ảnh store iPhone → iPad; critic tiếp tục thì nêu quyết định đã bị thay; variants dựng hero trước cả trang. 87 commit bộ máy | **0/4 đạt** (bảng dưới). Bài học: hạn qua mà không ai nhắc, nên v5 thêm cảnh báo quá hạn vào `check.sh` |

## Kết quả v4.0 (đóng 22/12/2026)

| Mục tiêu | Đo bằng | Đích | Lúc đóng | Đạt? |
|---|---|---|---|---|
| Hết "lệch" | % câu chê thiết kế thuộc trục thẳng hàng, từ 01/11 (script đếm câu user gõ có từ vựng thiết kế) | < 5% | 5,4% (32/595) | Chưa, sát |
| Lấp hai bước người còn làm trong funnel/landing | `tools/coverage` | ≥ 85% | 83% (funnel 75%, landing 82%) | Chưa |
| Cập nhật ui-loop thì cập nhật luôn skill dựng | `install.sh --update-skills` + `check.sh` | có | chưa làm | Chưa |
| File gu cốt lõi dưới giới hạn | `tools/size-check.sh` | đạt | 3 file vượt: `taste.md` 108 KB / 12 KB, `figma.md` 12,7 / 8 KB, `email.md` 10,5 / 8 KB | Chưa, tệ hơn |

Mốc ≈10% ban đầu đo bằng taste-mining (đọc tay 471 câu); script mới cho 14–31/10 ra 5,4% trên mẫu nhỏ (3/56), nên hai số không so thẳng được.

## Đang làm: v5.0 — hạn 31/01/2027

Ít mục tiêu hơn, mỗi cái một việc làm được trong một tuần, đo lại mỗi thứ Hai.

| Mục tiêu | Đo bằng | Hiện tại → đích |
|---|---|---|
| File đọc mỗi lượt về dưới giới hạn (mỗi lượt đang trả thêm ≈100 KB `taste.md`) | `tools/size-check.sh` thoát 0 | 3 file vượt → 0 |
| Bước asset thật trong funnel/landing thành việc máy: AI gen props bằng Figma AI, người chỉ gen khi hết token | `tools/coverage` | funnel 75% → ≥ 85%; toàn bộ 83% → ≥ 86% |
| Cập nhật ui-loop thì cập nhật luôn skill dựng (mang từ v4) | `install.sh --update-skills` + `check.sh` báo skill cũ | chưa có → có |
| Loop tự chạy không cần giao: sự kiện (comment Figma, dòng sheet mới) mở một lượt | lượt USELOG có dòng `Trigger:` | 0 → ≥ 10 lượt, ≥ 1 nguồn sự kiện |

Theo dõi, không phải mục tiêu: % câu chê thẳng hàng (5,4%). `setup/check.sh` báo khi bản đang làm đã quá hạn.
