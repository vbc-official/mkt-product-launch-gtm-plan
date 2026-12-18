#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="169"
SKILL_SLUG="mkt-product-launch-gtm-plan"
REPO_URL="https://github.com/vbc-official/mkt-product-launch-gtm-plan.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin sản phẩm mới" "Tên sản phẩm, điểm cải tiến nổi bật, giá bán dự kiến, ngày mở bán chính thức (Launch Date)."
  printf '  - %s: %s\n' "Khách hàng mục tiêu & Mục tiêu số" "Tệp khách hàng tiên phong (Early Adopters) và mục tiêu đơn hàng/doanh thu/lead trong 30 ngày đầu."
  printf '  - %s: %s\n' "Ngân sách & Kênh sẵn có" "Ngân sách marketing dự kiến, tệp khách hàng cũ (CRM/Email/Zalo) và các kênh đang vận hành."
  printf '  - %s: %s\n' "Tình trạng pháp lý sản phẩm" "Đã hoàn tất công bố chất lượng, tem nhãn, đăng ký bản quyền/nhãn hiệu hay chưa."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản Messaging House (Thông điệp chủ đạo, 3 trụ cột giá trị, Điểm khác biệt)."
  printf '%s\n' "2. [ ] Timeline GTM chi tiết 3 giai đoạn (Teasing - Launch - Sustain) theo mốc T-Minus."
  printf '%s\n' "3. [ ] Bảng phân bổ Kênh truyền thông, Ngân sách và KPI từng giai đoạn."
  printf '%s\n' "4. [ ] Checklist sẵn sàng trước giờ G (Pháp lý, Landing Page, Kho vận, Tài liệu Sales/CSKH)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Hoàn thiện Định vị Ra mắt và Thông điệp Cốt lõi (Messaging House)"
  printf '   - %s\n' "Xác định 1 thông điệp chủ đạo (Big Idea) và 3 luận điểm giá trị hỗ trợ cho sản phẩm mới."
  printf '   - %s\n' "Kiểm tra điều kiện pháp lý bắt buộc trước khi truyền thông (giấy công bố, giấy xác nhận nội dung quảng cáo nếu thuộc ngành hàng có điều kiện)."
  printf '%s\n' "2. Lập kế hoạch Giai đoạn 1: Tiền ra mắt (Teasing: T-21 đến T-1 ngày)"
  printf '   - %s\n' "Tung nội dung hé lộ vấn đề, hậu trường sản xuất, đếm ngược và mở đăng ký danh sách chờ (Waitlist / Early Bird) cho khách hàng cũ."
  printf '   - %s\n' "Gửi sản phẩm mẫu (Seeding) sớm cho 5-15 KOL/KOC hoặc khách hàng thân thiết để họ trải nghiệm và chuẩn bị sẵn bài/video review."
  printf '%s\n' "3. Lập kế hoạch Giai đoạn 2: Bùng nổ Ra mắt (Launch: Ngày T đến T+7)"
  printf '   - %s\n' "Đồng loạt mở bán trên mọi kênh: Cập nhật Website/Landing Page, đăng bài/video công bố chính thức, gửi Email/Zalo OA cho tệp cũ, chạy Mega Livestream mở bán và phát Thông cáo báo chí (nếu có)."
  printf '   - %s\n' "Tung ưu đãi giới hạn cho tuần đầu tiên (Early Bird Offer) để tạo động lực mua ngay."
  printf '%s\n' "4. Lập kế hoạch Giai đoạn 3: Duy trì & Mở rộng (Sustain: T+8 đến T+30)"
  printf '   - %s\n' "Thu thập và lan tỏa đánh giá thực tế của những người mua đầu tiên (UGC/Review) để thuyết phục nhóm khách hàng thận trọng."
  printf '   - %s\n' "Phân tích dữ liệu tuần đầu để tối ưu lại thông điệp quảng cáo và xử lý các thắc mắc thường gặp (FAQ) của khách hàng."
  printf '%s\n' "5. Đào tạo nội bộ và Thiết lập Bảng điều phối (Launch Checklist)"
  printf '   - %s\n' "Trang bị Bộ tài liệu bán hàng (Battlecard, FAQ, Kịch bản tư vấn) cho đội Sales và CSKH trước ngày ra mắt ít nhất 5 ngày."
  printf '   - %s\n' "Gắn KPI cụ thể cho từng giai đoạn (Waitlist Leads -> Launch Orders -> Review Count) và phân công người chịu trách nhiệm từng đầu việc."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc Tận dụng Tệp ấm trước: Ưu tiên giới thiệu sản phẩm mới cho khách hàng đã từng mua/quan tâm (Email, Zalo, Group) trước khi chi ngân sách lớn chạy quảng cáo tệp lạnh."
  printf '  * %s\n' "Quy tắc Đếm ngược T-Minus: Mọi đầu việc sản xuất (ảnh, video, landing page, kho vận) phải khóa hoàn thiện trước ngày Launch tối thiểu 3 ngày (T-3)."
  printf '  * %s\n' "Quy tắc Đồng bộ Kho vận - Truyền thông: Không chạy chiến dịch bùng nổ khi lượng hàng tồn kho khả dụng chưa đáp ứng đủ dự báo tuần đầu."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
