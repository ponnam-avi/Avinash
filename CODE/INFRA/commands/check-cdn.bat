@echo off
setlocal enabledelayedexpansion

set "domains=app.masstrackit.com content.nrg.com de-content.nrg.com east-api.directenergy.com esign.nrg.com manage.nrg.com m-api.directenergy.com m-api.discountpowertx.com my.discountpowertx.com shop.picknrg.com signup-east.greenmountain.com signup.greenmountain.com texas.my.xoomenergy.com texas.xoomenergy.com webapi.nrg.com www.businessportal.greenmountain.com www.cirroenergy.com www.greenmountainenergy.com www.mystream.com www.nrg.com www.picknrg.com www.xoomenergy.com agencyportal.nrg.com bccd.reliant.com confirm.cirroenergy.com confirm.directenergy.com confirm.discountpowertx.com confirm.greenmountainenergy.com confirm.mystream.com confirm.reliant.com confirm.xoomenergy.com documents.nrg.com extsvc1.nrg.com extsvc2.nrg.com io.nrg.com myaccount.reliant.com my.reliant.com oneapp.nrg.com service.nrg.com sms.nrg.com www.onlinecharts.net www.startelectricity.com"

for %%d in (%domains%) do (
    set "ip=N/A"
    set "server=N/A"
    set "xcdn=N/A"
    set "imperva=NO"
    set "cloudfront=NO"

    for /f "tokens=*" %%l in ('curl -vkI https://%%d 2^>^&1') do (
        set "line=%%l"

        echo !line! | findstr /i "Connected to" >nul 2>&1
        if not errorlevel 1 (
            for /f "tokens=5" %%i in ("!line!") do (
                set "ip=%%i"
                set "ip=!ip:(=!"
                set "ip=!ip:)=!"
            )
        )

        echo !line! | findstr /i "< server:" >nul 2>&1
        if not errorlevel 1 (
            for /f "tokens=1* delims=:" %%i in ("!line!") do set "server=%%j"
            set "server=!server:~1!"
        )

        echo !line! | findstr /i "X-CDN:" >nul 2>&1
        if not errorlevel 1 (
            for /f "tokens=1* delims=:" %%i in ("!line!") do set "xcdn=%%j"
            set "xcdn=!xcdn:~1!"
            set "imperva=YES"
        )

        echo !line! | findstr /i "X-Iinfo X-Check-Cacheable" >nul 2>&1
        if not errorlevel 1 set "imperva=YES"

        echo !line! | findstr /i "X-Amz-Cf-Id cloudfront" >nul 2>&1
        if not errorlevel 1 set "cloudfront=YES"
    )

    echo.
    echo Domain     : %%d
    echo IP Address : !ip!
    echo Server     : !server!
    echo X-CDN      : !xcdn!
    echo Imperva    : !imperva!
    echo CloudFront : !cloudfront!
    echo --------------------------------------------------
)

pause
