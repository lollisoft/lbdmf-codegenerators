<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2013  Lothar Behrens (lothar.behrens@lollisoft.de)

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
            Ginsterweg 4
            
            65760 Eschborn (germany)
-->
<xsl:import href="../exsl.xsl"/>

<xsl:import href="Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Properties/Settings.Designer.cs.xsl"/>
<xsl:import href="Properties/Settings.settings.xsl"/>

<xsl:import href="App.config.xsl"/>
<xsl:import href="StsServiceHost.csproj.xsl"/>
<xsl:import href="Program.cs.xsl"/>
<xsl:import href="ProjectInstaller.cs.xsl"/>
<xsl:import href="ProjectInstaller.Designer.cs.xsl"/>
<xsl:import href="ProjectInstaller.resx.xsl"/>
<xsl:import href="StsService.cs.xsl"/>
<xsl:import href="StsService.Designer.cs.xsl"/>

<xsl:template name="generate.sts.servicehost">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="LoggingBaseAddress"/>
<xsl:param name="ServiceCertFingerPrint"/>
<xsl:param name="STSCertFingerPrint"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="StsHostAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/Properties/Settings.Designer.cs" method="text">
<xsl:call-template name="StsHostSettings.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/Properties/Settings.settings" method="text">
<xsl:call-template name="StsHostSettings.settings">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/App.config" method="text">
<xsl:call-template name="StsHostApp.config">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/StsServiceHost.csproj" method="text">
<xsl:call-template name="StsServiceHost.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/Program.cs" method="text">
<xsl:call-template name="StsHostProgram.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/ProjectInstaller.cs" method="text">
<xsl:call-template name="StsHostProjectInstaller.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/ProjectInstaller.Designer.cs" method="text">
<xsl:call-template name="StsHostProjectInstaller.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/ProjectInstaller.resx" method="text">
<xsl:call-template name="StsHostProjectInstaller.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/StsService.cs" method="text">
<xsl:call-template name="StsHostStsService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceHost/StsService.Designer.cs" method="text">
<xsl:call-template name="StsHostStsService.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

</xsl:template>
</xsl:stylesheet>