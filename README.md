# Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-product-launch-gtm-plan` | **Giấy phép:** MIT

Thiết kế kế hoạch truyền thông và tiếp thị ra mắt sản phẩm/dịch vụ mới (GTM Launch Plan) theo 3 giai đoạn: Tiền ra mắt (Teasing), Bùng nổ ra mắt (Launch Day/Week) và Duy trì tăng trưởng (Sustain) với ngân sách và KPI rõ ràng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp chuẩn bị tung ra sản phẩm mới, dòng sản phẩm nâng cấp hoặc mở rộng sang thị trường mới.
- Cần phối hợp đồng bộ giữa các kênh PR, Social, KOL/KOC, Email, Quảng cáo và Đội ngũ bán hàng trong ngày ra mắt.
- Tránh tình trạng 'ra mắt trong im lặng', làm xong sản phẩm rồi mới loay hoay nghĩ cách bán.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-product-launch-gtm-plan` để thực hiện: Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khung lập kế hoạch Go-To-Market (GTM): Market - Message - Channel - Motion.
- Quy định công bố sản phẩm, nhãn hàng hóa (Nghị định 43/2017/NĐ-CP và NĐ 111/2021/NĐ-CP) và giấy phép quảng cáo (nếu thuộc nhóm hàng đặc biệt như mỹ phẩm, thực phẩm bảo vệ sức khỏe).
- Luật Bảo vệ quyền lợi người tiêu dùng 2023 về minh bạch giá bán và chương trình đặt trước (Pre-order).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin sản phẩm mới** | Tên sản phẩm, điểm cải tiến nổi bật, giá bán dự kiến, ngày mở bán chính thức (Launch Date). |
| **Khách hàng mục tiêu & Mục tiêu số** | Tệp khách hàng tiên phong (Early Adopters) và mục tiêu đơn hàng/doanh thu/lead trong 30 ngày đầu. |
| **Ngân sách & Kênh sẵn có** | Ngân sách marketing dự kiến, tệp khách hàng cũ (CRM/Email/Zalo) và các kênh đang vận hành. |
| **Tình trạng pháp lý sản phẩm** | Đã hoàn tất công bố chất lượng, tem nhãn, đăng ký bản quyền/nhãn hiệu hay chưa. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin sản phẩm mới": "<Tên sản phẩm, điểm cải tiến nổi bật, giá bán dự >",
  "Khách hàng mục tiêu & Mục tiêu số": "<Tệp khách hàng tiên phong (Early Adopters) và mụ>",
  "Ngân sách & Kênh sẵn có": "<Ngân sách marketing dự kiến, tệp khách hàng cũ (>",
  "Tình trạng pháp lý sản phẩm": "<Đã hoàn tất công bố chất lượng, tem nhãn, đăng k>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Hoàn thiện Định vị Ra mắt và Thông điệp Cốt lõi (Messaging House)
  - Xác định 1 thông điệp chủ đạo (Big Idea) và 3 luận điểm giá trị hỗ trợ cho sản phẩm mới.
  - Kiểm tra điều kiện pháp lý bắt buộc trước khi truyền thông (giấy công bố, giấy xác nhận nội dung quảng cáo nếu thuộc ngành hàng có điều kiện).

### Bước 2: Lập kế hoạch Giai đoạn 1: Tiền ra mắt (Teasing: T-21 đến T-1 ngày)
  - Tung nội dung hé lộ vấn đề, hậu trường sản xuất, đếm ngược và mở đăng ký danh sách chờ (Waitlist / Early Bird) cho khách hàng cũ.
  - Gửi sản phẩm mẫu (Seeding) sớm cho 5-15 KOL/KOC hoặc khách hàng thân thiết để họ trải nghiệm và chuẩn bị sẵn bài/video review.

### Bước 3: Lập kế hoạch Giai đoạn 2: Bùng nổ Ra mắt (Launch: Ngày T đến T+7)
  - Đồng loạt mở bán trên mọi kênh: Cập nhật Website/Landing Page, đăng bài/video công bố chính thức, gửi Email/Zalo OA cho tệp cũ, chạy Mega Livestream mở bán và phát Thông cáo báo chí (nếu có).
  - Tung ưu đãi giới hạn cho tuần đầu tiên (Early Bird Offer) để tạo động lực mua ngay.

### Bước 4: Lập kế hoạch Giai đoạn 3: Duy trì & Mở rộng (Sustain: T+8 đến T+30)
  - Thu thập và lan tỏa đánh giá thực tế của những người mua đầu tiên (UGC/Review) để thuyết phục nhóm khách hàng thận trọng.
  - Phân tích dữ liệu tuần đầu để tối ưu lại thông điệp quảng cáo và xử lý các thắc mắc thường gặp (FAQ) của khách hàng.

### Bước 5: Đào tạo nội bộ và Thiết lập Bảng điều phối (Launch Checklist)
  - Trang bị Bộ tài liệu bán hàng (Battlecard, FAQ, Kịch bản tư vấn) cho đội Sales và CSKH trước ngày ra mắt ít nhất 5 ngày.
  - Gắn KPI cụ thể cho từng giai đoạn (Waitlist Leads -> Launch Orders -> Review Count) và phân công người chịu trách nhiệm từng đầu việc.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Tận dụng Tệp ấm trước: Ưu tiên giới thiệu sản phẩm mới cho khách hàng đã từng mua/quan tâm (Email, Zalo, Group) trước khi chi ngân sách lớn chạy quảng cáo tệp lạnh.
- Quy tắc Đếm ngược T-Minus: Mọi đầu việc sản xuất (ảnh, video, landing page, kho vận) phải khóa hoàn thiện trước ngày Launch tối thiểu 3 ngày (T-3).
- Quy tắc Đồng bộ Kho vận - Truyền thông: Không chạy chiến dịch bùng nổ khi lượng hàng tồn kho khả dụng chưa đáp ứng đủ dự báo tuần đầu.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chỉ tập trung làm rầm rộ đúng ngày Launch rồi bỏ mặc sản phẩm từ tuần thứ 2 trở đi.
- [!] Quên đào tạo đội Sales/CSKH và đồng bộ tồn kho khiến khách nhắn tin hỏi mua nhưng nhân viên không nắm thông tin ưu đãi.
- [!] Truyền thông khi chưa có giấy phép/công bố sản phẩm đối với nhóm hàng mỹ phẩm, thực phẩm chức năng.

### Checklist đầu ra bắt buộc
- [ ] Bản Messaging House (Thông điệp chủ đạo, 3 trụ cột giá trị, Điểm khác biệt).
- [ ] Timeline GTM chi tiết 3 giai đoạn (Teasing - Launch - Sustain) theo mốc T-Minus.
- [ ] Bảng phân bổ Kênh truyền thông, Ngân sách và KPI từng giai đoạn.
- [ ] Checklist sẵn sàng trước giờ G (Pháp lý, Landing Page, Kho vận, Tài liệu Sales/CSKH).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-product-launch-gtm-plan.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-product-launch-gtm-plan` (Windows) hoặc `~/.gemini/config/plugins/mkt-product-launch-gtm-plan` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-product-launch-gtm-plan/` vào `.agents/skills/mkt-product-launch-gtm-plan` hoặc `.claude/skills/mkt-product-launch-gtm-plan`.

### Cấu trúc tệp trong Repository
```text
mkt-product-launch-gtm-plan/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-product-launch-gtm-plan/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
