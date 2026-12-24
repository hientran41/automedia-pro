# AutoMedia Pro (Android Head Unit & Android Auto Media3 + HUD)

Dự án Android hoàn chỉnh được thiết kế lại từ gốc nhằm khắc phục toàn diện các hạn chế kiến trúc của ứng dụng gốc, sử dụng các chuẩn mở hợp pháp, tối ưu mượt mà cho màn hình giải trí Android trên ô tô (RAM 2GB–8GB) và kết nối Android Auto.

## Điểm nâng cấp vượt trội
1. **Engine phát chuyên dụng AndroidX Media3 (ExoPlayer 1.4.1):**
   - Hỗ trợ luồng Adaptive Bitrate (HLS `.m3u8`, DASH `.mpd`, Progressive `.mp4`), bộ đệm thông minh (20s–60s) chống giật khi xe đi qua vùng sóng 4G yếu.
   - Chạy nền thực thụ qua `MediaLibraryService` (mở Google Maps / VietMap hoặc tắt màn hình vẫn phát liên tục, hỗ trợ phím cứng trên vô-lăng).
   - Hỗ trợ cửa sổ nổi **Picture-in-Picture (PiP)** đè lên ứng dụng dẫn đường.
2. **Không khóa nguồn phát (Mở rộng tự do qua M3U / Stream URL):**
   - Tích hợp trình đọc danh sách kênh `.m3u` / `.m3u8` / `.mp4` trực tiếp trên giao diện (`+ M3U / Link`).
3. **HUD Lái xe an toàn & Chế độ tắt màn OLED:**
   - Đo tốc độ GPS thời gian thực (`km/h`), cảnh báo biển giới hạn tốc độ & tọa độ camera giao thông (`assets/traffic_zones_vn.json` dễ dàng tùy biến, không dùng tệp `.dat` mã hóa kín).
   - Chế độ **Tắt màn (`Screen Off`)** hạ độ sáng đèn nền xuống `1%` kèm nền đen `#000000` hiển thị đồng hồ số và tốc độ GPS dịu mắt khi lái đêm.
4. **Giao diện Sáng / Tối độ tương phản cao & Đa ngôn ngữ chuẩn (`values-vi` / `values`):**
   - Chuyển đổi tức thì chế độ Ban ngày (tương phản cao chống nắng) và Ban đêm.
5. **Tương thích mọi vi xử lý & Thân thiện Google Play Protect:**
   - Hỗ trợ trọn bộ 4 ABI: `arm64-v8a`, `armeabi-v7a`, `x86` (Intel Atom 32-bit trên đầu Android đời cũ), và `x86_64`.
   - Không chứa thư viện C++ rối mã hay lệnh gọi `syscall` ngầm nên không bị Google Play Protect nhận diện nhầm là phần mềm độc hại.

---

## 2 Cách Xuất Ra File `.APK` Nhanh Nhất

### Cách 1: Xuất APK tự động trên đám mây bằng GitHub Actions (Không cần cài Android Studio)
1. Giải nén thư mục `AutoMediaPro` và đẩy toàn bộ mã nguồn lên một Repository trên GitHub (chế độ Public hoặc Private đều được).
2. Vào tab **Actions** trên GitHub -> chọn workflow **Build AutoMediaPro APK** -> bấm **Run workflow**.
3. Sau khoảng 2–3 phút, tải trực tiếp gói **`AutoMediaPro-Universal-Release-APK`** chứa file `.apk` đã ký sẵn để cài ngay lên màn hình ô tô hoặc điện thoại.

### Cách 2: Build trực tiếp trên máy tính (Android Studio hoặc dòng lệnh)
1. Mở thư mục `AutoMediaPro` bằng **Android Studio Jellyfish / Koala trở lên** (JDK 17).
2. Đợi Gradle đồng bộ xong, chọn menu **Build -> Build Bundle(s) / APK(s) -> Build APK(s)** (hoặc chạy `build_apk.bat` trên Windows / `./build_apk.sh` trên macOS & Linux).
3. File APK xuất ra nằm tại:
   - `app/build/outputs/apk/release/app-release.apk`
   - `app/build/outputs/apk/debug/app-debug.apk`
