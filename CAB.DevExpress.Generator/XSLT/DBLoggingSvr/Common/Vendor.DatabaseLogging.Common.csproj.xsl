<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
 - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of .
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
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="Vendor.DatabaseLogging.Common.csproj">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003" ToolsVersion="<xsl:value-of select="$ToolsVersion"/>"&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProductVersion&gt;9.0.30729&lt;/ProductVersion&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;ProjectGuid&gt;{5461523C-4DCE-4672-BC72-7F0C99501F43}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;Library&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Common&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Common&lt;/AssemblyName&gt;
    &lt;SccProjectName&gt;
    &lt;/SccProjectName&gt;
    &lt;SccLocalPath&gt;
    &lt;/SccLocalPath&gt;
    &lt;SccAuxPath&gt;
    &lt;/SccAuxPath&gt;
    &lt;SccProvider&gt;
    &lt;/SccProvider&gt;
    &lt;FileUpgradeFlags&gt;
    &lt;/FileUpgradeFlags&gt;
    &lt;OldToolsVersion&gt;<xsl:value-of select="$OldToolsVersion"/>&lt;/OldToolsVersion&gt;
    &lt;TargetFrameworkVersion&gt;<xsl:value-of select="$TargetFrameworkVersion"/>&lt;/TargetFrameworkVersion&gt;
    &lt;TargetFrameworkProfile /&gt;
    &lt;UpgradeBackupLocation&gt;
    &lt;/UpgradeBackupLocation&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;Optimize&gt;false&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;DEBUG;TRACE;USE_XPO&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' "&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;USE_XPO&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Reference Include="DevExpress.Data.v15.2, Version=15.2.3.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Xpo.v15.2, Version=15.2.3.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="System" /&gt;
    &lt;Reference Include="System.Data" /&gt;
    &lt;Reference Include="System.Xml" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;<!--
    &lt;Compile Include="BusinessTableEntities\Application.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\Machine.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\DeploymentEnvironment.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\Application_Environment.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\LogEntry.cs" /&gt;-->
    &lt;Compile Include="BusinessTableEntities\XPO\Application.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\Machine.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\DeploymentEnvironment.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\Application_Environment.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\GeoLocation.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\IPAddress.cs" /&gt;
    &lt;Compile Include="BusinessTableEntities\XPO\LogEntry.cs" /&gt;
    &lt;Compile Include="DataStoreFactory.cs" /&gt;
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;Import Project="$(MSBuildBinPath)\Microsoft.CSharp.targets" /&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>