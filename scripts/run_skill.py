#!/usr/bin/env python3
"""Python runner and input validator for mkt-product-launch-gtm-plan."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
