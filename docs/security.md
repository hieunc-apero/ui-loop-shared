# Bảo mật và kiểm soát dữ liệu

ui-loop chạy trên máy người dùng, dưới tài khoản Claude của họ. Không có server, bộ máy không giữ khoá nào.

## Dữ liệu chia ba loại

| Loại | Ví dụ | Ở đâu | Được rời máy? |
|---|---|---|---|
| Công khai | luật chung, quy trình, công cụ đo | repo bộ máy (public) | Có. Không tên dự án, khách hàng, email |
| Riêng | gu, nhật ký chạy, eval, changelog có tên thật | repo dữ liệu `~/.ui-loop` (private) | Chỉ lên repo private của chính người đó |
| Bí mật | token Figma, khoá API, webhook, mật khẩu | biến môi trường của tài khoản Windows/macOS | Không bao giờ: không vào file, git, chat, ghi nhớ của Claude |

## Khoá để ở đâu

- Mỗi khoá một biến môi trường cấp người dùng, ví dụ `FIGMA_TOKEN`. Windows:
  `[Environment]::SetEnvironmentVariable('FIGMA_TOKEN','<token>','User')`. macOS/Linux: dòng `export` trong `~/.zshrc`.
- Script và Claude đọc khoá từ biến môi trường, không hỏi lại trong chat.
- Dán khoá vào chat là lộ: bản ghi phiên lưu nguyên văn trên máy. Đã lỡ dán thì làm như mục "Khoá bị lộ".

## Bước lọc trước khi rời máy

`tools/secret-scan.sh` chạy trước mọi commit ở repo bộ máy và repo dữ liệu (pre-commit, `setup/install.sh` cài). Thấy token Figma, GitHub, Anthropic, OpenAI, AWS, Slack, Discord, Google, webhook hay khoá riêng thì chặn commit và chỉ in `<KEY>`, không in khoá. Quét cả repo: `sh tools/secret-scan.sh --all`.

## Ai được làm gì

- Sửa bộ máy: chỉ người trong `setup/maintainers.txt` đẩy thẳng, người khác qua pull request.
- Repo dữ liệu: chỉ chủ của nó.
- Critic không bao giờ bấm thanh toán thật, không nhập dữ liệu cá nhân, không sửa file Figma dùng chung khi chưa hỏi.

## Khoá bị lộ, hoặc có người rời nhóm

1. Thu hồi khoá ở nơi cấp. Figma: Settings › Security › Personal access tokens › Revoke.
2. Tạo khoá mới với quyền ít nhất cần dùng. Figma chỉ để trả lời comment: `file_comments:write`.
3. Đặt lại biến môi trường, mở phiên mới, thử một lệnh đọc (`GET /v1/me`).
4. Người rời nhóm: gỡ khỏi `setup/maintainers.txt` và khỏi quyền repo, thu hồi khoá họ từng dùng chung.
5. Ghi một dòng vào CHANGELOG của repo dữ liệu: ngày, khoá nào, vì sao. Không ghi khoá.
