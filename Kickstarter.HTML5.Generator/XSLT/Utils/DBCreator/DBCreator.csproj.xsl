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
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="DBCreator.csproj">
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project ToolsVersion="<xsl:value-of select="$ToolsVersion"/>" DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003"&gt;
  &lt;Import Project="$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props" Condition="Exists('$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props')" /&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProjectGuid&gt;{4F16647F-76AD-46B3-90ED-F04AAA70A271}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;Exe&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;DBCreator&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;DBCreator&lt;/AssemblyName&gt;
    &lt;TargetFrameworkVersion&gt;v4.0&lt;/TargetFrameworkVersion&gt;
    &lt;FileAlignment&gt;512&lt;/FileAlignment&gt;
    &lt;TargetFrameworkProfile /&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;Optimize&gt;false&lt;/Optimize&gt;
    &lt;OutputPath&gt;bin\Debug\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;DEBUG;TRACE&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
    &lt;Prefer32Bit&gt;false&lt;/Prefer32Bit&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' "&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;bin\Release\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
    &lt;Prefer32Bit&gt;false&lt;/Prefer32Bit&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition="'$(Configuration)|$(Platform)' == 'AzureDebug|AnyCPU'"&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;OutputPath&gt;bin\AzureDebug\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;DEBUG;AzureDebug;Azure&lt;/DefineConstants&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;CodeAnalysisRuleSet&gt;MinimumRecommendedRules.ruleset&lt;/CodeAnalysisRuleSet&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition="'$(Configuration)|$(Platform)' == 'AzureRelease|AnyCPU'"&gt;
    &lt;OutputPath&gt;bin\AzureRelease\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;AzureRelease;Azure&lt;/DefineConstants&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;CodeAnalysisRuleSet&gt;MinimumRecommendedRules.ruleset&lt;/CodeAnalysisRuleSet&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Reference Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Security.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Persistent.Base.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Persistent.BaseImpl.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      
    &lt;/Reference&gt;
    &lt;Reference Include="System" /&gt;
    &lt;Reference Include="System.Configuration" /&gt;
    &lt;Reference Include="System.Core" /&gt;
    &lt;Reference Include="System.Drawing" /&gt;
    &lt;Reference Include="System.Xml.Linq" /&gt;
    &lt;Reference Include="System.Data.DataSetExtensions" /&gt;
    &lt;Reference Include="Microsoft.CSharp" /&gt;
    &lt;Reference Include="System.Data" /&gt;
    &lt;Reference Include="System.Xml" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="..\..\Services\CustomAuthenticationService\DataServiceHelper.cs"&gt;
      &lt;Link&gt;DataServiceHelper.cs&lt;/Link&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="DBUpdater.cs" /&gt;
    &lt;Compile Include="Program.cs" /&gt;
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
    &lt;Compile Include="Properties\Resource.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DesignTime&gt;True&lt;/DesignTime&gt;
      &lt;DependentUpon&gt;Resource.resx&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="app.config" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;ProjectReference Include="..\..\Clients\XafWinClient\BusinessObjectsLibrary\BusinessObjectsLibrary.csproj"&gt;
      &lt;Project&gt;{8ac0d02c-34d4-40b4-bec1-9e8ad12a8c23}&lt;/Project&gt;
      &lt;Name&gt;BusinessObjectsLibrary&lt;/Name&gt;
    &lt;/ProjectReference&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="Resources\Mary.jpg" /&gt;
    &lt;EmbeddedResource Include="Resources\Sam.jpg" /&gt;
    &lt;EmbeddedResource Include="Resources\John.jpg" /&gt;
    &lt;Content Include="Azure_XAF_AuthenticationDemoDB.sql" /&gt;
    &lt;EmbeddedResource Include="Properties\Resource.resx"&gt;
      &lt;Generator&gt;ResXFileCodeGenerator&lt;/Generator&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
      &lt;LastGenOutput&gt;Resource.Designer.cs&lt;/LastGenOutput&gt;
    &lt;/EmbeddedResource&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup /&gt;
  &lt;Import Project="$(MSBuildToolsPath)\Microsoft.CSharp.targets" /&gt;
  &lt;!-- To modify your build process, add your task inside one of the targets below and uncomment it. 
       Other similar extension points exist, see Microsoft.Common.targets.
  &lt;Target Name="BeforeBuild"&gt;
  &lt;/Target&gt;
  &lt;Target Name="AfterBuild"&gt;
  &lt;/Target&gt;
  --&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>
