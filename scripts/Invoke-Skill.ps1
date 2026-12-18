<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-product-launch-gtm-plan.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-product-launch-gtm-plan'
)

$ErrorActionPreference = 'Stop'
$SkillId = '169'
$SkillSlug = 'mkt-product-launch-gtm-plan'
$RepoUrl = 'https://github.com/vbc-official/mkt-product-launch-gtm-plan.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin sản phẩm mới'; Detail = 'Tên sản phẩm, điểm cải tiến nổi bật, giá bán dự kiến, ngày mở bán chính thức (Launch Date).' },
    @{ Field = 'Khách hàng mục tiêu & Mục tiêu số'; Detail = 'Tệp khách hàng tiên phong (Early Adopters) và mục tiêu đơn hàng/doanh thu/lead trong 30 ngày đầu.' },
    @{ Field = 'Ngân sách & Kênh sẵn có'; Detail = 'Ngân sách marketing dự kiến, tệp khách hàng cũ (CRM/Email/Zalo) và các kênh đang vận hành.' },
    @{ Field = 'Tình trạng pháp lý sản phẩm'; Detail = 'Đã hoàn tất công bố chất lượng, tem nhãn, đăng ký bản quyền/nhãn hiệu hay chưa.' }
)
$Checklist = @(
    'Bản Messaging House (Thông điệp chủ đạo, 3 trụ cột giá trị, Điểm khác biệt).',
    'Timeline GTM chi tiết 3 giai đoạn (Teasing - Launch - Sustain) theo mốc T-Minus.',
    'Bảng phân bổ Kênh truyền thông, Ngân sách và KPI từng giai đoạn.',
    'Checklist sẵn sàng trước giờ G (Pháp lý, Landing Page, Kho vận, Tài liệu Sales/CSKH).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập kế hoạch truyền thông ra mắt sản phẩm mới (Go-To-Market)'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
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
