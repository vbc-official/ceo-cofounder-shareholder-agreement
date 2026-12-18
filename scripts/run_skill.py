#!/usr/bin/env python3
"""Python runner and input validator for ceo-cofounder-shareholder-agreement."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "484",
  "slug": "ceo-cofounder-shareholder-agreement",
  "title": "Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)",
  "description": "Xây dựng khung Thỏa thuận cổ đông sáng lập (Shareholders' Agreement - SHA) bảo vệ công ty khỏi rủi ro đồng sáng lập bỏ cuộc sớm, bế tắc biểu quyết và tranh chấp chuyển nhượng cổ phần khi gọi vốn.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh sách cổ đông sáng lập & Tỷ lệ dự kiến",
      "detail": "Họ tên vai trò từng người, vốn góp tiền mặt, tài sản trí tuệ hoặc công sức đóng góp."
    },
    {
      "field": "Cam kết thời gian & Vai trò điều hành",
      "detail": "Ai làm toàn thời gian (Full-time), ai làm bán thời gian hoặc cố vấn, mức lương giai đoạn đầu."
    },
    {
      "field": "Kế hoạch gọi vốn 24 tháng",
      "detail": "Dự kiến có phát hành cổ phần mới cho nhà đầu tư hoặc lập quỹ ESOP cho nhân sự chủ chốt hay không."
    },
    {
      "field": "Kịch bản rút lui & Giải quyết bế tắc",
      "detail": "Mong muốn xử lý thế nào nếu một người nghỉ việc sau 6 tháng hoặc 2 bên bất đồng 50-50."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chốt cấu trúc sở hữu công bằng và Quỹ ESOP dự phòng",
      "actions": [
        "Định lượng đóng góp của từng co-founder (Ý tưởng, Vốn tiền mặt, Thời gian toàn thời gian, Mạng lưới/Chuyên môn) để phân chia tỷ lệ cổ phần hợp lý, tránh chia đều 50-50 hoặc 33-33-33 cảm tính.",
        "Thống nhất trích trước một tỷ lệ quỹ cổ phần thưởng nhân viên (ESOP, thường 10%-15%) ngay từ đầu hoặc trước vòng gọi vốn."
      ]
    },
    {
      "stepTitle": "Thiết kế cơ chế Founder Vesting (Trao quyền theo thời gian) và Cliff",
      "actions": [
        "Áp dụng lịch Vesting chuẩn 4 năm kèm thời gian thử thách Cliff 1 năm (nếu co-founder rời đi trước 12 tháng đầu sẽ không được giữ cổ phần hoặc phải bán lại toàn bộ theo mệnh giá).",
        "Quy định rõ cơ chế Good Leaver (nghỉ vì lý do bất khả kháng/thỏa thuận) và Bad Leaver (vi phạm nghiêm trọng, bỏ việc ngang, cạnh tranh trực tiếp) để định giá mua lại phần cổ phần chưa vest/đã vest."
      ]
    },
    {
      "stepTitle": "Quy định cơ chế chuyển nhượng và bảo vệ cổ đông (ROFR, Tag/Drag-along)",
      "actions": [
        "Thiết lập Quyền ưu tiên mua trước (ROFR): cổ đông muốn bán cổ phần cho bên ngoài phải chào bán cho các cổ đông hiện hữu trước với cùng điều kiện.",
        "Đưa vào điều khoản Quyền bán theo (Tag-along) bảo vệ cổ đông thiểu số và Quyền kéo theo (Drag-along) đảm bảo cổ đông đa số không bị cản trở khi có thương vụ M&A."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế giải quyết bế tắc (Deadlock) và Bảo mật/Không cạnh tranh",
      "actions": [
        "Liệt kê các vấn đề trọng yếu cần tỷ lệ biểu quyết đặc biệt (Reserved Matters) và cơ chế phá vỡ bế tắc (hòa giải, quyền quyết định của Chủ tịch, hoặc cơ chế mua lại Russian Roulette / Texas Shootout).",
        "Bổ sung cam kết bảo mật, chuyển giao 100% quyền SHTT sản phẩm về pháp nhân công ty và điều khoản không cạnh tranh (Non-compete) hợp pháp."
      ]
    },
    {
      "stepTitle": "Đồng bộ Thỏa thuận cổ đông (SHA) với Điều lệ công ty",
      "actions": [
        "Rà soát các điều khoản trong SHA để đảm bảo không trái quy định bắt buộc của Luật Doanh nghiệp 2020 (đặc biệt lưu ý cách thực thi cơ chế mua lại cổ phần tại Việt Nam).",
        "Chuyển hóa các điều khoản cốt lõi về tỷ lệ biểu quyết, hạn chế chuyển nhượng vào Điều lệ công ty để tăng hiệu lực pháp lý."
      ]
    }
  ],
  "rules": [
    "Lịch Vesting tiêu chuẩn: 4 năm (48 tháng) với 1-year Cliff (25% mở khóa sau 12 tháng đầu, 75% còn lại mở khóa đều hàng tháng/quý trong 36 tháng tiếp theo).",
    "Ngưỡng biểu quyết theo Luật Doanh nghiệp 2020 (CTCP): >= 50% (hoặc > 50% tùy Điều lệ) cho quyết định thường; >= 65% cho các vấn đề trọng yếu (sửa Điều lệ, bán tài sản >= 35%, tổ chức lại).",
    "Nguyên tắc chuyển giao SHTT: 100% mã nguồn, thiết kế, thương hiệu do co-founder tạo ra cho dự án phải ký văn bản xác nhận thuộc sở hữu của Công ty."
  ],
  "pitfalls": [
    "Chia cổ phần 50-50 mà không có cơ chế giải quyết bế tắc (Deadlock), dẫn đến công ty tê liệt hoàn toàn khi 2 founder bất đồng.",
    "Không có điều khoản Vesting và Leaver, dẫn đến một founder rời bỏ công ty sau 3 tháng vẫn giữ 30% cổ phần và không nhà đầu tư nào dám rót vốn.",
    "Copy nguyên mẫu SHA nước ngoài (Delaware/Singapore) mà không điều chỉnh theo Luật Doanh nghiệp Việt Nam khiến điều khoản mua lại cổ phần vô hiệu khi ra tòa."
  ],
  "checklist": [
    "Bản dự thảo Khung điều khoản chính của Thỏa thuận cổ đông sáng lập (SHA Term Sheet).",
    "Bảng tính phân bổ cổ phần ban đầu (Cap Table) kèm lịch Vesting 4 năm và quỹ ESOP.",
    "Danh mục các vấn đề trọng yếu cần phê duyệt đặc biệt (Reserved Matters) và cơ chế xử lý Deadlock.",
    "Checklist các điều khoản cần đồng bộ vào Điều lệ công ty trước khi gửi luật sư rà soát ký kết."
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
