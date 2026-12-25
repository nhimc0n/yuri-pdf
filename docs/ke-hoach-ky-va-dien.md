# Kế hoạch: Điền & Ký, ký bằng chứng thư số, bản macOS

Hai việc hay bị gọi chung là "chữ ký điện tử" nhưng khác nhau về bản chất:

| | Điền & Ký | Ký bằng chứng thư số |
| :--- | :--- | :--- |
| Bản chất | Hình chữ ký đặt lên trang | Mật mã, gắn với danh tính người ký |
| Phát hiện sửa đổi sau khi ký | Không | Có |
| Cần gì | Ảnh, nét vẽ hoặc tên gõ | Tệp `.p12` / `.pfx` và mật khẩu |

## Đã làm

### Điền & Ký
- Tab **Ảnh** trong hộp thoại chữ ký: chọn ảnh có sẵn, phần mềm tách nền giấy thành trong suốt.
- Kéo khung quanh chữ ký, chỉnh độ nhạy với nét mờ, giữ màu gốc hoặc đổi màu mực.
- Chịu được bóng đổ, giấy ngả màu và mép bàn lọt vào ảnh.
- Lưu tối đa 5 chữ ký trên máy, chỉ khi người dùng tự đánh dấu.
- Dòng lệnh: `paperbat cut-signature anh.jpg -o chu-ky.png`.

### Ký bằng chứng thư số
- Mở `.p12` / `.pfx` (RSA, P-256, P-384) hoặc tạo ID tự ký ngay trong ứng dụng.
- Kéo khung chọn chỗ hiện chữ ký, hoặc ký vào ô chữ ký có sẵn. Kèm được chữ ký tay, lý do, địa điểm, liên hệ.
- Nhiều người ký lần lượt mà chữ ký trước vẫn hợp lệ. Người ký đầu tiên có thể khóa tài liệu.
- Bản đã ký lưu thành tệp mới. Cảnh báo khi một chỉnh sửa làm chữ ký mất hiệu lực.
- Không lưu mật khẩu; chỉ nhớ đường dẫn tệp ID.
- Dòng lệnh: `paperbat create-id`, `paperbat sign-cert`.

### macOS
- Thanh menu gốc, phím ⌘, biểu tượng `.icns`, đóng cửa sổ vẫn giữ ứng dụng ở Dock.
- Trình cập nhật chọn đúng `.dmg` cho Apple Silicon hoặc Intel.
- CI và bản phát hành chỉ dựng cho macOS Apple Silicon và Windows. Bản phát hành dùng được Apple Developer ID khi có khóa.

## Giới hạn hiện tại
- Chưa kiểm tra chứng thư có do tổ chức tin cậy cấp hay đã bị thu hồi. Ứng dụng chỉ xác nhận tài liệu chưa bị sửa và chữ ký khớp với chứng thư.
- Thời điểm ký lấy từ đồng hồ máy, chưa có dấu thời gian của bên thứ ba.
- Chưa dùng được USB token. Chứng thư số công cộng ở Việt Nam thường nằm trong USB token hoặc ký từ xa, nên đây là việc nên làm tiếp trước tiên.
- ID tự ký chứng minh tài liệu không bị sửa, không chứng minh danh tính với người lạ.

## Các bước tiếp theo

### 1. USB token và kho chứng thư của hệ điều hành
- Windows: kho chứng thư của Windows; phần lớn USB token tự đăng ký vào đây khi cài driver.
- macOS: Keychain. Linux và token không đăng ký với hệ thống: PKCS#11.
- Bước ký trong `cert_sign.rs` cần tách ra để khóa có thể nằm ngoài ứng dụng.
- Vướng mắc: dự án cấm mã `unsafe`, còn PKCS#11 phải gọi thư viện C. Phải để phần này trong một crate riêng. Cần token thật để thử.

### 2. Kiểm tra độ tin cậy và dấu thời gian
- Cho người dùng nhập chứng thư gốc họ tin cậy, rồi kiểm tra chuỗi chứng thư khi xem chữ ký.
- Dấu thời gian TSA và kiểm tra thu hồi (OCSP/CRL). Hai việc này cần mạng, nên phải tắt sẵn và hỏi trước vì ứng dụng cam kết chạy ngoại tuyến.

### 3. Điền biểu mẫu nhanh hơn
- Chữ ký nháy lưu riêng với chữ ký đầy đủ.
- Dấu ✓, ✗, chấm tròn, ngày tháng; đặt nhiều lần chỉ bằng cách bấm.
- Đặt cùng một chữ ký nháy lên nhiều trang.

### 4. Bản di động (tạm hoãn)
- Chụp chữ ký bằng camera chỉ dành cho bản di động. Bản Windows và macOS chỉ tải ảnh có sẵn.
- Phần tách nền dùng lại được nguyên vẹn; chỉ cần thêm màn hình chụp.

## Phát hành bản macOS
1. Trên GitHub, mở **Actions → CI → Run workflow**. Tệp `.dmg` nằm trong phần Artifacts của lần chạy.
2. Thử trên máy Mac thật: mở PDF từ Finder, menu, in, ký, đóng rồi mở lại từ Dock.
3. Để người dùng không gặp cảnh báo khi mở lần đầu, cần tài khoản Apple Developer và các secret:
   `APPLE_CERTIFICATE`, `APPLE_CERTIFICATE_PASSWORD`, `APPLE_SIGNING_IDENTITY`, `APPLE_ID`, `APPLE_PASSWORD`, `APPLE_TEAM_ID`.
4. Trình cập nhật vẫn tải từ kho gốc `TargetZero1/paperbat`. Nếu phát hành riêng, đổi địa chỉ ở đầu `updater.rs`.
