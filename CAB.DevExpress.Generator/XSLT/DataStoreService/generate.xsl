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
<xsl:import href="App.config.xsl"/>
<xsl:import href="lbDMFDataStore.cs.xsl"/>
<xsl:import href="lbDMFDataStoreService.csproj.xsl"/>
<xsl:import href="lbDMFService.cs.xsl"/>
<xsl:import href="lbDMFService.Designer.cs.xsl"/>
<xsl:import href="lbDMFService.resx.xsl"/>
<xsl:import href="Server.LoggingServiceTracer.cs.xsl"/>
<xsl:import href="Program.cs.xsl"/>
<xsl:import href="Server.InMemoryIssuedTokenCache.cs.xsl"/>
<xsl:import href="ProjectInstaller.cs.xsl"/>
<xsl:import href="ProjectInstaller.Designer.cs.xsl"/>
<xsl:import href="ProjectInstaller.resx.xsl"/>

<xsl:template name="generate.datastore.service">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="LoggingBaseAddress"/>
<xsl:param name="CustomDataStorePath"/>
<xsl:param name="CustomDataStoreFile"/>
<xsl:param name="ServiceCertFingerPrint"/>
<xsl:param name="STSCertFingerPrint"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="AssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/App.config" method="text">
<xsl:call-template name="ServiceApp.config">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="LoggingBaseAddress" select="$LoggingBaseAddress"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/{$ApplicationName}DataStore.cs" method="text">
<xsl:call-template name="DataStore.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="CustomDataStorePath" select="$CustomDataStorePath"/>
		<xsl:with-param name="CustomDataStoreFile" select="$CustomDataStoreFile"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/{$ApplicationName}DataStoreService.csproj" method="text">
<xsl:call-template name="DataStoreService.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/{$ApplicationName}Service.cs" method="text">
<xsl:call-template name="Service.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/{$ApplicationName}Service.Designer.cs" method="text">
<xsl:call-template name="Service.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/{$ApplicationName}Service.resx" method="text">
<xsl:call-template name="Service.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/Program.cs" method="text">
<xsl:call-template name="Program.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<!-- TODO: Refactor this, as similar classes are used in client. -->

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/InMemoryIssuedTokenCache.cs" method="text">
<xsl:call-template name="Server.InMemoryIssuedTokenCache.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/LoggingServiceTracer.cs" method="text">
<xsl:call-template name="Server.LoggingServiceTracer.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/ProjectInstaller.cs" method="text">
<xsl:call-template name="ProjectInstaller.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/ProjectInstaller.Designer.cs" method="text">
<xsl:call-template name="ProjectInstaller.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/DataStoreService/ProjectInstaller.resx" method="text">
<xsl:call-template name="ProjectInstaller.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

</xsl:template>
</xsl:stylesheet>