<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-cofounder-shareholder-agreement.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-cofounder-shareholder-agreement'
)

$ErrorActionPreference = 'Stop'
$SkillId = '484'
$SkillSlug = 'ceo-cofounder-shareholder-agreement'
$RepoUrl = 'https://github.com/vbc-official/ceo-cofounder-shareholder-agreement.git'

$RequiredInputs = @(
    @{ Field = 'Danh sách cổ đông sáng lập & Tỷ lệ dự kiến'; Detail = 'Họ tên vai trò từng người, vốn góp tiền mặt, tài sản trí tuệ hoặc công sức đóng góp.' },
    @{ Field = 'Cam kết thời gian & Vai trò điều hành'; Detail = 'Ai làm toàn thời gian (Full-time), ai làm bán thời gian hoặc cố vấn, mức lương giai đoạn đầu.' },
    @{ Field = 'Kế hoạch gọi vốn 24 tháng'; Detail = 'Dự kiến có phát hành cổ phần mới cho nhà đầu tư hoặc lập quỹ ESOP cho nhân sự chủ chốt hay không.' },
    @{ Field = 'Kịch bản rút lui & Giải quyết bế tắc'; Detail = 'Mong muốn xử lý thế nào nếu một người nghỉ việc sau 6 tháng hoặc 2 bên bất đồng 50-50.' }
)
$Checklist = @(
    'Bản dự thảo Khung điều khoản chính của Thỏa thuận cổ đông sáng lập (SHA Term Sheet).',
    'Bảng tính phân bổ cổ phần ban đầu (Cap Table) kèm lịch Vesting 4 năm và quỹ ESOP.',
    'Danh mục các vấn đề trọng yếu cần phê duyệt đặc biệt (Reserved Matters) và cơ chế xử lý Deadlock.',
    'Checklist các điều khoản cần đồng bộ vào Điều lệ công ty trước khi gửi luật sư rà soát ký kết.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế Thỏa thuận cổ đông sáng lập (Vesting, Deadlock, Tag/Drag-along)'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
