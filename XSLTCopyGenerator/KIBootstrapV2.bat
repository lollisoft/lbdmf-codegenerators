@echo off
setlocal EnableDelayedExpansion

:: 1. Root Solution & Master generate.xsl
call :Tpl "XAFSolution.sln.xsl" "exsl.xsl" "XAFSolution.sln"
call :MasterGen

:: 2. Project Directories (2nd Level: Project -> Subfolders handled directly)
call :ProjGen "XAFSolution.Blazor.Server" "BlazorServer" "XAFSolution.Blazor.Server.csproj|BlazorApplication.cs|BlazorModule.cs|Program.cs|Startup.cs|Services/CircuitHandlerProxy.cs|Services/ProxyHubConnectionHandler.cs"
call :ProjGen "XAFSolution.E2E.Tests" "E2ETests" "XAFSolution.E2E.Tests.csproj|Tests.cs"
call :ProjGen "XAFSolution.MiddleTier" "MiddleTier" "XAFSolution.MiddleTier.csproj|Program.cs|Startup.cs|JWT/JwtTokenProviderService.cs|JWT/WebApiAuthenticationController.cs"
call :ProjGen "XAFSolution.Module" "Module" "XAFSolution.Module.csproj|LbDmfExporter.cs|Module.cs|DatabaseUpdate/Updater.cs|Services/CustomAuthenticationProvider.cs|BusinessObjects/actions.cs|BusinessObjects/actions.Designer.cs|BusinessObjects/ApplicationUser.cs|BusinessObjects/ApplicationUserLoginInfo.cs|BusinessObjects/DesignTimeAuditDbContextFactory.cs|BusinessObjects/DesignTimeDbContextFactory.cs|BusinessObjects/XAFSolutionDbContext.cs|BusinessObjects/XAFSolutionEFCoreDbContext.Generated.cs"
call :ProjGen "XAFSolution.WebApi" "WebApi" "XAFSolution.WebApi.csproj|Program.cs|Startup.cs|API/Reports/ReportController.cs|API/Security/AuthenticationController.cs|API/Security/JwtTokenProviderService.cs"
call :ProjGen "XAFSolution.Win" "Win" "XAFSolution.Win.csproj|Program.cs|Startup.cs|WinApplication.cs|WinModule.cs|XafSplashScreen.cs|XafSplashScreen.Designer.cs"

echo Done! All XSL files and 2-level generate.xsl drivers created.
pause
goto :eof

:ProjGen
set "dir=%~1"
set "pfx=%~2"
set "list=%~3"
set "gen=%dir%\generate.xsl"
if not exist "%dir%" mkdir "%dir%"

(
echo ^<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl"^>
echo ^<xsl:import href="../exsl.xsl"/^>
) > "%gen%"

:LoopImp
for /f "tokens=1* delims=|" %%A in ("%list%") do (
    set "rel=%%A"
    set "winrel=!rel:/=\!"
    set "depth=../exsl.xsl"
    if not "!rel!"=="!rel:/=!" set "depth=../../exsl.xsl"
    if not "!rel:API/=!"=="!rel!" set "depth=../../../exsl.xsl"
    set "tname=%pfx%.!rel:/=.!"
    call :Tpl "%dir%\!winrel!.xsl" "!depth!" "!tname!"
    echo ^<xsl:import href="!rel!.xsl"/^> >> "%gen%"
    set "list=%%B"
    if defined list goto :LoopImp
)

(
echo ^<xsl:template name="Gen.%pfx%"^>
echo ^<xsl:param name="ApplicationID"/^>^<xsl:param name="ApplicationName"/^>
) >> "%gen%"

set "list=%~3"
:LoopDoc
for /f "tokens=1* delims=|" %%A in ("%list%") do (
    set "rel=%%A"
    set "tname=%pfx%.!rel:/=.!"
    set "out=!rel:XAFSolution={$ApplicationName}!"
    set "pdir=%dir:XAFSolution={$ApplicationName}%"
    (
    echo ^<exsl:document href="Code/XAFProjects/{$ApplicationName}/%pdir%/!out!" method="text"^>
    echo ^<xsl:call-template name="!tname!"^>^<xsl:with-param name="ApplicationID" select="$ApplicationID"/^>^<xsl:with-param name="ApplicationName" select="$ApplicationName"/^>^</xsl:call-template^>
    echo ^</exsl:document^>
    ) >> "%gen%"
    set "list=%%B"
    if defined list goto :LoopDoc
)

(
echo ^</xsl:template^>
echo ^</xsl:stylesheet^>
) >> "%gen%"
goto :eof

:Tpl
for %%I in ("%~1") do if not exist "%%~dpI" mkdir "%%~dpI"
(
echo ^<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl"^>
echo ^<xsl:import href="%~2"/^>
echo ^<xsl:template name="%~3"^>^<xsl:param name="ApplicationID"/^>^<xsl:param name="ApplicationName"/^>.^</xsl:template^>
echo ^</xsl:stylesheet^>
) > "%~1"
goto :eof

:MasterGen
(
echo ^<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl"^>
echo ^<xsl:import href="exsl.xsl"/^>
echo ^<xsl:import href="XAFSolution.sln.xsl"/^>
for %%D in (Blazor.Server:BlazorServer E2E.Tests:E2ETests MiddleTier:MiddleTier Module:Module WebApi:WebApi Win:Win) do (
    for /f "tokens=1,2 delims=:" %%P in ("%%D") do echo ^<xsl:import href="XAFSolution.%%P/generate.xsl"/^>
)
echo ^<xsl:output method="text" indent="no"/^>
echo ^<xsl:template match="lbDMF"^>
echo ^<xsl:variable name="ApplicationID" select="//lbDMF/@applicationid"/^>
echo ^<xsl:variable name="OrginalApplicationName" select="//lbDMF/applications/application[@ID=$ApplicationID]/@name"/^>
echo ^<xsl:variable name="ApplicationName"^>^<xsl:value-of select="translate($OrginalApplicationName, '-&gt; ', '')"/^>^</xsl:variable^>
echo ^<exsl:document href="Code/XAFProjects/{$ApplicationName}/{$ApplicationName}.sln" method="text"^>
echo ^<xsl:call-template name="XAFSolution.sln"^>^<xsl:with-param name="ApplicationID" select="$ApplicationID"/^>^<xsl:with-param name="ApplicationName" select="$ApplicationName"/^>^</xsl:call-template^>
echo ^</exsl:document^>
for %%T in (BlazorServer E2ETests MiddleTier Module WebApi Win) do (
    echo ^<xsl:call-template name="Gen.%%T"^>^<xsl:with-param name="ApplicationID" select="$ApplicationID"/^>^<xsl:with-param name="ApplicationName" select="$ApplicationName"/^>^</xsl:call-template^>
)
echo ^</xsl:template^>
echo ^</xsl:stylesheet^>
) > "generate.xsl"
goto :eof
