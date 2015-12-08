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
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="XafWinClient.Win.csproj">
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003" ToolsVersion="<xsl:value-of select="$ToolsVersion"/>"&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProductVersion&gt;9.0.30729&lt;/ProductVersion&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;ProjectGuid&gt;{5CFACD07-A09F-4179-9D38-F2BC4A22D1B7}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;WinExe&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;XafWinClient.Win&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;XafWinClient.Win&lt;/AssemblyName&gt;
    &lt;ApplicationIcon&gt;ExpressApp.ico&lt;/ApplicationIcon&gt;
    &lt;TargetFrameworkVersion&gt;v4.0&lt;/TargetFrameworkVersion&gt;
    &lt;TargetFrameworkProfile /&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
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
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;bin\Release\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
    &lt;Prefer32Bit&gt;false&lt;/Prefer32Bit&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'EasyTest|AnyCPU' "&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;OutputPath&gt;bin\EasyTest\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;DEBUG;EASYTEST&lt;/DefineConstants&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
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
    &lt;Reference Include="DevExpress.ExpressApp.Objects.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Security.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Utils.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.BonusSkins.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Printing.<xsl:value-of select="$DevExpressFileVersion"/>.Core"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Images.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.ExpressApp.Win.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Persistent.Base.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Persistent.BaseImpl.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraPrinting.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraGrid.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraBars.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraEditors.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraLayout.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.XtraNavBar.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System"&gt;
      &lt;Name&gt;System&lt;/Name&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System.configuration"&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System.Data"&gt;
      &lt;Name&gt;System.Data&lt;/Name&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System.Drawing"&gt;
      &lt;Name&gt;System.Drawing&lt;/Name&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System.ServiceModel" /&gt;
    &lt;Reference Include="System.Windows.Forms"&gt;
      &lt;Name&gt;System.Windows.Forms&lt;/Name&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System.Xml"&gt;
      &lt;Name&gt;System.XML&lt;/Name&gt;
      &lt;Private&gt;False&lt;/Private&gt;
    &lt;/Reference&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="Program.cs" /&gt;
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
    &lt;EmbeddedResource Include="Properties\Resources.resx"&gt;
      &lt;Generator&gt;ResXFileCodeGenerator&lt;/Generator&gt;
      &lt;LastGenOutput&gt;Resources.Designer.cs&lt;/LastGenOutput&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WinApplication.resx"&gt;
      &lt;DependentUpon&gt;WinApplication.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;Compile Include="Properties\Resources.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DependentUpon&gt;Resources.resx&lt;/DependentUpon&gt;
      &lt;DesignTime&gt;True&lt;/DesignTime&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WinApplication.cs" /&gt;
    &lt;Compile Include="WinApplication.Designer.cs"&gt;
      &lt;DependentUpon&gt;WinApplication.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;None Include="App.config"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/None&gt;
    &lt;Content Include="Model.xafml"&gt;
      &lt;CopyToOutputDirectory&gt;Always&lt;/CopyToOutputDirectory&gt;
    &lt;/Content&gt;
    &lt;None Include="Properties\Settings.settings"&gt;
      &lt;Generator&gt;SettingsSingleFileGenerator&lt;/Generator&gt;
      &lt;LastGenOutput&gt;Settings.Designer.cs&lt;/LastGenOutput&gt;
    &lt;/None&gt;
    &lt;Compile Include="Properties\Settings.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DependentUpon&gt;Settings.settings&lt;/DependentUpon&gt;
      &lt;DesignTimeSharedInput&gt;True&lt;/DesignTimeSharedInput&gt;
    &lt;/Compile&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Content Include="ExpressApp.ico" /&gt;
    &lt;None Include="Images\ReadMe.txt" /&gt;
    &lt;None Include="ReadMe.txt" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;ProjectReference Include="..\XafWinClient.Module.Win\XafWinClient.Module.Win.csproj"&gt;
      &lt;Project&gt;{072362F2-3199-46B2-AAC9-1BA30F125BE6}&lt;/Project&gt;
      &lt;Name&gt;XafWinClient.Module.Win&lt;/Name&gt;
    &lt;/ProjectReference&gt;
    &lt;ProjectReference Include="..\XafWinClient.Module\XafWinClient.Module.csproj"&gt;
      &lt;Project&gt;{D07C9FB1-D2EC-4ECE-AB64-60B87DB9A825}&lt;/Project&gt;
      &lt;Name&gt;XafWinClient.Module&lt;/Name&gt;
    &lt;/ProjectReference&gt;
  &lt;/ItemGroup&gt;
  &lt;Import Project="$(MSBuildBinPath)\Microsoft.CSharp.targets" /&gt;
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
