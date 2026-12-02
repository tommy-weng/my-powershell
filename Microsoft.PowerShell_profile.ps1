# Location: C:\Users\Administrator\Documents\WindowsPowerShell

function download {
    param($url, $name)

    if ($url -and $name) {
        Invoke-WebRequest $url -Proxy "http://localhost:7893" -OutFile $name
    }else{
        Write-Host "请输入地址和包名"
    }
}

function dl {
    param(
        [Parameter(Mandatory = $true, HelpMessage = "下载地址")]
        [string]$url,

        # 包名改为可选
        [string]$name,

        [string]$Proxy = "http://localhost:7893"
    )

    # url 必填校验（防空字符串）
    if ([string]::IsNullOrWhiteSpace($url)) {
        Write-Warning "请输入下载地址"
        return $false
    }

    # 如果没传 name，则从 url 尾部提取
    if ([string]::IsNullOrWhiteSpace($name)) {
        # 去掉查询字符串和锚点，再取最后一段路径
        $cleanUrl = $url -replace '[?#].*$', ''
        $name = ($cleanUrl -split '/')[-1]

        # 兜底：如果 url 以 / 结尾或提取为空，给个默认名
        if ([string]::IsNullOrWhiteSpace($name)) {
            $name = "download_" + (Get-Date -Format "yyyyMMddHHmmss")
        }

        Write-Host "未指定包名，自动使用: $name" -ForegroundColor Yellow
    }

    try {
        Write-Host "开始下载: $url -> $name" -ForegroundColor Cyan
        Invoke-WebRequest -Uri $url -Proxy $Proxy -OutFile $name -ErrorAction Stop
        Write-Host "下载完成: $name" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Warning "下载失败: $($_.Exception.Message)"
        return $false
    }
}