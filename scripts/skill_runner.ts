import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
