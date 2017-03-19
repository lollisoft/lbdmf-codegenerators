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

<xsl:template name="DataStoreService.csproj">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project ToolsVersion="4.0" DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003"&gt;
  &lt;Import Project="$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props" Condition="Exists('$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props')" /&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProjectGuid&gt;{943A8233-7603-4970-AD13-FB46866718E5}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;WinExe&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;<xsl:value-of select="$ApplicationName"/>DataStoreService&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;<xsl:value-of select="$ApplicationName"/>DataStoreService&lt;/AssemblyName&gt;
    &lt;TargetFrameworkVersion&gt;v4.0&lt;/TargetFrameworkVersion&gt;
    &lt;FileAlignment&gt;512&lt;/FileAlignment&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;Optimize&gt;false&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;DEBUG;TRACE&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' "&gt;
    &lt;PlatformTarget&gt;AnyCPU&lt;/PlatformTarget&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition="'$(Configuration)|$(Platform)' == 'Debug|x86'"&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;DEBUG;TRACE&lt;/DefineConstants&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;PlatformTarget&gt;x86&lt;/PlatformTarget&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;CodeAnalysisRuleSet&gt;MinimumRecommendedRules.ruleset&lt;/CodeAnalysisRuleSet&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition="'$(Configuration)|$(Platform)' == 'Release|x86'"&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE&lt;/DefineConstants&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;PlatformTarget&gt;x86&lt;/PlatformTarget&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;CodeAnalysisRuleSet&gt;MinimumRecommendedRules.ruleset&lt;/CodeAnalysisRuleSet&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Reference Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL"&gt;
      &lt;Private&gt;True&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL"&gt;
      &lt;Private&gt;True&lt;/Private&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="<xsl:value-of select="$ApplicationName"/>Common"&gt;
      &lt;HintPath&gt;..\bin\<xsl:value-of select="$ApplicationName"/>Common.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging, Version=1.0.0.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\bin\<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces, Version=1.0.0.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\bin\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="Microsoft.IdentityModel, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="System" /&gt;
    &lt;Reference Include="System.configuration" /&gt;
    &lt;Reference Include="System.Configuration.Install" /&gt;
    &lt;Reference Include="System.Core" /&gt;
    &lt;Reference Include="System.IdentityModel" /&gt;
    &lt;Reference Include="System.Management" /&gt;
    &lt;Reference Include="System.Runtime.Serialization" /&gt;
    &lt;Reference Include="System.ServiceModel" /&gt;
    &lt;Reference Include="System.Xml.Linq" /&gt;
    &lt;Reference Include="System.Data.DataSetExtensions" /&gt;
    &lt;Reference Include="Microsoft.CSharp" /&gt;
    &lt;Reference Include="System.Data" /&gt;
    &lt;Reference Include="System.ServiceProcess" /&gt;
    &lt;Reference Include="System.Xml" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="<xsl:value-of select="$ApplicationName"/>DataStore.cs" /&gt;
    &lt;Compile Include="<xsl:value-of select="$ApplicationName"/>Service.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="<xsl:value-of select="$ApplicationName"/>Service.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$ApplicationName"/>Service.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="LoggingServiceTracer.cs" /&gt;
    &lt;Compile Include="Program.cs" /&gt;
    &lt;Compile Include="InMemoryIssuedTokenCache.cs" /&gt;
    &lt;Compile Include="ProjectInstaller.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="ProjectInstaller.Designer.cs"&gt;
      &lt;DependentUpon&gt;ProjectInstaller.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;EmbeddedResource Include="<xsl:value-of select="$ApplicationName"/>Service.resx"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$ApplicationName"/>Service.cs&lt;/DependentUpon&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="ProjectInstaller.resx"&gt;
      &lt;DependentUpon&gt;ProjectInstaller.cs&lt;/DependentUpon&gt;
    &lt;/EmbeddedResource&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="App.config"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/None&gt;
  &lt;/ItemGroup&gt;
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