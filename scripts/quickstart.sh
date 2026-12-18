#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="484"
SKILL_SLUG="ceo-cofounder-shareholder-agreement"
REPO_URL="https://github.com/vbc-official/ceo-cofounder-shareholder-agreement.git"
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
  printf '  - %s: %s\n' "Danh sách cổ đông sáng lập & Tỷ lệ dự kiến" "Họ tên vai trò từng người, vốn góp tiền mặt, tài sản trí tuệ hoặc công sức đóng góp."
  printf '  - %s: %s\n' "Cam kết thời gian & Vai trò điều hành" "Ai làm toàn thời gian (Full-time), ai làm bán thời gian hoặc cố vấn, mức lương giai đoạn đầu."
  printf '  - %s: %s\n' "Kế hoạch gọi vốn 24 tháng" "Dự kiến có phát hành cổ phần mới cho nhà đầu tư hoặc lập quỹ ESOP cho nhân sự chủ chốt hay không."
  printf '  - %s: %s\n' "Kịch bản rút lui & Giải quyết bế tắc" "Mong muốn xử lý thế nào nếu một người nghỉ việc sau 6 tháng hoặc 2 bên bất đồng 50-50."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản dự thảo Khung điều khoản chính của Thỏa thuận cổ đông sáng lập (SHA Term Sheet)."
  printf '%s\n' "2. [ ] Bảng tính phân bổ cổ phần ban đầu (Cap Table) kèm lịch Vesting 4 năm và quỹ ESOP."
  printf '%s\n' "3. [ ] Danh mục các vấn đề trọng yếu cần phê duyệt đặc biệt (Reserved Matters) và cơ chế xử lý Deadlock."
  printf '%s\n' "4. [ ] Checklist các điều khoản cần đồng bộ vào Điều lệ công ty trước khi gửi luật sư rà soát ký kết."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Chốt cấu trúc sở hữu công bằng và Quỹ ESOP dự phòng"
  printf '   - %s\n' "Định lượng đóng góp của từng co-founder (Ý tưởng, Vốn tiền mặt, Thời gian toàn thời gian, Mạng lưới/Chuyên môn) để phân chia tỷ lệ cổ phần hợp lý, tránh chia đều 50-50 hoặc 33-33-33 cảm tính."
  printf '   - %s\n' "Thống nhất trích trước một tỷ lệ quỹ cổ phần thưởng nhân viên (ESOP, thường 10%-15%) ngay từ đầu hoặc trước vòng gọi vốn."
  printf '%s\n' "2. Thiết kế cơ chế Founder Vesting (Trao quyền theo thời gian) và Cliff"
  printf '   - %s\n' "Áp dụng lịch Vesting chuẩn 4 năm kèm thời gian thử thách Cliff 1 năm (nếu co-founder rời đi trước 12 tháng đầu sẽ không được giữ cổ phần hoặc phải bán lại toàn bộ theo mệnh giá)."
  printf '   - %s\n' "Quy định rõ cơ chế Good Leaver (nghỉ vì lý do bất khả kháng/thỏa thuận) và Bad Leaver (vi phạm nghiêm trọng, bỏ việc ngang, cạnh tranh trực tiếp) để định giá mua lại phần cổ phần chưa vest/đã vest."
  printf '%s\n' "3. Quy định cơ chế chuyển nhượng và bảo vệ cổ đông (ROFR, Tag/Drag-along)"
  printf '   - %s\n' "Thiết lập Quyền ưu tiên mua trước (ROFR): cổ đông muốn bán cổ phần cho bên ngoài phải chào bán cho các cổ đông hiện hữu trước với cùng điều kiện."
  printf '   - %s\n' "Đưa vào điều khoản Quyền bán theo (Tag-along) bảo vệ cổ đông thiểu số và Quyền kéo theo (Drag-along) đảm bảo cổ đông đa số không bị cản trở khi có thương vụ M&A."
  printf '%s\n' "4. Thiết lập cơ chế giải quyết bế tắc (Deadlock) và Bảo mật/Không cạnh tranh"
  printf '   - %s\n' "Liệt kê các vấn đề trọng yếu cần tỷ lệ biểu quyết đặc biệt (Reserved Matters) và cơ chế phá vỡ bế tắc (hòa giải, quyền quyết định của Chủ tịch, hoặc cơ chế mua lại Russian Roulette / Texas Shootout)."
  printf '   - %s\n' "Bổ sung cam kết bảo mật, chuyển giao 100% quyền SHTT sản phẩm về pháp nhân công ty và điều khoản không cạnh tranh (Non-compete) hợp pháp."
  printf '%s\n' "5. Đồng bộ Thỏa thuận cổ đông (SHA) với Điều lệ công ty"
  printf '   - %s\n' "Rà soát các điều khoản trong SHA để đảm bảo không trái quy định bắt buộc của Luật Doanh nghiệp 2020 (đặc biệt lưu ý cách thực thi cơ chế mua lại cổ phần tại Việt Nam)."
  printf '   - %s\n' "Chuyển hóa các điều khoản cốt lõi về tỷ lệ biểu quyết, hạn chế chuyển nhượng vào Điều lệ công ty để tăng hiệu lực pháp lý."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Lịch Vesting tiêu chuẩn: 4 năm (48 tháng) với 1-year Cliff (25% mở khóa sau 12 tháng đầu, 75% còn lại mở khóa đều hàng tháng/quý trong 36 tháng tiếp theo)."
  printf '  * %s\n' "Ngưỡng biểu quyết theo Luật Doanh nghiệp 2020 (CTCP): >= 50% (hoặc > 50% tùy Điều lệ) cho quyết định thường; >= 65% cho các vấn đề trọng yếu (sửa Điều lệ, bán tài sản >= 35%, tổ chức lại)."
  printf '  * %s\n' "Nguyên tắc chuyển giao SHTT: 100% mã nguồn, thiết kế, thương hiệu do co-founder tạo ra cho dự án phải ký văn bản xác nhận thuộc sở hữu của Công ty."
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
