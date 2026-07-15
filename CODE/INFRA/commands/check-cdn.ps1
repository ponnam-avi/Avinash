$domains = @(
    "https://app.masstrackit.com",
    "https://content.nrg.com",
    "https://de-content.nrg.com",
    "https://east-api.directenergy.com",
    "https://esign.nrg.com",
    "https://manage.nrg.com",
    "https://m-api.directenergy.com",
    "https://m-api.discountpowertx.com",
    "https://my.discountpowertx.com",
    "https://shop.picknrg.com",
    "https://signup-east.greenmountain.com",
    "https://signup.greenmountain.com",
    "https://texas.my.xoomenergy.com",
    "https://texas.xoomenergy.com",
    "https://webapi.nrg.com",
    "https://www.businessportal.greenmountain.com",
    "https://www.cirroenergy.com",
    "https://www.greenmountainenergy.com",
    "https://www.mystream.com",
    "https://www.nrg.com",
    "https://www.picknrg.com",
    "https://www.xoomenergy.com",
    "https://agencyportal.nrg.com",
    "https://bccd.reliant.com",
    "https://confirm.cirroenergy.com",
    "https://confirm.directenergy.com",
    "https://confirm.discountpowertx.com",
    "https://confirm.greenmountainenergy.com",
    "https://confirm.mystream.com",
    "https://confirm.reliant.com",
    "https://confirm.xoomenergy.com",
    "https://documents.nrg.com",
    "https://extsvc1.nrg.com",
    "https://extsvc2.nrg.com",
    "https://io.nrg.com",
    "https://myaccount.reliant.com",
    "https://my.reliant.com",
    "https://oneapp.nrg.com",
    "https://service.nrg.com",
    "https://sms.nrg.com",
    "https://www.onlinecharts.net",
    "https://www.startelectricity.com"
)

foreach ($domain in $domains) {
    $raw = curl -vkI $domain 2>&1

    # Extract IP address
    $ipMatch = $raw | Select-String "Connected to \S+ \(([0-9a-fA-F:.]+)\)"
    $ip = if ($ipMatch) { $ipMatch.Matches[0].Groups[1].Value } else { "N/A" }

    # Extract Server header
    $serverMatch = $raw | Select-String "(?i)^[<*]\s*[Ss]erver:\s*(.+)"
    $server = if ($serverMatch) { $serverMatch.Matches[0].Groups[1].Value.Trim() } else { "N/A" }

    # Imperva detection
    $xcdnMatch = $raw | Select-String "(?i)X-CDN:\s*(.+)"
    $xcdn = if ($xcdnMatch) { $xcdnMatch.Matches[0].Groups[1].Value.Trim() } else { "N/A" }
    $imperva = if (($raw | Select-String "(?i)X-Iinfo:|(?i)X-CDN:\s*Imperva|(?i)X-Check-Cacheable:")) { "YES" } else { "NO" }

    # CloudFront detection
    $cloudfront = if (($raw | Select-String "(?i)X-Amz-Cf-Id:|(?i)cloudfront")) { "YES" } else { "NO" }

    # Print formatted output
    $hostname = $domain -replace "https?://"
    Write-Host ""
    Write-Host "Domain     : $hostname" -ForegroundColor Cyan
    Write-Host "IP Address : $ip"
    Write-Host "Server     : $server"
    Write-Host "X-CDN      : $xcdn"
    Write-Host "Imperva    : $imperva"
    Write-Host "CloudFront : $cloudfront"
    Write-Host ("-" * 50)
}
