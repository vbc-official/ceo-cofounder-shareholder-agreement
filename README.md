# Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-cofounder-shareholder-agreement` | **Giấy phép:** MIT

Xây dựng khung Thỏa thuận cổ đông sáng lập (Shareholders' Agreement - SHA) bảo vệ công ty khỏi rủi ro đồng sáng lập bỏ cuộc sớm, bế tắc biểu quyết và tranh chấp chuyển nhượng cổ phần khi gọi vốn.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhóm nhà sáng lập (2-5 người) chuẩn bị thành lập công ty hoặc vừa thành lập nhưng mới chỉ có Điều lệ mẫu chung chung.
- Một co-founder có dấu hiệu giảm cam kết hoặc muốn rút lui sớm nhưng vẫn nắm giữ tỷ lệ cổ phần lớn (Dead equity).
- Chuẩn bị đón nhà đầu tư vòng hạt giống (Seed/Angel) và cần chuẩn hóa quyền biểu quyết, quyền ưu tiên mua trước và cơ chế thoái vốn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-cofounder-shareholder-agreement` để thực hiện: Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp 2020 (quyền cổ đông phổ thông, cổ phần ưu đãi biểu quyết, hạn chế chuyển nhượng cổ phần sáng lập trong 3 năm đầu - Điều 120).
- Bộ luật Dân sự 2015 về giao dịch dân sự, thỏa thuận tự nguyện và chế tài vi phạm hợp đồng.
- Thông lệ đầu tư mạo hiểm quốc tế và Việt Nam (Founder Vesting, Good/Bad Leaver, ROFR, Tag-along, Drag-along, Deadlock).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh sách cổ đông sáng lập & Tỷ lệ dự kiến** | Họ tên vai trò từng người, vốn góp tiền mặt, tài sản trí tuệ hoặc công sức đóng góp. |
| **Cam kết thời gian & Vai trò điều hành** | Ai làm toàn thời gian (Full-time), ai làm bán thời gian hoặc cố vấn, mức lương giai đoạn đầu. |
| **Kế hoạch gọi vốn 24 tháng** | Dự kiến có phát hành cổ phần mới cho nhà đầu tư hoặc lập quỹ ESOP cho nhân sự chủ chốt hay không. |
| **Kịch bản rút lui & Giải quyết bế tắc** | Mong muốn xử lý thế nào nếu một người nghỉ việc sau 6 tháng hoặc 2 bên bất đồng 50-50. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Danh sách cổ đông sáng lập & Tỷ lệ dự kiến": "<Họ tên vai trò từng người, vốn góp tiền mặt, tài>",
  "Cam kết thời gian & Vai trò điều hành": "<Ai làm toàn thời gian (Full-time), ai làm bán th>",
  "Kế hoạch gọi vốn 24 tháng": "<Dự kiến có phát hành cổ phần mới cho nhà đầu tư >",
  "Kịch bản rút lui & Giải quyết bế tắc": "<Mong muốn xử lý thế nào nếu một người nghỉ việc >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chốt cấu trúc sở hữu công bằng và Quỹ ESOP dự phòng
  - Định lượng đóng góp của từng co-founder (Ý tưởng, Vốn tiền mặt, Thời gian toàn thời gian, Mạng lưới/Chuyên môn) để phân chia tỷ lệ cổ phần hợp lý, tránh chia đều 50-50 hoặc 33-33-33 cảm tính.
  - Thống nhất trích trước một tỷ lệ quỹ cổ phần thưởng nhân viên (ESOP, thường 10%-15%) ngay từ đầu hoặc trước vòng gọi vốn.

### Bước 2: Thiết kế cơ chế Founder Vesting (Trao quyền theo thời gian) và Cliff
  - Áp dụng lịch Vesting chuẩn 4 năm kèm thời gian thử thách Cliff 1 năm (nếu co-founder rời đi trước 12 tháng đầu sẽ không được giữ cổ phần hoặc phải bán lại toàn bộ theo mệnh giá).
  - Quy định rõ cơ chế Good Leaver (nghỉ vì lý do bất khả kháng/thỏa thuận) và Bad Leaver (vi phạm nghiêm trọng, bỏ việc ngang, cạnh tranh trực tiếp) để định giá mua lại phần cổ phần chưa vest/đã vest.

### Bước 3: Quy định cơ chế chuyển nhượng và bảo vệ cổ đông (ROFR, Tag/Drag-along)
  - Thiết lập Quyền ưu tiên mua trước (ROFR): cổ đông muốn bán cổ phần cho bên ngoài phải chào bán cho các cổ đông hiện hữu trước với cùng điều kiện.
  - Đưa vào điều khoản Quyền bán theo (Tag-along) bảo vệ cổ đông thiểu số và Quyền kéo theo (Drag-along) đảm bảo cổ đông đa số không bị cản trở khi có thương vụ M&A.

### Bước 4: Thiết lập cơ chế giải quyết bế tắc (Deadlock) và Bảo mật/Không cạnh tranh
  - Liệt kê các vấn đề trọng yếu cần tỷ lệ biểu quyết đặc biệt (Reserved Matters) và cơ chế phá vỡ bế tắc (hòa giải, quyền quyết định của Chủ tịch, hoặc cơ chế mua lại Russian Roulette / Texas Shootout).
  - Bổ sung cam kết bảo mật, chuyển giao 100% quyền SHTT sản phẩm về pháp nhân công ty và điều khoản không cạnh tranh (Non-compete) hợp pháp.

### Bước 5: Đồng bộ Thỏa thuận cổ đông (SHA) với Điều lệ công ty
  - Rà soát các điều khoản trong SHA để đảm bảo không trái quy định bắt buộc của Luật Doanh nghiệp 2020 (đặc biệt lưu ý cách thực thi cơ chế mua lại cổ phần tại Việt Nam).
  - Chuyển hóa các điều khoản cốt lõi về tỷ lệ biểu quyết, hạn chế chuyển nhượng vào Điều lệ công ty để tăng hiệu lực pháp lý.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Lịch Vesting tiêu chuẩn: 4 năm (48 tháng) với 1-year Cliff (25% mở khóa sau 12 tháng đầu, 75% còn lại mở khóa đều hàng tháng/quý trong 36 tháng tiếp theo).
- Ngưỡng biểu quyết theo Luật Doanh nghiệp 2020 (CTCP): >= 50% (hoặc > 50% tùy Điều lệ) cho quyết định thường; >= 65% cho các vấn đề trọng yếu (sửa Điều lệ, bán tài sản >= 35%, tổ chức lại).
- Nguyên tắc chuyển giao SHTT: 100% mã nguồn, thiết kế, thương hiệu do co-founder tạo ra cho dự án phải ký văn bản xác nhận thuộc sở hữu của Công ty.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chia cổ phần 50-50 mà không có cơ chế giải quyết bế tắc (Deadlock), dẫn đến công ty tê liệt hoàn toàn khi 2 founder bất đồng.
- [!] Không có điều khoản Vesting và Leaver, dẫn đến một founder rời bỏ công ty sau 3 tháng vẫn giữ 30% cổ phần và không nhà đầu tư nào dám rót vốn.
- [!] Copy nguyên mẫu SHA nước ngoài (Delaware/Singapore) mà không điều chỉnh theo Luật Doanh nghiệp Việt Nam khiến điều khoản mua lại cổ phần vô hiệu khi ra tòa.

### Checklist đầu ra bắt buộc
- [ ] Bản dự thảo Khung điều khoản chính của Thỏa thuận cổ đông sáng lập (SHA Term Sheet).
- [ ] Bảng tính phân bổ cổ phần ban đầu (Cap Table) kèm lịch Vesting 4 năm và quỹ ESOP.
- [ ] Danh mục các vấn đề trọng yếu cần phê duyệt đặc biệt (Reserved Matters) và cơ chế xử lý Deadlock.
- [ ] Checklist các điều khoản cần đồng bộ vào Điều lệ công ty trước khi gửi luật sư rà soát ký kết.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-cofounder-shareholder-agreement.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-cofounder-shareholder-agreement` (Windows) hoặc `~/.gemini/config/plugins/ceo-cofounder-shareholder-agreement` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-cofounder-shareholder-agreement/` vào `.agents/skills/ceo-cofounder-shareholder-agreement` hoặc `.claude/skills/ceo-cofounder-shareholder-agreement`.

### Cấu trúc tệp trong Repository
```text
ceo-cofounder-shareholder-agreement/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-cofounder-shareholder-agreement/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
