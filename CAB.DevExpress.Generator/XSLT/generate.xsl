<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2026  Lothar Behrens (lothar.behrens@lollisoft.de)

    This library is free software; you can redistribute it and/or
    modify it under the terms of the GNU Lesser General Public
    License as published by the Free Software Foundation; either
    version 2.1 of the License, or (at your option) any later version.

    This library is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
    Lesser General Public License for more details.

    You should have received a copy of the GNU Lesser General Public
    License along with this library; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA


    The author of this work will be reached by e-Mail or paper mail.
    e-Mail: lothar.behrens@lollisoft.de
    p-Mail: Lothar Behrens
            Odenwaldstraße 14
            
            63150 Heusenstamm (germany)
-->
<xsl:import href="exsl.xsl"/>

<xsl:import href="CommonDefinitions/CommonDefinitions.cs.xsl"/>

<xsl:import href="DevExpressSmartClient.sln.xsl"/>
<xsl:import href="release.bat.xsl"/>
<xsl:import href="Build.bat.xsl"/>
<xsl:import href="readme.txt.xsl"/>
<xsl:import href="Shell/Shell.csproj.xsl"/>
<xsl:import href="Shell/App.config.xsl"/>
<xsl:import href="Shell/ShellApplication.cs.xsl"/>
<xsl:import href="Shell/ShellForm.cs.xsl"/>
<xsl:import href="Shell/ShellForm.Designer.cs.xsl"/>
<xsl:import href="Shell/ShellForm.resx.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.cs.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.Designer.cs.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.resx.xsl"/>
<xsl:import href="Shell/RibbonSkins.cs.xsl"/>
<xsl:import href="Shell/RibbonWindows.cs.xsl"/>
<xsl:import href="Shell/Skins.cs.xsl"/>
<xsl:import href="Shell/ProfileCatalog.xml.xsl"/>
<xsl:import href="Shell/SkinMenu.cs.xsl"/>
<xsl:import href="Shell/UIElementBuilder.cs.xsl"/>
<xsl:import href="Shell/WindowMenu.cs.xsl"/>
<xsl:import href="Shell/WindowMenuHelper.cs.xsl"/>

<xsl:import href="Shell/Properties/Settings.settings.xsl"/>
<xsl:import href="Shell/Properties/Settings.Designer.cs.xsl"/>
<xsl:import href="Shell/Properties/Resources.resx.xsl"/>
<xsl:import href="Shell/Properties/Resources.Designer.cs.xsl"/>
<xsl:import href="Shell/Properties/AssemblyInfo.cs.xsl"/>

<xsl:import href="Shell/Config/ShellItemsSection.cs.xsl"/>
<xsl:import href="Shell/Config/MenuItemElementCollection.cs.xsl"/>
<xsl:import href="Shell/Config/MenuItemElement.cs.xsl"/>

<xsl:import href="ShellCommon/ShellCommon.csproj.xsl"/>
<xsl:import href="ShellCommon/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="ShellCommon/DesignCollaboration.cs.xsl"/>
<xsl:import href="ShellCommon/IDesignCollaboration.cs.xsl"/>
<xsl:import href="ShellCommon/IScreenCaptureService.cs.xsl"/>
<xsl:import href="ShellCommon/IChangePasswordService.cs.xsl"/>
<xsl:import href="ShellCommon/ChangePasswordService.cs.xsl"/>
<xsl:import href="ShellCommon/LoggingServiceTracer.cs.xsl"/>
<xsl:import href="ShellCommon/IResetPasswordService.cs.xsl"/>
<xsl:import href="ShellCommon/ResetPasswordService.cs.xsl"/>
<xsl:import href="ShellCommon/IRequestAccountService.cs.xsl"/>
<xsl:import href="ShellCommon/RequestAccountService.cs.xsl"/>
<xsl:import href="ShellCommon/ScreenCapture.cs.xsl"/>
<xsl:import href="ShellCommon/ScreenCaptureService.cs.xsl"/>

<xsl:import href="ShellCommon/PerformanceMeasurePoint.cs.xsl"/>
<xsl:import href="ShellCommon/MessagePerformanceMonitor.cs.xsl"/>


<xsl:import href="Common/IShowInShell.cs.xsl"/>
<xsl:import href="Common/DataStoreFactory.cs.xsl"/>
<xsl:import href="Common/Common.csproj.xsl"/>
<xsl:import href="Common/Properties/AssemblyInfo.cs.xsl"/>

<xsl:import href="Security/Security.csproj.xsl"/>
<xsl:import href="Security/DurableIssuedTokenClientCredentials.cs.xsl"/>
<xsl:import href="Security/FileIssuedTokenCache.cs.xsl"/>
<xsl:import href="Security/InMemoryIssuedTokenCache.cs.xsl"/>
<xsl:import href="Security/ISecureCredentials.cs.xsl"/>
<xsl:import href="Security/IssuedTokenCacheBase.cs.xsl"/>
<xsl:import href="Security/IssuedTokenCache.cs.xsl"/>
<xsl:import href="Security/SecureCredentials.cs.xsl"/>
<xsl:import href="Security/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Security/Authorization/AuthorizationRoleProvider.cs.xsl"/>

<xsl:import href="Common/BusinessEntities/Entity.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPOEntity.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPOLightEntity.cs.xsl"/>

<xsl:import href="Common/BusinessEntities/TableEntity.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPOTableEntity.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPOTableLightEntity.cs.xsl"/>

<xsl:import href="Module/Module.csproj.xsl"/>
<xsl:import href="Module/ModuleInit.cs.xsl"/>
<xsl:import href="Module/MaskedTextProvider.cs.xsl"/>
<xsl:import href="Module/GenericDataLayoutCRUDFormView.cs.xsl"/>
<xsl:import href="Module/GenericDataLayoutCRUDFormView.Designer.cs.xsl"/>
<xsl:import href="Module/GenericDataLayoutCRUDFormView.resx.xsl"/>

<xsl:import href="Module/Reports/IReport.cs.xsl"/>
<xsl:import href="Module/Reports/ReportService.cs.xsl"/>
<xsl:import href="Module/Reports/Report.cs.xsl"/>
<xsl:import href="Module/Reports/Report.resx.xsl"/>
<xsl:import href="Module/Reports/Report.Designer.cs.xsl"/>

<xsl:import href="Module/Constants/CommandNames.cs.xsl"/>
<xsl:import href="Module/Constants/EventNames.cs.xsl"/>
<xsl:import href="Module/Constants/ExtensionSiteNames.cs.xsl"/>
<xsl:import href="Module/Constants/SmartPartNames.cs.xsl"/>
<xsl:import href="Module/Constants/WorkItemStates.cs.xsl"/>
<xsl:import href="Module/Constants/WorkspaceNames.cs.xsl"/>

<xsl:import href="Module/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Module/Properties/Resources.Designer.cs.xsl"/>
<xsl:import href="Module/Properties/Resources.resx.xsl"/>

<xsl:import href="Module/Properties/DataSources/Common.X.datasource.xsl"/>

<xsl:import href="Module/Services/QueuingService.cs.xsl"/>
<xsl:import href="Module/Services/TableService.cs.xsl"/>
<xsl:import href="Module/Services/Service.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerApplication/AboutView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/AboutView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/AboutView.resx.xsl"/>

<xsl:import href="Module/WorkItems/PerApplication/WorkItem.cs.xsl"/>

<!-- Special case. Extend this later. -->
<xsl:import href="Module/WorkItems/PerApplication/QueueController.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/QueueView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/QueueView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/QueueView.resx.xsl"/>

<xsl:import href="Module/WorkItems/PerApplication/CRUDController.cs.xsl"/>


<!-- Per form in application work space. -->
<xsl:import href="Module/WorkItems/PerApplication/View.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/View.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/View.resx.xsl"/>


<xsl:import href="Module/WorkItems/PerApplication/StatisticsBarView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/StatisticsBarView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/StatisticsBarView.resx.xsl"/>

<xsl:import href="Module/WorkItems/PerApplication/UserInfoView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/UserInfoView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerApplication/UserInfoView.resx.xsl"/>

<!-- Per form work space. -->

<xsl:import href="Module/WorkItems/PerForm/PerFormWorkItem.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SummaryView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SummaryView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SummaryView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SummaryController.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerForm/HeaderView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/HeaderView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/HeaderView.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerForm/SimpleCRUDFormView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SimpleCRUDFormView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/SimpleCRUDFormView.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerForm/LayoutCRUDFormView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/LayoutCRUDFormView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/LayoutCRUDFormView.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerForm/PerFormCRUDWorkItem.cs.xsl"/>


<xsl:import href="Module/WorkItems/PerForm/DetailView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/DetailView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/DetailView.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/DetailController.cs.xsl"/>

<xsl:import href="Module/WorkItems/PerForm/CommentsView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/CommentsView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/CommentsView.cs.xsl"/>

<!-- Master Detail Fall. -->
<xsl:import href="Module/WorkItems/PerForm/PerFormMasterDetailView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/PerFormMasterDetailView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/PerFormMasterDetailView.cs.xsl"/>


<!-- Grid Fall. -->
<xsl:import href="Module/WorkItems/PerForm/PerFormGridView.resx.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/PerFormGridView.Designer.cs.xsl"/>
<xsl:import href="Module/WorkItems/PerForm/PerFormGridView.cs.xsl"/>

<!-- New datastore service implementation -->
<xsl:import href="DataStoreService/generate.xsl"/>
<xsl:import href="DataStoreServiceSetup/generate.xsl"/>

<!-- New Sts Service -->
<xsl:import href="StsService.sln.xsl"/>

<xsl:import href="StsService/generate.xsl"/>
<xsl:import href="StsServiceInterface/generate.xsl"/>
<xsl:import href="StsServiceHost/generate.xsl"/>
<xsl:import href="StsServiceSecurity/generate.xsl"/>
<xsl:import href="StsServiceSetup/generate.xsl"/>


<!-- New cross cutting stuff -->
<xsl:import href="Vendor.Common.Logging.sln.xsl"/>
<xsl:import href="Vendor.Common.Logging/generate.xsl"/>

<xsl:import href="Vendor.DatabaseLogging.Service.sln.xsl"/>
<xsl:import href="DBLoggingSvr/generate.xsl"/>

<xsl:output method="text" indent="no"/>

<xsl:variable name="USE_AUTH" select="'yes'"/>
<!-- 
Here in this code generator I am using a net.tcp based STS as a development environment.

The STS is based on http://weblogs.asp.net/cibrax/archive/2008/04/21/federation-over-tcp-with-wcf.aspx
	http://cibrax.me/

The net.tcp binding is created using a custom binding to hook in the STS auth mechanism.

Further research was made with these links in the demo application:
Auth with username token: http://msdn.microsoft.com/en-us/library/ms751480.aspx
Auth Policy: http://stackoverflow.com/questions/5310700/problem-using-custom-principal-and-identity-with-wcf-services
AudienceUri Probleme - Post: http://stackoverflow.com/questions/23724990/trouble-getting-wcf-service-working-unable-to-validate-audienceuri
http://stackoverflow.com/questions/11778658/audienceuris-vs-realm
https://www.google.de/#q=must+a+client+provide+audienceuri
http://msdn.microsoft.com/en-us/library/microsoft.web.services2.security.saml.elementnames.audiencerestrictioncondition.aspx
http://msdn.microsoft.com/de-de/library/vstudio/aa738485%28v=vs.100%29.aspx
Problem / Frage: http://stackoverflow.com/questions/3578560/how-do-i-specify-claim-type-requirements-on-the-service-side-so-they-will-be-obe
Problemloesung im STS: http://stackoverflow.com/questions/1348947/audiencerestriction-in-saml-assertion
Referenzcode, der half: http://referencesource.microsoft.com/#System.IdentityModel/System/IdentityModel/Selectors/SamlSecurityTokenAuthenticator.cs#21
Moegliche Konfiguration: http://msdn.microsoft.com/en-us/library/hh568638%28v=vs.110%29.aspx
Weitere Moeglichkeit?: http://msdn.microsoft.com/en-us/library/hh568654%28v=vs.110%29.aspx
http://social.msdn.microsoft.com/Forums/en-US/d5d0f452-f413-46fb-8308-a79a1ef68414/multiple-values-for-audience-uris
http://msdn.microsoft.com/en-us/library/system.identitymodel.tokens.samlsecuritytokenhandler%28v=vs.110%29.aspx
http://social.msdn.microsoft.com/Forums/vstudio/en-US/c3b12f5a-d2f7-4ca4-b33d-6568621562a7/how-to-investigate-invalid-security-token-error-in-wcf-service?forum=wcf
http://msdn.microsoft.com/en-us/library/aa355062.aspx
http://social.msdn.microsoft.com/Forums/vstudio/en-US/d6dd7ce5-1301-4200-b54a-d84bebc1d077/saml-token-provider?forum=wcf
http://stackoverflow.com/questions/602329/cannot-find-x-509-certificate-using-findbythumbprint
http://social.msdn.microsoft.com/Forums/vstudio/en-US/86ed7974-97d4-4cc8-a965-542a3063aced/no-custom-principal-is-specified-in-the-authorization-context?forum=wcf
Federation Fachartikel: http://msdn.microsoft.com/en-us/library/ms730908%28v=vs.110%29.aspx
SamlSecurityTokenAuthenticator: http://msdn.microsoft.com/en-us/library/system.identitymodel.selectors.samlsecuritytokenauthenticator%28v=vs.110%29.aspx

There researches are stored in the app.config for the STS service host:
http://weblogs.asp.net/cibrax/archive/2008/04/21/federation-over-tcp-with-wcf.aspx
https://github.com/thinktecture
http://stackoverflow.com/questions/6111754/possible-to-have-wcf-sts-with-username-password-and-client-certificate
http://msdn.microsoft.com/en-us/library/dd833059%28v=vs.95%29.aspx
http://cibrax.me/
http://msdn.microsoft.com/en-us/library/aa347793%28v=vs.110%29.aspx
http://www.hanselman.com/blog/BreakingAllTheRulesWithWCF.aspx
http://msdn.microsoft.com/en-us/library/system.servicemodel.configuration.authenticationmode%28v=vs.110%29.aspx
http://msdn.microsoft.com/en-us/library/aa749859%28v=vs.110%29.aspx
http://msdn.microsoft.com/en-us/library/aa355062%28v=vs.100%29.aspx
http://social.msdn.microsoft.com/Forums/en-US/eacae126-7539-4de4-81fe-4a1f923a3482/federation-over-tcp-part-2?forum=wcf
http://blog.tonysneed.com/2012/06/18/building-scalable-and-secure-wcf-services/
http://stackoverflow.com/questions/12828295/wcf-custom-username-authentication-using-http
http://social.msdn.microsoft.com/Forums/vstudio/en-US/dcf8dcb1-d9d8-44c0-9415-d985b2d19300/help-me-programmatically-create-a-custom-binding?forum=wcf
http://stackoverflow.com/questions/10978022/wcf-service-secured-by-sts-issuedtoken-configuration-issue
http://litwarehr.codeplex.com/SourceControl/latest#litware%20-%20May%202008/solution/LitwareHR/LitwareHR.Authentication.SvcHost/Web.config
http://social.msdn.microsoft.com/Forums/vstudio/en-US/1b99c331-9d38-447a-bb3b-64d7d5f04190/sts-with-custom-usernamepassword-validator-and-windows-integrated-authentication?forum=wcf
http://msdn.microsoft.com/en-us/library/aa354513.aspx
http://social.msdn.microsoft.com/Forums/vstudio/en-US/47cc69d3-c124-453f-a82c-746c95e3e526/how-to-store-soap-message-header-username-and-password-for-later-authentication-in-the-service?forum=wcf
http://stackoverflow.com/questions/3354361/wcf-customusernamepasswordvalidatortype
http://stackoverflow.com/questions/10144348/configuring-wcf-client-gives-the-error-the-message-could-not-be-processed-this

Here I also use the pattern name to not be platform specific.
-->
<xsl:variable name="SUPPORT_BROKERED_AUTH" select="'yes'"/>


<xsl:variable name="USE_DATASTORECLIENT" select="'yes'"/>
<xsl:variable name="DATASTORECLIENT_BINDING" select="'net.tcp'"/>
<xsl:variable name="DATASTORECLIENT_SECURITY_MODE" select="'None'"/>

<xsl:variable name="USE_XPO" select="'yes'"/>

<!-- Code signing parameters. Please replace these with yours or move them into the model. -->

<xsl:variable name="ManifestCertificateThumbprint" select="'0D4A18AAD6A25A56FCBC827CA4EF0AC22CDDE109'"/>
<xsl:variable name="ManifestKeyFile" select="''"/>
<!--
<xsl:variable name="ManifestKeyFile" select="'..\..\..\Certs\ssl.lollisoft.de.codesign.pfx'"/>
-->
<xsl:variable name="PublisherName" select="'Lollisoft Software Entwicklung'"/>
<xsl:variable name="PublisherVersion" select="'1.0.0.4'"/>
<xsl:variable name="SupportUrl" select="'http://www.lollisoft.de'"/>
<xsl:variable name="PublisherBaseUrl" select="'\\yoda\lothar\lothar\SoftwareDevelopment\ClickOnceReleases'"/>

<!-- 
	Using XPOLight means that the backend will expect an existing database. 
	Not using it means an optional schema creation. The schema creation must
	be used with caution and should not be used in production automatically.
	Instead, warn, request for an administrator to backup the database and exit.
-->
<!--<xsl:variable name="USE_XPOLight" select="'no'"/>-->
<xsl:variable name="USE_XPOLight" select="'yes'"/>

<!-- 
	Using postgresql means that the prototyper also should use it when using XPOLight.
	This is because the prototyper will create the database schema.
-->
<!--<xsl:variable name="DB_ENGINE" select="'postgresql'"/>-->
<!--<xsl:variable name="DB_ENGINE" select="'access'"/>-->
<xsl:variable name="DB_ENGINE" select="'sqlite'"/>

<!-- OldToolsVersion for .Net framework selection (probably) -->
<xsl:variable name="ToolsVersion" select="'4.0'"/>
<xsl:variable name="VSVersion" select="'12.00'"/>
<xsl:variable name="VSVersionYear" select="'2012'"/>
<xsl:variable name="OldToolsVersion" select="'3.5'"/>
<!-- TargetFrameworkVersion for .Net framework selection -->
<xsl:variable name="TargetFrameworkVersion" select="'v4.0'"/>

<!--
Older version on my developer box
<xsl:variable name="TargetFrameworkVersion" select="'v3.5'"/>

<xsl:variable name="DEVExpressVersion" select="'12.2.5.0'"/>
<xsl:variable name="DEVExpressFileVersion" select="'v12.2'"/>

<xsl:variable name="DEVExpressVersion" select="'13.2.5.0'"/>
<xsl:variable name="DEVExpressFileVersion" select="'v13.2'"/>

<xsl:variable name="DEVExpressVersion" select="'15.2.4.0'"/>
<xsl:variable name="DEVExpressFileVersion" select="'v15.2'"/>

<xsl:variable name="DEVExpressVersion" select="'18.1.18.0'"/>
<xsl:variable name="DEVExpressFileVersion" select="'v18.1'"/>

-->


<!-- 
TargetFrameworkVersion sticks to v4.0 due to code that
otherwise need to be changed for this release. I'll create
a more recent version of the compilation for the settings
where appliccaple or required. Initially as seen this version
was build using Visual Studio 2012 and thus that framework.
-->

<xsl:variable name="DEVExpressVersion" select="'15.2.4.0'"/>
<xsl:variable name="DEVExpressFileVersion" select="'v15.2'"/>

<xsl:template match="lbDMF">
<xsl:variable name="ApplicationID" select="//lbDMF/@applicationid"/>
<xsl:variable name="DBName" select="//lbDMF/applicationparameter/parameter[@name='DBName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="DBUser" select="//lbDMF/applicationparameter/parameter[@name='DBUser'][@applicationid=$ApplicationID]/@value"/>

<!-- Common service certificate used for all generated services. There may be the need to use separate per service, but one common for sts. -->
<xsl:variable name="ServiceCertFingerPrintDefault" select="'6c 38 55 87 4d a9 69 0d 81 da a6 7f db 24 15 58 88 51 45 c8'"/>

<xsl:variable name="ServiceCertFingerPrintModel" select="//lbDMF/applicationparameter/parameter[@name='ServiceCertFingerPrint'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="ServiceCertFingerPrint">
<xsl:if test="not($ServiceCertFingerPrintModel)">
<xsl:value-of select="$ServiceCertFingerPrintDefault"/>
</xsl:if>
<xsl:if test="$ServiceCertFingerPrintModel!=''">
<xsl:value-of select="$ServiceCertFingerPrintModel"/>
</xsl:if>
</xsl:variable>

<xsl:variable name="STSCertFingerPrintDefault" select="'6c 38 55 87 4d a9 69 0d 81 da a6 7f db 24 15 58 88 51 45 c8'"/>

<xsl:variable name="STSCertFingerPrintModel" select="//lbDMF/applicationparameter/parameter[@name='STSCertFingerPrint'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="STSCertFingerPrint">
<xsl:if test="not($STSCertFingerPrintModel)">
<xsl:value-of select="$STSCertFingerPrintDefault"/>
</xsl:if>
<xsl:if test="$STSCertFingerPrintModel!=''">
<xsl:value-of select="$STSCertFingerPrintModel"/>
</xsl:if>
</xsl:variable>

<!-- Create an application parameter where the data store service will be located. It is a typical WCF baseAddress parameter including transport selection and port. (Eg. net.tcp://your.host.com:port) -->
<xsl:variable name="DataStoreBaseAddress" select="//lbDMF/applicationparameter/parameter[@name='DataStoreBaseAddress'][@applicationid=$ApplicationID]/@value"/>
<!-- Create an application parameter where the security token server will be located. It is a typical WCF baseAddress parameter including transport selection and port. (Eg. net.tcp://your.host.com:port) -->
<xsl:variable name="StsBaseAddress" select="//lbDMF/applicationparameter/parameter[@name='StsBaseAddress'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="LoggingBaseAddressModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingBaseAddress'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="LoggingBaseAddress">
<xsl:if test="not($LoggingBaseAddressModel)">
<xsl:value-of select="$StsBaseAddress"/>
</xsl:if>
<xsl:if test="$LoggingBaseAddressModel!=''">
<xsl:value-of select="$LoggingBaseAddressModel"/>
</xsl:if>
</xsl:variable>

<!-- Optionally overridable location of database files -->
<xsl:variable name="CustomDataStorePath" select="//lbDMF/applicationparameter/parameter[@name='CustomDataStorePath'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="CustomDataStoreFile" select="//lbDMF/applicationparameter/parameter[@name='CustomDataStoreFile'][@applicationid=$ApplicationID]/@value"/>
		
<!-- TODO: There is a need to adapt your XMI import settings to add these codes for your STS Service. It is too much work to define these settings per application. -->
<!--
<xsl:variable name="StsProductCode" select="//lbDMF/applicationparameter/parameter[@name='StsProductCode'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="StsProductVersion" select="//lbDMF/applicationparameter/parameter[@name='StsProductVersion'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="StsUpgradeCode" select="//lbDMF/applicationparameter/parameter[@name='StsUpgradeCode'][@applicationid=$ApplicationID]/@value"/>
-->
<xsl:variable name="StsProductCode" select="'8FF8064F-641C-4ACA-B197-503B19E2F525'"/>
<xsl:variable name="StsProductVersion" select="'1.0.0.2'"/>
<xsl:variable name="StsUpgradeCode" select="'A27EB676-275D-43DD-88DC-325B9B8D0272'"/>

<!--
Whether a local or client implementation is created.
Local means, that the logs go directly to a local logging store.
Client means, that a logging store may be accessed through a service call.
-->
<xsl:variable name="LoggingStrategyModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingStrategy'][@applicationid=$ApplicationID]/@value"/>
<!--
Whether a local or a server implementation is created.
Local means, that a library is used by the client implementation for a local logging store.
Server means, that the client accesses the logging store via a service that here has to be implemented.
-->
<xsl:variable name="LoggingImplementationModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingImplementation'][@applicationid=$ApplicationID]/@value"/>
<!--
If LoggingService = generate, the logging service code should be generated within this project.
In a later development stage, the UML classes may be dynamically generated and thus it makes
only sense to create the service in the logging data model it self.
-->
<xsl:variable name="LoggingServiceModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingService'][@applicationid=$ApplicationID]/@value"/>

<!--
The vendor name that becomes part in code such as namespace, project name and so forth. Specify a name at best conforming to C# namespaces.
-->
<xsl:variable name="LoggingManufacturerNameModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingManufacturerName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="LoggingNamespaceNameModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingNamespaceName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="LoggingProductNameModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingProductName'][@applicationid=$ApplicationID]/@value"/>

<!--
Service contracts using WSDL documents and XSD schema, contain namespaces. Specify your vendor base URI here.
-->
<xsl:variable name="W3CNamespaceVendorBaseURIModel" select="//lbDMF/applicationparameter/parameter[@name='W3CNamespaceVendorBaseURI'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="ProductCode" select="//lbDMF/applicationparameter/parameter[@name='ProductCode'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="ProductVersion" select="//lbDMF/applicationparameter/parameter[@name='ProductVersion'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="UpgradeCode" select="//lbDMF/applicationparameter/parameter[@name='UpgradeCode'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="InternalDBName" select="//lbDMF/applicationparameter/parameter[@name='InternalDBName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="OrginalApplicationName" select="//lbDMF/applications/application[@ID=$ApplicationID]/@name"/>
<xsl:variable name="LoggingProductNameIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$LoggingProductNameModel"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
<xsl:variable name="LoggingManufacturerNameIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$LoggingManufacturerNameModel"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
<xsl:variable name="LoggingNamespaceNameIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$LoggingNamespaceNameModel"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
<xsl:variable name="ApplicationName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$OrginalApplicationName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>



<xsl:variable name="W3CNamespaceVendorBaseURI">
<xsl:if test="$W3CNamespaceVendorBaseURIModel!=''"><xsl:value-of select="$W3CNamespaceVendorBaseURIModel"/></xsl:if>
<xsl:if test="$W3CNamespaceVendorBaseURIModel='' or not($W3CNamespaceVendorBaseURIModel)"><xsl:value-of select="'http://www.lollisoft.de'"/></xsl:if>
</xsl:variable>

<xsl:variable name="LoggingManufacturerName">
<xsl:if test="$LoggingManufacturerNameIn!=''"><xsl:value-of select="$LoggingManufacturerNameIn"/></xsl:if>
<xsl:if test="$LoggingManufacturerNameIn='' or not($LoggingManufacturerNameIn)"><xsl:value-of select="'Lollisoft Software Development'"/></xsl:if>
</xsl:variable>

<xsl:variable name="LoggingNamespaceName">
<xsl:if test="$LoggingNamespaceNameIn!=''"><xsl:value-of select="$LoggingNamespaceNameIn"/></xsl:if>
<xsl:if test="$LoggingNamespaceNameIn='' or not($LoggingNamespaceNameIn)"><xsl:value-of select="'Lollisoft'"/></xsl:if>
</xsl:variable>

<xsl:variable name="LoggingProductName">
<xsl:if test="$LoggingProductNameIn!=''"><xsl:value-of select="$LoggingProductNameIn"/></xsl:if>
<xsl:if test="$LoggingProductNameIn='' or not($LoggingProductNameIn)"><xsl:value-of select="'Lollisoft Logging Service'"/></xsl:if>
</xsl:variable>

<!-- Vendor logging product code and version -->
<xsl:variable name="LoggingProductVersionModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingProductVersion'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="LoggingProductCodeModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingProductCode'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="LoggingUpgradeCodeModel" select="//lbDMF/applicationparameter/parameter[@name='LoggingUpgradeCode'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="LoggingProductVersion">
<xsl:if test="$LoggingProductVersionModel!=''"><xsl:value-of select="$LoggingProductVersionModel"/></xsl:if>
<xsl:if test="$LoggingProductVersionModel='' or not($LoggingProductVersionModel)"><xsl:value-of select="'1.0.0.0'"/></xsl:if>
</xsl:variable>

<xsl:variable name="LoggingProductCode">
<xsl:if test="$LoggingProductCodeModel!=''"><xsl:value-of select="$LoggingProductCodeModel"/></xsl:if>
<xsl:if test="$LoggingProductCodeModel='' or not($LoggingProductCodeModel)"><xsl:value-of select="'4FA4AA4E-1640-4218-BED5-864530C91CD3'"/></xsl:if>
</xsl:variable>

<xsl:variable name="LoggingUpgradeCode">
<xsl:if test="$LoggingUpgradeCodeModel!=''"><xsl:value-of select="$LoggingUpgradeCodeModel"/></xsl:if>
<xsl:if test="$LoggingUpgradeCodeModel='' or not($LoggingUpgradeCodeModel)"><xsl:value-of select="'4FA4AA4E-1640-4218-BED5-864530C91CD3'"/></xsl:if>
</xsl:variable>

Have application ID = <xsl:value-of select="$ApplicationID"/>
Create <xsl:value-of select="$OrginalApplicationName"/>
DBName <xsl:value-of select="$DBName"/>
InternalDBName <xsl:value-of select="$InternalDBName"/>
StsBaseAddress <xsl:value-of select="$StsBaseAddress"/>
DataStoreBaseAddress <xsl:value-of select="$DataStoreBaseAddress"/>
LoggingManufacturerNameIn '<xsl:value-of select="$LoggingManufacturerNameIn"/>'
LoggingProductNameIn '<xsl:value-of select="$LoggingProductNameIn"/>'
LoggingNamespaceNameIn '<xsl:value-of select="$LoggingNamespaceNameIn"/>'

Creating common code using namespace as of '<xsl:value-of select="$LoggingNamespaceName"/>'.
LoggingImplementation '<xsl:value-of select="$LoggingImplementationModel"/>'.

LoggingService '<xsl:value-of select="$LoggingServiceModel"/>'.
LoggingProductName '<xsl:value-of select="$LoggingProductName"/>'.
LoggingProductVersion '<xsl:value-of select="$LoggingProductVersion"/>'.
LoggingProductCode '<xsl:value-of select="$LoggingProductCode"/>'.
LoggingUpgradeCode '<xsl:value-of select="$LoggingUpgradeCode"/>'.

<!-- New logging functionality -->


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.Common.Logging.sln" method="text">
<xsl:call-template name="Vendor.Common.Logging.sln">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>

		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>


<xsl:call-template name="generate.vendor.common.logging">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>


<!-- New logging service -->

<xsl:if test="$LoggingServiceModel='generate'">

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Service.sln" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.sln">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="LoggingService" select="$LoggingServiceModel"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>

		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>

</xsl:if>

<xsl:if test="not($LoggingServiceModel) or $LoggingServiceModel!='generate'">

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceClient.sln" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.sln">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<!-- When LoggingImplementationModel = client, it includes only interace into solution. When LoggingImplementationModel =  server, it includes all. -->	
		<xsl:with-param name="LoggingService" select="$LoggingServiceModel"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>

		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>

</xsl:if>

<xsl:call-template name="generate.vendor.logging.service">
		<xsl:with-param name="LoggingManufacturerName" select="$LoggingManufacturerName"/>
		<xsl:with-param name="LoggingProductName" select="$LoggingProductName"/>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ProductVersion" select="$LoggingProductVersion"/>
		<xsl:with-param name="ProductCode" select="$LoggingProductCode"/>
		<xsl:with-param name="UpgradeCode" select="$LoggingUpgradeCode"/>
		<xsl:with-param name="W3CNamespaceVendorBaseURI" select="$W3CNamespaceVendorBaseURI"/>
		<xsl:with-param name="LoggingService" select="$LoggingServiceModel"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="LoggingBaseAddress" select="$LoggingBaseAddress"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
</xsl:call-template>


<!-- New datastore service -->

<xsl:call-template name="generate.datastore.service">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="LoggingBaseAddress" select="$LoggingBaseAddress"/>
		<xsl:with-param name="CustomDataStorePath" select="$CustomDataStorePath"/>
		<xsl:with-param name="CustomDataStoreFile" select="$CustomDataStoreFile"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>

<xsl:call-template name="generate.datastore.service.setup">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="ProductCode" select="$ProductCode"/>
		<xsl:with-param name="ProductVersion" select="$ProductVersion"/>
		<xsl:with-param name="UpgradeCode" select="$UpgradeCode"/>
</xsl:call-template>

<!-- New Sts Service -->

<xsl:call-template name="generate.sts.service.interfaces">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="ServiceNamespace" select="'http://cloud.lollisoft.de'"/>	
</xsl:call-template>

<xsl:call-template name="generate.sts.service">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>

<xsl:call-template name="generate.sts.servicehost">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
</xsl:call-template>

<xsl:call-template name="generate.sts.servicesecurity">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>

<xsl:call-template name="generate.sts.servicesetup">
		<xsl:with-param name="ProductCode" select="$StsProductCode"/>
		<xsl:with-param name="ProductVersion" select="$StsProductVersion"/>
		<xsl:with-param name="UpgradeCode" select="$StsUpgradeCode"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="ApplicationStsName" select="'lbDMFStsService'"/>
		<xsl:with-param name="ApplicationStsDescription" select="'Provides a STS for lbDMF business application'"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService.sln" method="text">
<xsl:call-template name="StsService.sln">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/CommonDefinitions/CommonDefinitions.cs" method="text">
<xsl:call-template name="CommonDefinitions.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$ApplicationName}.sln" method="text">
<xsl:call-template name="DevExpressSmartClient.sln">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/release.bat" method="text">
<xsl:call-template name="release.bat">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Build.bat" method="text">
<xsl:call-template name="Build.bat">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="LoggingServiceModel" select="$LoggingServiceModel"/>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/readme.txt" method="text">
<xsl:call-template name="readme.txt">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/ShellCommon.csproj" method="text">
<xsl:call-template name="ShellCommon.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ShellCommonAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/IDesignCollaboration.cs" method="text">
<xsl:call-template name="IDesignCollaboration.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/DesignCollaboration.cs" method="text">
<xsl:call-template name="DesignCollaboration.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/IScreenCaptureService.cs" method="text">
<xsl:call-template name="IScreenCaptureService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/ChangePasswordService.cs" method="text">
<xsl:call-template name="ChangePasswordService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/LoggingServiceTracer.cs" method="text">
<xsl:call-template name="LoggingServiceTracer.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/IChangePasswordService.cs" method="text">
<xsl:call-template name="IChangePasswordService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/ResetPasswordService.cs" method="text">
<xsl:call-template name="ResetPasswordService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/IResetPasswordService.cs" method="text">
<xsl:call-template name="IResetPasswordService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/RequestAccountService.cs" method="text">
<xsl:call-template name="RequestAccountService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/IRequestAccountService.cs" method="text">
<xsl:call-template name="IRequestAccountService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/ScreenCapture.cs" method="text">
<xsl:call-template name="ScreenCapture.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/ScreenCaptureService.cs" method="text">
<xsl:call-template name="ScreenCaptureService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/PerformanceMeasurePoint.cs" method="text">
<xsl:call-template name="PerformanceMeasurePoint.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/ShellCommon/MessagePerformanceMonitor.cs" method="text">
<xsl:call-template name="MessagePerformanceMonitor.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Shell.csproj" method="text">
<xsl:call-template name="Shell.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>

		<xsl:with-param name="ManifestCertificateThumbprint" select="'0D4A18AAD6A25A56FCBC827CA4EF0AC22CDDE109'"/>
		<xsl:with-param name="ManifestKeyFile" select="$ManifestKeyFile"/>
		<xsl:with-param name="PublisherName" select="$PublisherName"/>
		<xsl:with-param name="PublisherVersion" select="$PublisherVersion"/>
		<xsl:with-param name="PublisherBaseUrl" select="$PublisherBaseUrl"/>
		<xsl:with-param name="InstallBaseUrl" select="'http://sourceforge.net/projects/lbdmf/files'"/>	
		<xsl:with-param name="SupportUrl" select="'http://www.lollisoft.de'"/>
		<xsl:with-param name="ApplicationSuffix" select="'App'"/>
		
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/App.config" method="text">
<xsl:call-template name="ShellApp.config">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="SUPPORT_BROKERED_AUTH" select="$SUPPORT_BROKERED_AUTH"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="LoggingBaseAddress" select="$LoggingBaseAddress"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellApplication.cs" method="text">
<xsl:call-template name="ShellApplication.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_DATASTORECLIENT" select="$USE_DATASTORECLIENT"/>
		<xsl:with-param name="SUPPORT_BROKERED_AUTH" select="$SUPPORT_BROKERED_AUTH"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellForm.cs" method="text">
<xsl:call-template name="ShellForm.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellForm.Designer.cs" method="text">
<xsl:call-template name="ShellForm.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellForm.resx" method="text">
<xsl:call-template name="ShellForm.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.cs" method="text">
<xsl:call-template name="ShellRibbonForm.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.Designer.cs" method="text">
<xsl:call-template name="ShellRibbonForm.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.resx" method="text">
<xsl:call-template name="ShellRibbonForm.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/RibbonSkins.cs" method="text">
<xsl:call-template name="RibbonSkins.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/RibbonWindows.cs" method="text">
<xsl:call-template name="RibbonWindows.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Skins.cs" method="text">
<xsl:call-template name="Skins.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/ProfileCatalog.xml" method="text">
<xsl:call-template name="ProfileCatalog.xml">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/SkinMenu.cs" method="text">
<xsl:call-template name="SkinMenu.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/UIElementBuilder.cs" method="text">
<xsl:call-template name="UIElementBuilder.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/WindowMenu.cs" method="text">
<xsl:call-template name="WindowMenu.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/WindowMenuHelper.cs" method="text">
<xsl:call-template name="WindowMenuHelper.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Properties/Settings.settings" method="text">
<xsl:call-template name="Settings.settings">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Properties/Settings.Designer.cs" method="text">
<xsl:call-template name="Settings.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Properties/Resources.resx" method="text">
<xsl:call-template name="Resources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="Resources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="AssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Config/ShellItemsSection.cs" method="text">
<xsl:call-template name="ShellItemsSection.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Config/MenuItemElementCollection.cs" method="text">
<xsl:call-template name="MenuItemElementCollection.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Shell/Config/MenuItemElement.cs" method="text">
<xsl:call-template name="MenuItemElement.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/{$ApplicationName}Security.csproj" method="text">
<xsl:call-template name="Security.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/DurableIssuedTokenClientCredentials.cs" method="text">
<xsl:call-template name="DurableIssuedTokenClientCredentials.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/FileIssuedTokenCache.cs" method="text">
<xsl:call-template name="FileIssuedTokenCache.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/InMemoryIssuedTokenCache.cs" method="text">
<xsl:call-template name="InMemoryIssuedTokenCache.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/ISecureCredentials.cs" method="text">
<xsl:call-template name="ISecureCredentials.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/IssuedTokenCacheBase.cs" method="text">
<xsl:call-template name="IssuedTokenCacheBase.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/IssuedTokenCache.cs" method="text">
<xsl:call-template name="IssuedTokenCache.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/SecureCredentials.cs" method="text">
<xsl:call-template name="SecureCredentials.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>


<xsl:if test="$USE_AUTH='yes'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/Authorization/{$ApplicationName}Authorization.cs" method="text">
<xsl:call-template name="AuthorizationRoleProvider.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Security/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Security.AssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/{$ApplicationName}Common.csproj" method="text">
<xsl:call-template name="Common.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="AUTH_METHOD" select="'Enterprise Library'"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="USE_DATASTORECLIENT" select="$USE_DATASTORECLIENT"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/IShowInShell.cs" method="text">
<xsl:call-template name="IShowInShell.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<xsl:if test="$USE_DATASTORECLIENT='no'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/DataStoreFactory.cs" method="text">
<xsl:call-template name="DataStoreFactory.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Common.AssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Module.csproj" method="text">
<xsl:call-template name="Module.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_AUTH" select="$USE_AUTH"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
<!--
		<xsl:with-param name="USE_DATASTORECLIENT" select="$USE_DATASTORECLIENT"/>
-->
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/GenericDataLayoutCRUDFormView.cs" method="text">
<xsl:call-template name="GenericDataLayoutCRUDFormView.cs">
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/GenericDataLayoutCRUDFormView.Designer.cs" method="text">
<xsl:call-template name="GenericDataLayoutCRUDFormView.Designer.cs">
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/GenericDataLayoutCRUDFormView.resx" method="text">
<xsl:call-template name="GenericDataLayoutCRUDFormView.resx">
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Reports/IReport.cs" method="text">
<xsl:call-template name="IReport.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/{$ApplicationName}ModuleInit.cs" method="text">
<xsl:call-template name="ModuleInit.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
		<xsl:with-param name="SUPPORT_BROKERED_AUTH" select="$SUPPORT_BROKERED_AUTH"/>
		<xsl:with-param name="USE_DATASTORECLIENT" select="$USE_DATASTORECLIENT"/>
		<xsl:with-param name="DATASTORECLIENT_BINDING" select="$DATASTORECLIENT_BINDING"/>
		<xsl:with-param name="DATASTORECLIENT_SECURITY_MODE" select="$DATASTORECLIENT_SECURITY_MODE"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/MaskedTextProvider.cs" method="text">
<xsl:call-template name="MaskedTextProvider.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>



<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/CommandNames.cs" method="text">
<xsl:call-template name="CommandNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/EventNames.cs" method="text">
<xsl:call-template name="EventNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/ExtensionSiteNames.cs" method="text">
<xsl:call-template name="ExtensionSiteNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/SmartPartNames.cs" method="text">
<xsl:call-template name="SmartPartNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/WorkItemStates.cs" method="text">
<xsl:call-template name="WorkItemStates.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Constants/WorkspaceNames.cs" method="text">
<xsl:call-template name="WorkspaceNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ModuleAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="ModuleResources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Properties/Resources.resx" method="text">
<xsl:call-template name="ModuleResources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/About{$ApplicationName}View.cs" method="text">
<xsl:call-template name="AboutView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/About{$ApplicationName}View.Designer.cs" method="text">
<xsl:call-template name="AboutView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/About{$ApplicationName}View.resx" method="text">
<xsl:call-template name="AboutView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/{$ApplicationName}WorkItem.cs" method="text">
<xsl:call-template name="WorkItem.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<!-- Special case. Extend this later. -->

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/CustomerQueueController.cs" method="text">
<xsl:call-template name="QueueController.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/CustomerQueueView.cs" method="text">
<xsl:call-template name="QueueView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/CustomerQueueView.Designer.cs" method="text">
<xsl:call-template name="QueueView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/CustomerQueueView.resx" method="text">
<xsl:call-template name="QueueView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>




<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/StatisticsBarView.cs" method="text">
<xsl:call-template name="StatisticsBarView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/StatisticsBarView.Designer.cs" method="text">
<xsl:call-template name="StatisticsBarView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/StatisticsBarView.resx" method="text">
<xsl:call-template name="StatisticsBarView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/UserInfoView.cs" method="text">
<xsl:call-template name="UserInfoView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/UserInfoView.Designer.cs" method="text">
<xsl:call-template name="UserInfoView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/UserInfoView.resx" method="text">
<xsl:call-template name="UserInfoView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<!-- Create entity classes based on the tables in the model -->

<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessTableEntities/{$TableName}.cs" method="text">
<xsl:call-template name="TableEntity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
</xsl:call-template>
</exsl:document>
<xsl:if test="$USE_XPOLight='yes'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessTableEntities/XPO/{$TableName}.cs" method="text">
<xsl:call-template name="XPOTableLightEntity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>
<xsl:if test="$USE_XPOLight='no'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessTableEntities/XPO/{$TableName}.cs" method="text">
<xsl:call-template name="XPOTableEntity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Services/{$TableName}Service.cs" method="text">
<xsl:call-template name="TableService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

</xsl:for-each>

<!-- Create forms based on the formular definitions (those having the type for a dynamically created form, but not others from any plugins or hard coded forms) -->

<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/{$FormularName}CRUDController.cs" method="text">
<xsl:call-template name="CRUDController.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessEntities/{$FormularName}.cs" method="text">
<xsl:call-template name="Entity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>
<xsl:if test="$USE_XPOLight='yes'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessEntities/XPO/{$FormularName}.cs" method="text">
<xsl:call-template name="XPOLightEntity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>
<xsl:if test="$USE_XPOLight='no'">
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Common/BusinessEntities/XPO/{$FormularName}.cs" method="text">
<xsl:call-template name="XPOEntity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Properties/DataSources/{$ApplicationName}Common.{$FormularName}.datasource" method="text">
<xsl:call-template name="Common.X.datasource">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>
<!--
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Services/{$FormularName}Service.cs" method="text">
<xsl:call-template name="Service.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>
-->
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Reports/{$FormularName}Report.cs" method="text">
<xsl:call-template name="Report.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Reports/{$FormularName}ReportService.cs" method="text">
<xsl:call-template name="ReportService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Reports/{$FormularName}Report.Designer.cs" method="text">
<xsl:call-template name="Report.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Reports/{$FormularName}Report.resx" method="text">
<xsl:call-template name="Report.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
		<xsl:with-param name="DB_ENGINE" select="$DB_ENGINE"/>
</xsl:call-template>
</exsl:document>

<!-- TODO: Add check if the entity has a queue method defined -->

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/Services/{$FormularName}QueueService.cs" method="text">
<xsl:call-template name="QueuingService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/{$FormularName}View.cs" method="text">
<xsl:call-template name="View.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/{$FormularName}View.Designer.cs" method="text">
<xsl:call-template name="View.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$ApplicationName}/{$FormularName}View.resx" method="text">
<xsl:call-template name="View.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}WorkItem.cs" method="text">
<xsl:call-template name="PerFormWorkItem.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}CRUDWorkItem.cs" method="text">
<xsl:call-template name="PerFormCRUDWorkItem.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>



<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SummaryView.resx" method="text">
<xsl:call-template name="SummaryView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SummaryView.Designer.cs" method="text">
<xsl:call-template name="SummaryView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SummaryView.cs" method="text">
<xsl:call-template name="SummaryView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SummaryController.cs" method="text">
<xsl:call-template name="SummaryController.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}HeaderView.resx" method="text">
<xsl:call-template name="HeaderView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}HeaderView.Designer.cs" method="text">
<xsl:call-template name="HeaderView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}HeaderView.cs" method="text">
<xsl:call-template name="HeaderView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}LayoutCRUDFormView.resx" method="text">
<xsl:call-template name="LayoutCRUDFormView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}LayoutCRUDFormView.Designer.cs" method="text">
<xsl:call-template name="LayoutCRUDFormView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}LayoutCRUDFormView.cs" method="text">
<xsl:call-template name="LayoutCRUDFormView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SimpleCRUDFormView.resx" method="text">
<xsl:call-template name="SimpleCRUDFormView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SimpleCRUDFormView.Designer.cs" method="text">
<xsl:call-template name="SimpleCRUDFormView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}SimpleCRUDFormView.cs" method="text">
<xsl:call-template name="SimpleCRUDFormView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>







<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}DetailView.resx" method="text">
<xsl:call-template name="DetailView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}DetailView.Designer.cs" method="text">
<xsl:call-template name="DetailView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}DetailView.cs" method="text">
<xsl:call-template name="DetailView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}DetailController.cs" method="text">
<xsl:call-template name="DetailController.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}CommentsView.resx" method="text">
<xsl:call-template name="CommentsView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}CommentsView.Designer.cs" method="text">
<xsl:call-template name="CommentsView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}CommentsView.cs" method="text">
<xsl:call-template name="CommentsView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<!-- Master Detail Fall. -->

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}sView.resx" method="text">
<xsl:call-template name="PerFormMasterDetailView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}sView.Designer.cs" method="text">
<xsl:call-template name="PerFormMasterDetailView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}sView.cs" method="text">
<xsl:call-template name="PerFormMasterDetailView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<!-- Grid Fall -->
<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}PerFormGridView.resx" method="text">
<xsl:call-template name="PerFormGridView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}PerFormGridView.Designer.cs" method="text">
<xsl:call-template name="PerFormGridView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/Module/WorkItems/{$FormularName}/{$FormularName}PerFormGridView.cs" method="text">
<xsl:call-template name="PerFormGridView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="USE_XPO" select="$USE_XPO"/>
</xsl:call-template>
</exsl:document>

</xsl:for-each>

</xsl:template>

<!-- here is the template that does the replacement -->
<xsl:template name="SubstringReplace">
	<xsl:param name="stringIn"/>
	<xsl:param name="substringIn"/>
	<xsl:param name="substringOut"/>
	<xsl:choose>
		<xsl:when test="contains($stringIn,$substringIn)">
			<xsl:value-of select="concat(substring-before($stringIn,$substringIn),$substringOut)"/>
			<xsl:call-template name="SubstringReplace">
				<xsl:with-param name="stringIn" select="substring-after($stringIn,$substringIn)"/>
				<xsl:with-param name="substringIn" select="$substringIn"/>
				<xsl:with-param name="substringOut" select="$substringOut"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="$stringIn"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


</xsl:stylesheet>