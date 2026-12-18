#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "169",
  "slug": "mkt-product-launch-gtm-plan",
  "title": "Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)",
  "description": "Thiết kế kế hoạch truyền thông và tiếp thị ra mắt sản phẩm/dịch vụ mới (GTM Launch Plan) theo 3 giai đoạn: Tiền ra mắt (Teasing), Bùng nổ ra mắt (Launch Day/Week) và Duy trì tăng trưởng (Sustain) với ngân sách và KPI rõ ràng.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin sản phẩm mới",
      "detail": "Tên sản phẩm, điểm cải tiến nổi bật, giá bán dự kiến, ngày mở bán chính thức (Launch Date)."
    },
    {
      "field": "Khách hàng mục tiêu & Mục tiêu số",
      "detail": "Tệp khách hàng tiên phong (Early Adopters) và mục tiêu đơn hàng/doanh thu/lead trong 30 ngày đầu."
    },
    {
      "field": "Ngân sách & Kênh sẵn có",
      "detail": "Ngân sách marketing dự kiến, tệp khách hàng cũ (CRM/Email/Zalo) và các kênh đang vận hành."
    },
    {
      "field": "Tình trạng pháp lý sản phẩm",
      "detail": "Đã hoàn tất công bố chất lượng, tem nhãn, đăng ký bản quyền/nhãn hiệu hay chưa."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Hoàn thiện Định vị Ra mắt và Thông điệp Cốt lõi (Messaging House)",
      "actions": [
        "Xác định 1 thông điệp chủ đạo (Big Idea) và 3 luận điểm giá trị hỗ trợ cho sản phẩm mới.",
        "Kiểm tra điều kiện pháp lý bắt buộc trước khi truyền thông (giấy công bố, giấy xác nhận nội dung quảng cáo nếu thuộc ngành hàng có điều kiện)."
      ]
    },
    {
      "stepTitle": "Lập kế hoạch Giai đoạn 1: Tiền ra mắt (Teasing: T-21 đến T-1 ngày)",
      "actions": [
        "Tung nội dung hé lộ vấn đề, hậu trường sản xuất, đếm ngược và mở đăng ký danh sách chờ (Waitlist / Early Bird) cho khách hàng cũ.",
        "Gửi sản phẩm mẫu (Seeding) sớm cho 5-15 KOL/KOC hoặc khách hàng thân thiết để họ trải nghiệm và chuẩn bị sẵn bài/video review."
      ]
    },
    {
      "stepTitle": "Lập kế hoạch Giai đoạn 2: Bùng nổ Ra mắt (Launch: Ngày T đến T+7)",
      "actions": [
        "Đồng loạt mở bán trên mọi kênh: Cập nhật Website/Landing Page, đăng bài/video công bố chính thức, gửi Email/Zalo OA cho tệp cũ, chạy Mega Livestream mở bán và phát Thông cáo báo chí (nếu có).",
        "Tung ưu đãi giới hạn cho tuần đầu tiên (Early Bird Offer) để tạo động lực mua ngay."
      ]
    },
    {
      "stepTitle": "Lập kế hoạch Giai đoạn 3: Duy trì & Mở rộng (Sustain: T+8 đến T+30)",
      "actions": [
        "Thu thập và lan tỏa đánh giá thực tế của những người mua đầu tiên (UGC/Review) để thuyết phục nhóm khách hàng thận trọng.",
        "Phân tích dữ liệu tuần đầu để tối ưu lại thông điệp quảng cáo và xử lý các thắc mắc thường gặp (FAQ) của khách hàng."
      ]
    },
    {
      "stepTitle": "Đào tạo nội bộ và Thiết lập Bảng điều phối (Launch Checklist)",
      "actions": [
        "Trang bị Bộ tài liệu bán hàng (Battlecard, FAQ, Kịch bản tư vấn) cho đội Sales và CSKH trước ngày ra mắt ít nhất 5 ngày.",
        "Gắn KPI cụ thể cho từng giai đoạn (Waitlist Leads -> Launch Orders -> Review Count) và phân công người chịu trách nhiệm từng đầu việc."
      ]
    }
  ],
  "rules": [
    "Quy tắc Tận dụng Tệp ấm trước: Ưu tiên giới thiệu sản phẩm mới cho khách hàng đã từng mua/quan tâm (Email, Zalo, Group) trước khi chi ngân sách lớn chạy quảng cáo tệp lạnh.",
    "Quy tắc Đếm ngược T-Minus: Mọi đầu việc sản xuất (ảnh, video, landing page, kho vận) phải khóa hoàn thiện trước ngày Launch tối thiểu 3 ngày (T-3).",
    "Quy tắc Đồng bộ Kho vận - Truyền thông: Không chạy chiến dịch bùng nổ khi lượng hàng tồn kho khả dụng chưa đáp ứng đủ dự báo tuần đầu."
  ],
  "pitfalls": [
    "Chỉ tập trung làm rầm rộ đúng ngày Launch rồi bỏ mặc sản phẩm từ tuần thứ 2 trở đi.",
    "Quên đào tạo đội Sales/CSKH và đồng bộ tồn kho khiến khách nhắn tin hỏi mua nhưng nhân viên không nắm thông tin ưu đãi.",
    "Truyền thông khi chưa có giấy phép/công bố sản phẩm đối với nhóm hàng mỹ phẩm, thực phẩm chức năng."
  ],
  "checklist": [
    "Bản Messaging House (Thông điệp chủ đạo, 3 trụ cột giá trị, Điểm khác biệt).",
    "Timeline GTM chi tiết 3 giai đoạn (Teasing - Launch - Sustain) theo mốc T-Minus.",
    "Bảng phân bổ Kênh truyền thông, Ngân sách và KPI từng giai đoạn.",
    "Checklist sẵn sàng trước giờ G (Pháp lý, Landing Page, Kho vận, Tài liệu Sales/CSKH)."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
