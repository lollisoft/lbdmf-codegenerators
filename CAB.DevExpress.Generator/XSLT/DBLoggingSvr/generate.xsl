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

<xsl:import href="Vendor.DatabaseLogging.Common/BusinessEntities/XPO/Application.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessEntities/XPO/Application_Environment.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessEntities/XPO/DeploymentEnvironment.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessEntities/XPO/LogEntry.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessEntities/XPO/Machine.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessTableEntities/XPO/Application.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessTableEntities/XPO/Application_Environment.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessTableEntities/XPO/DeploymentEnvironment.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessTableEntities/XPO/LogEntry.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/BusinessTableEntities/XPO/Machine.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/DataStoreFactory.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Common/Vendor.DatabaseLogging.Common.csproj.xsl"/>

<xsl:import href="Vendor.DatabaseLogging.Service/LoggingService.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Service/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.Service/Vendor.DatabaseLogging.Service.csproj.xsl"/>

<xsl:import href="Vendor.DatabaseLogging.ServiceHost/App.config.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceHost/Program.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceHost/Vendor.DatabaseLogging.ServiceHost.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceHost/Vendor.DatabaseLogging.ServiceHost.Designer.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceHost/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceHost/Vendor.DatabaseLogging.ServiceHost.csproj.xsl"/>

<xsl:import href="Vendor.DatabaseLogging.ServiceInterfaces/ILoggingService.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceInterfaces/LogMessageReply.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceInterfaces/LogMessageRequest.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceInterfaces/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceInterfaces/Vendor.DatabaseLogging.ServiceInterfaces.csproj.xsl"/>

<xsl:import href="Vendor.DatabaseLogging.ServiceSetup/Product.wxs.xsl"/>
<xsl:import href="Vendor.DatabaseLogging.ServiceSetup/Vendor.DatabaseLogging.ServiceSetup.wixproj.xsl"/>

<xsl:template name="generate.vendor.logging.service">
<xsl:param name="VendorName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceSetup/Product.wxs" method="text">
<xsl:call-template name="Product.wxs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceSetup/{$VendorName}.DatabaseLogging.ServiceSetup.wixproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceSetup.wixproj">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceInterfaces/ILoggingService.cs" method="text">
<xsl:call-template name="ILoggingService.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceInterfaces/LogMessageReply.cs" method="text">
<xsl:call-template name="LogMessageReply.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceInterfaces/LogMessageRequest.cs" method="text">
<xsl:call-template name="LogMessageRequest.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceInterfaces/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceInterfaces.AssemblyInfo.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceInterfaces/{$VendorName}.DatabaseLogging.ServiceInterfaces.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceInterfaces.csproj">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/App.config" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.App.config">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/Program.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.Program.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/{$VendorName}.DatabaseLogging.ServiceHost.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/{$VendorName}.DatabaseLogging.ServiceHost.Designer.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.Designer.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.AssemblyInfo.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.ServiceHost/{$VendorName}.DatabaseLogging.ServiceHost.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.csproj">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Service/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.AssemblyInfo.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Service/{$VendorName}.DatabaseLogging.Service.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.csproj">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Service/LoggingService.cs" method="text">
<xsl:call-template name="LoggingService.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>



<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessEntities/XPO/Application.cs" method="text">
<xsl:call-template name="XPLiteObject.Application.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessEntities/XPO/Application_Environment.cs" method="text">
<xsl:call-template name="XPLiteObject.Application_Environment.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessEntities/XPO/DeploymentEnvironment.cs" method="text">
<xsl:call-template name="XPLiteObject.DeploymentEnvironment.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessEntities/XPO/LogEntry.cs" method="text">
<xsl:call-template name="XPLiteObject.LogEntry.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessEntities/XPO/Machine.cs" method="text">
<xsl:call-template name="XPLiteObject.Machine.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Application.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Application.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Application_Environment.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Application_Environment.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessTableEntities/XPO/DeploymentEnvironment.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.DeploymentEnvironment.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessTableEntities/XPO/LogEntry.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.LogEntry.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Machine.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Machine.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Common.AssemblyInfo.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/{$VendorName}.DatabaseLogging.Common.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Common.csproj">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$VendorName}.DatabaseLogging.Common/DataStoreFactory.cs" method="text">
<xsl:call-template name="ServerDataStoreFactory.cs">
		<xsl:with-param name="VendorName" select="$VendorName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

</xsl:template>
</xsl:stylesheet>