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

<xsl:import href="Common/BusinessEntities/XPO/Application.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPO/Application_Environment.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPO/DeploymentEnvironment.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPO/LogEntry.cs.xsl"/>
<xsl:import href="Common/BusinessEntities/XPO/Machine.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/Application.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/Application_Environment.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/DeploymentEnvironment.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/GeoLocation.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/IPAddress.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/LogEntry.cs.xsl"/>
<xsl:import href="Common/BusinessTableEntities/XPO/Machine.cs.xsl"/>
<xsl:import href="Common/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Common/DataStoreFactory.cs.xsl"/>
<xsl:import href="Common/Vendor.DatabaseLogging.Common.csproj.xsl"/>

<xsl:import href="Service/LoggingService.cs.xsl"/>
<xsl:import href="Service/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Service/Vendor.DatabaseLogging.Service.csproj.xsl"/>

<xsl:import href="ServiceHost/App.config.xsl"/>
<xsl:import href="ServiceHost/Program.cs.xsl"/>
<xsl:import href="ServiceHost/Vendor.DatabaseLogging.ServiceHost.cs.xsl"/>
<xsl:import href="ServiceHost/Vendor.DatabaseLogging.ServiceHost.Designer.cs.xsl"/>
<xsl:import href="ServiceHost/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="ServiceHost/Vendor.DatabaseLogging.ServiceHost.csproj.xsl"/>

<xsl:import href="ServiceInterfaces/ILoggingService.cs.xsl"/>
<xsl:import href="ServiceInterfaces/LogMessage.cs.xsl"/>
<xsl:import href="ServiceInterfaces/LogMessageReply.cs.xsl"/>
<xsl:import href="ServiceInterfaces/LogMessageRequest.cs.xsl"/>
<xsl:import href="ServiceInterfaces/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="ServiceInterfaces/Vendor.DatabaseLogging.ServiceInterfaces.csproj.xsl"/>

<xsl:import href="ServiceSetup/Product.wxs.xsl"/>
<xsl:import href="ServiceSetup/Vendor.DatabaseLogging.ServiceSetup.wixproj.xsl"/>
<xsl:template name="generate.vendor.logging.service">
<xsl:param name="LoggingProductName"/>
<xsl:param name="LoggingManufacturerName"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ProductCode"/>
<xsl:param name="ProductVersion"/>
<xsl:param name="UpgradeCode"/>
<xsl:param name="W3CNamespaceVendorBaseURI"/>
<xsl:param name="LoggingService"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="LoggingBaseAddress"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="ServiceCertFingerPrint"/>
<xsl:param name="STSCertFingerPrint"/>

<!-- According to the structural nature, building the namespace may be automated -->
<!-- Decide about how to structure the URI's (p.95)-->
<xsl:variable name="ContractNS"><xsl:value-of select="$W3CNamespaceVendorBaseURI"/>/logging</xsl:variable>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/ILoggingService.cs" method="text">
<xsl:call-template name="ILoggingService.cs">
		<xsl:with-param name="W3CNamespaceURI"><xsl:value-of select="$ContractNS"/>/contract</xsl:with-param><!-- Taken from Web Service Contract Design and Versioning (p.94)-->
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/LogMessage.cs" method="text">
<xsl:call-template name="LogMessage.cs">
		<xsl:with-param name="W3CNamespaceURI"><xsl:value-of select="$ContractNS"/>/schema</xsl:with-param>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/LogMessageReply.cs" method="text">
<xsl:call-template name="LogMessageReply.cs">
		<xsl:with-param name="W3CNamespaceURI"><xsl:value-of select="$ContractNS"/>/schema</xsl:with-param>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/LogMessageRequest.cs" method="text">
<xsl:call-template name="LogMessageRequest.cs">
		
		<xsl:with-param name="W3CNamespaceURI"><xsl:value-of select="$ContractNS"/>/schema</xsl:with-param>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceInterfaces.AssemblyInfo.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces/{$LoggingNamespaceName}.DatabaseLogging.ServiceInterfaces.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceInterfaces.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<xsl:if test="$LoggingService='generate'">

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceSetup/Product.wxs" method="text">
<xsl:call-template name="Product.wxs">
		<xsl:with-param name="LoggingProductName" select="$LoggingProductName"/>
		<xsl:with-param name="LoggingManufacturerName" select="$LoggingManufacturerName"/>
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="ProductCode" select="$ProductCode"/>
		<xsl:with-param name="ProductVersion" select="$ProductVersion"/>
		<xsl:with-param name="UpgradeCode" select="$UpgradeCode"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceSetup/{$LoggingNamespaceName}.DatabaseLogging.ServiceSetup.wixproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceSetup.wixproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="ProductCode" select="$ProductCode"/>
		<xsl:with-param name="ProductVersion" select="$ProductVersion"/>
		<xsl:with-param name="UpgradeCode" select="$UpgradeCode"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/App.config" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.App.config">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="LoggingBaseAddress" select="$LoggingBaseAddress"/>
		<xsl:with-param name="ServiceCertFingerPrint" select="$ServiceCertFingerPrint"/>
		<xsl:with-param name="STSCertFingerPrint" select="$STSCertFingerPrint"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/Program.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.Program.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost.Designer.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.Designer.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.AssemblyInfo.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost/{$LoggingNamespaceName}.DatabaseLogging.ServiceHost.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.ServiceHost.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Service/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.AssemblyInfo.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Service/{$LoggingNamespaceName}.DatabaseLogging.Service.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Service.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Service/LoggingService.cs" method="text">
<xsl:call-template name="LoggingService.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>



<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessEntities/XPO/Application.cs" method="text">
<xsl:call-template name="XPLiteObject.Application.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessEntities/XPO/Application_Environment.cs" method="text">
<xsl:call-template name="XPLiteObject.Application_Environment.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessEntities/XPO/DeploymentEnvironment.cs" method="text">
<xsl:call-template name="XPLiteObject.DeploymentEnvironment.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessEntities/XPO/LogEntry.cs" method="text">
<xsl:call-template name="XPLiteObject.LogEntry.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessEntities/XPO/Machine.cs" method="text">
<xsl:call-template name="XPLiteObject.Machine.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Application.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Application.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Application_Environment.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Application_Environment.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/DeploymentEnvironment.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.DeploymentEnvironment.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/GeoLocation.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.GeoLocation.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/IPAddress.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.IPAddress.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/LogEntry.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.LogEntry.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/BusinessTableEntities/XPO/Machine.cs" method="text">
<xsl:call-template name="Table.XPLiteObject.Machine.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Common.AssemblyInfo.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/{$LoggingNamespaceName}.DatabaseLogging.Common.csproj" method="text">
<xsl:call-template name="Vendor.DatabaseLogging.Common.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/{$LoggingNamespaceName}.DatabaseLogging.Common/DataStoreFactory.cs" method="text">
<xsl:call-template name="ServerDataStoreFactory.cs">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

</xsl:if>

</xsl:template>
</xsl:stylesheet>