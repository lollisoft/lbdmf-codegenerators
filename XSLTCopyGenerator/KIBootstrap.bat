@echo off
setlocal EnableDelayedExpansion

echo Creating directories and generating XSL files...

:: Root Solution
call :WriteXsl "lbDMFManager.sln.xsl" "lbDMFManager.sln"

:: Project Files (.csproj)
call :WriteXsl "lbDMFManager.Blazor.Server\lbDMFManager.Blazor.Server.csproj.xsl" "lbDMFManager.Blazor.Server\lbDMFManager.Blazor.Server.csproj"
call :WriteXsl "lbDMFManager.E2E.Tests\lbDMFManager.E2E.Tests.csproj.xsl" "lbDMFManager.E2E.Tests\lbDMFManager.E2E.Tests.csproj"
call :WriteXsl "lbDMFManager.MiddleTier\lbDMFManager.MiddleTier.csproj.xsl" "lbDMFManager.MiddleTier\lbDMFManager.MiddleTier.csproj"
call :WriteXsl "lbDMFManager.Module\lbDMFManager.Module.csproj.xsl" "lbDMFManager.Module\lbDMFManager.Module.csproj"
call :WriteXsl "lbDMFManager.WebApi\lbDMFManager.WebApi.csproj.xsl" "lbDMFManager.WebApi\lbDMFManager.WebApi.csproj"
call :WriteXsl "lbDMFManager.Win\lbDMFManager.Win.csproj.xsl" "lbDMFManager.Win\lbDMFManager.Win.csproj"

:: lbDMFManager.Blazor.Server
call :WriteXsl "lbDMFManager.Blazor.Server\BlazorApplication.cs.xsl" "lbDMFManager.Blazor.Server\BlazorApplication.cs"
call :WriteXsl "lbDMFManager.Blazor.Server\BlazorModule.cs.xsl" "lbDMFManager.Blazor.Server\BlazorModule.cs"
call :WriteXsl "lbDMFManager.Blazor.Server\Program.cs.xsl" "lbDMFManager.Blazor.Server\Program.cs"
call :WriteXsl "lbDMFManager.Blazor.Server\Startup.cs.xsl" "lbDMFManager.Blazor.Server\Startup.cs"
call :WriteXsl "lbDMFManager.Blazor.Server\Services\CircuitHandlerProxy.cs.xsl" "lbDMFManager.Blazor.Server\Services\CircuitHandlerProxy.cs"
call :WriteXsl "lbDMFManager.Blazor.Server\Services\ProxyHubConnectionHandler.cs.xsl" "lbDMFManager.Blazor.Server\Services\ProxyHubConnectionHandler.cs"

:: lbDMFManager.E2E.Tests
call :WriteXsl "lbDMFManager.E2E.Tests\Tests.cs.xsl" "lbDMFManager.E2E.Tests\Tests.cs"

:: lbDMFManager.MiddleTier
call :WriteXsl "lbDMFManager.MiddleTier\Program.cs.xsl" "lbDMFManager.MiddleTier\Program.cs"
call :WriteXsl "lbDMFManager.MiddleTier\Startup.cs.xsl" "lbDMFManager.MiddleTier\Startup.cs"
call :WriteXsl "lbDMFManager.MiddleTier\JWT\JwtTokenProviderService.cs.xsl" "lbDMFManager.MiddleTier\JWT\JwtTokenProviderService.cs"
call :WriteXsl "lbDMFManager.MiddleTier\JWT\WebApiAuthenticationController.cs.xsl" "lbDMFManager.MiddleTier\JWT\WebApiAuthenticationController.cs"

:: lbDMFManager.Module
call :WriteXsl "lbDMFManager.Module\LbDmfExporter.cs.xsl" "lbDMFManager.Module\LbDmfExporter.cs"
call :WriteXsl "lbDMFManager.Module\Module.cs.xsl" "lbDMFManager.Module\Module.cs"
call :WriteXsl "lbDMFManager.Module\DatabaseUpdate\Updater.cs.xsl" "lbDMFManager.Module\DatabaseUpdate\Updater.cs"
call :WriteXsl "lbDMFManager.Module\Services\CustomAuthenticationProvider.cs.xsl" "lbDMFManager.Module\Services\CustomAuthenticationProvider.cs"

:: lbDMFManager.Module\BusinessObjects (Single Entity Template + Core Contexts)
call :WriteXsl "lbDMFManager.Module\BusinessObjects\actions.cs.xsl" "lbDMFManager.Module\BusinessObjects\actions.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\actions.Designer.cs.xsl" "lbDMFManager.Module\BusinessObjects\actions.Designer.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\ApplicationUser.cs.xsl" "lbDMFManager.Module\BusinessObjects\ApplicationUser.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\ApplicationUserLoginInfo.cs.xsl" "lbDMFManager.Module\BusinessObjects\ApplicationUserLoginInfo.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\DesignTimeAuditDbContextFactory.cs.xsl" "lbDMFManager.Module\BusinessObjects\DesignTimeAuditDbContextFactory.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\DesignTimeDbContextFactory.cs.xsl" "lbDMFManager.Module\BusinessObjects\DesignTimeDbContextFactory.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\lbDMFManagerDbContext.cs.xsl" "lbDMFManager.Module\BusinessObjects\lbDMFManagerDbContext.cs"
call :WriteXsl "lbDMFManager.Module\BusinessObjects\lbDMFManagerEFCoreDbContext.Generated.cs.xsl" "lbDMFManager.Module\BusinessObjects\lbDMFManagerEFCoreDbContext.Generated.cs"

:: lbDMFManager.WebApi
call :WriteXsl "lbDMFManager.WebApi\Program.cs.xsl" "lbDMFManager.WebApi\Program.cs"
call :WriteXsl "lbDMFManager.WebApi\Startup.cs.xsl" "lbDMFManager.WebApi\Startup.cs"
call :WriteXsl "lbDMFManager.WebApi\API\Reports\ReportController.cs.xsl" "lbDMFManager.WebApi\API\Reports\ReportController.cs"
call :WriteXsl "lbDMFManager.WebApi\API\Security\AuthenticationController.cs.xsl" "lbDMFManager.WebApi\API\Security\AuthenticationController.cs"
call :WriteXsl "lbDMFManager.WebApi\API\Security\JwtTokenProviderService.cs.xsl" "lbDMFManager.WebApi\API\Security\JwtTokenProviderService.cs"

:: lbDMFManager.Win
call :WriteXsl "lbDMFManager.Win\Program.cs.xsl" "lbDMFManager.Win\Program.cs"
call :WriteXsl "lbDMFManager.Win\Startup.cs.xsl" "lbDMFManager.Win\Startup.cs"
call :WriteXsl "lbDMFManager.Win\WinApplication.cs.xsl" "lbDMFManager.Win\WinApplication.cs"
call :WriteXsl "lbDMFManager.Win\WinModule.cs.xsl" "lbDMFManager.Win\WinModule.cs"
call :WriteXsl "lbDMFManager.Win\XafSplashScreen.cs.xsl" "lbDMFManager.Win\XafSplashScreen.cs"
call :WriteXsl "lbDMFManager.Win\XafSplashScreen.Designer.cs.xsl" "lbDMFManager.Win\XafSplashScreen.Designer.cs"

echo Done! All XSL template files have been created.
pause
goto :eof

:WriteXsl
set "filepath=%~1"
set "tplname=%~2"
for %%I in ("%filepath%") do if not exist "%%~dpI" mkdir "%%~dpI"
(
echo ^<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl"^>
echo ^<xsl:import href="exsl.xsl"/^>
echo.
echo ^<xsl:template name="%tplname%"^>
echo ^<xsl:param name="ApplicationID"/^>^<xsl:param name="ApplicationName"/^>
echo .
echo ^</xsl:template^>
echo ^</xsl:stylesheet^>
) > "%filepath%"
goto :eof
