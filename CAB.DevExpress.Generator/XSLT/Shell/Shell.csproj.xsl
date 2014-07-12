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

<xsl:template name="Shell.csproj">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="LastPublishVersion"/>
<xsl:param name="PublisherName"/>
<xsl:param name="SupportUrl"/>
<xsl:param name="ManifestCertificateThumbprint"/>
<xsl:param name="ManifestKeyFile"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/><xsl:param name="USE_XPO"/><xsl:param name="DB_ENGINE"/>&lt;Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003" ToolsVersion="3.5"&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProductVersion&gt;9.0.30729&lt;/ProductVersion&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;ProjectGuid&gt;{62B89443-7C08-4753-9C43-F53DABF7549D}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;WinExe&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;<xsl:value-of select="$ApplicationName"/>Shell&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;<xsl:value-of select="$ApplicationName"/>Shell&lt;/AssemblyName&gt;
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
    &lt;IsWebBootstrapper&gt;false&lt;/IsWebBootstrapper&gt;
<xsl:if test="$ManifestKeyFile!=''">
    &lt;ManifestCertificateThumbprint&gt;<xsl:value-of select="$ManifestCertificateThumbprint"/>&lt;/ManifestCertificateThumbprint&gt;
    &lt;ManifestKeyFile&gt;<xsl:value-of select="$ManifestKeyFile"/>&lt;/ManifestKeyFile&gt;
    &lt;GenerateManifests&gt;true&lt;/GenerateManifests&gt;
    &lt;SignManifests&gt;true&lt;/SignManifests&gt;
</xsl:if>
<xsl:if test="$PublisherName!=''">
    &lt;PublishUrl&gt;\\Vmhost.behrens.de\lothar\ClickOncePublish\<xsl:value-of select="$ApplicationName"/>\&lt;/PublishUrl&gt;
    &lt;Install&gt;true&lt;/Install&gt;
    &lt;InstallFrom&gt;Unc&lt;/InstallFrom&gt;
    &lt;UpdateEnabled&gt;true&lt;/UpdateEnabled&gt;
    &lt;UpdateMode&gt;Foreground&lt;/UpdateMode&gt;
    &lt;PublisherName&gt;<xsl:value-of select="$PublisherName"/>&lt;/PublisherName&gt;
    &lt;SupportUrl&gt;<xsl:value-of select="$SupportUrl"/>&lt;/SupportUrl&gt;
</xsl:if>
    &lt;ProductName&gt;<xsl:value-of select="$ApplicationName"/> Prototyp&lt;/ProductName&gt;
    &lt;UpdateInterval&gt;7&lt;/UpdateInterval&gt;
    &lt;UpdateIntervalUnits&gt;Days&lt;/UpdateIntervalUnits&gt;
    &lt;UpdatePeriodically&gt;false&lt;/UpdatePeriodically&gt;
    &lt;UpdateRequired&gt;false&lt;/UpdateRequired&gt;
    &lt;CreateDesktopShortcut&gt;true&lt;/CreateDesktopShortcut&gt;
    &lt;MapFileExtensions&gt;true&lt;/MapFileExtensions&gt;
    &lt;ApplicationRevision&gt;0&lt;/ApplicationRevision&gt;
    &lt;ApplicationVersion&gt;1.0.0.0&lt;/ApplicationVersion&gt;
    &lt;UseApplicationTrust&gt;false&lt;/UseApplicationTrust&gt;
    &lt;BootstrapperEnabled&gt;true&lt;/BootstrapperEnabled&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;Optimize&gt;false&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;DEBUG;UseRibbonForm&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
    &lt;UseVSHostingProcess&gt;false&lt;/UseVSHostingProcess&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' "&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;UseRibbonForm&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
	&lt;Reference Include="DevExpress.BonusSkins.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Printing.<xsl:value-of select="$DevExpressFileVersion"/>.Core, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.OfficeSkins.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Utils.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraBars.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraEditors.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraGrid.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraNavBar.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>.UI, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>.Extensions, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="Microsoft.Practices.ObjectBuilder, Version=1.0.51206.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Microsoft.Practices.ObjectBuilder.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
<xsl:if test="$USE_XPO='yes'">
    &lt;Reference Include="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
</xsl:if>
<xsl:if test="$DB_ENGINE='postgresql'">
    &lt;Reference Include="Npgsql, Version=2.0.8.0, Culture=neutral, PublicKeyToken=5d8b90d52f46fda7, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Npgsql.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
</xsl:if>
    &lt;Reference Include="ShellCommon"&gt;
      &lt;HintPath&gt;..\bin\ShellCommon.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System" /&gt;
    &lt;Reference Include="System.configuration" /&gt;
    &lt;Reference Include="System.Data" /&gt;
    &lt;Reference Include="System.Deployment" /&gt;
    &lt;Reference Include="System.Drawing" /&gt;
    &lt;Reference Include="System.Windows.Forms" /&gt;
    &lt;Reference Include="System.Xml" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="..\CommonDefinitions\CommonDefinitions.cs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="ShellApplication.cs" /&gt;
    &lt;Compile Include="ShellForm.cs"&gt;
      &lt;SubType&gt;Form&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="ShellForm.Designer.cs"&gt;
      &lt;DependentUpon&gt;ShellForm.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="RibbonSkins.cs" /&gt;
    &lt;Compile Include="RibbonWindows.cs" /&gt;
    &lt;Compile Include="Skins.cs" /&gt;
    &lt;Compile Include="Config\MenuItemElement.cs" /&gt;
    &lt;Compile Include="Config\MenuItemElementCollection.cs" /&gt;
    &lt;Compile Include="Config\ShellItemsSection.cs" /&gt;
    &lt;Compile Include="ShellRibbonForm.cs"&gt;
      &lt;SubType&gt;Form&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="ShellRibbonForm.Designer.cs"&gt;
      &lt;DependentUpon&gt;ShellRibbonForm.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WindowMenu.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="SkinMenu.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
    &lt;EmbeddedResource Include="ShellForm.resx"&gt;
      &lt;DependentUpon&gt;ShellForm.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="ShellRibbonForm.resx"&gt;
      &lt;DependentUpon&gt;ShellRibbonForm.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="Properties\Resources.resx"&gt;
      &lt;Generator&gt;ResXFileCodeGenerator&lt;/Generator&gt;
      &lt;LastGenOutput&gt;Resources.Designer.cs&lt;/LastGenOutput&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;Compile Include="Properties\Resources.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DependentUpon&gt;Resources.resx&lt;/DependentUpon&gt;
      &lt;DesignTime&gt;True&lt;/DesignTime&gt;
    &lt;/Compile&gt;
    &lt;None Include="App.config"&gt;
      &lt;CopyToOutputDirectory&gt;PreserveNewest&lt;/CopyToOutputDirectory&gt;
    &lt;/None&gt;
    &lt;None Include="Properties\Settings.settings"&gt;
      &lt;Generator&gt;SettingsSingleFileGenerator&lt;/Generator&gt;
      &lt;LastGenOutput&gt;Settings.Designer.cs&lt;/LastGenOutput&gt;
    &lt;/None&gt;
    &lt;Compile Include="Properties\Settings.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DependentUpon&gt;Settings.settings&lt;/DependentUpon&gt;
      &lt;DesignTimeSharedInput&gt;True&lt;/DesignTimeSharedInput&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="UIElementBuilder.cs" /&gt;
    &lt;Compile Include="WindowMenuHelper.cs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;ProjectReference Include="..\..\..\Blocks\CABDevExpress.ExtensionKit\CABDevExpress.ExtensionKit.csproj"&gt;
      &lt;Project&gt;{811DD8C8-6696-4566-A142-8ED28759D7A5}&lt;/Project&gt;
      &lt;Name&gt;CABDevExpress.ExtensionKit&lt;/Name&gt;
    &lt;/ProjectReference&gt;
    &lt;ProjectReference Include="..\..\..\Blocks\CAB\CS\Source\CompositeUI.WinForms\CompositeUI.WinForms.csproj"&gt;
      &lt;Project&gt;{073BCD60-F2FB-4DB9-92FB-403C8F9E8DD0}&lt;/Project&gt;
      &lt;Name&gt;CompositeUI.WinForms&lt;/Name&gt;
    &lt;/ProjectReference&gt;
    &lt;ProjectReference Include="..\..\..\Blocks\CAB\CS\Source\CompositeUI\CompositeUI.csproj"&gt;
      &lt;Project&gt;{C478E40B-A05E-4C69-9AB3-7A3BB374243F}&lt;/Project&gt;
      &lt;Name&gt;CompositeUI&lt;/Name&gt;
    &lt;/ProjectReference&gt;
    &lt;ProjectReference Include="..\Security\<xsl:value-of select="$ApplicationName"/>Security.csproj"&gt;
      &lt;Project&gt;{5461523c-4dce-4672-bc72-7f0c99501f44}&lt;/Project&gt;
      &lt;Name&gt;<xsl:value-of select="$ApplicationName"/>Security&lt;/Name&gt;
    &lt;/ProjectReference&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Content Include="..\bin\<xsl:value-of select="$ApplicationName"/>Common.dll"&gt;
      &lt;CopyToOutputDirectory&gt;Always&lt;/CopyToOutputDirectory&gt;
    &lt;/Content&gt;
    &lt;Content Include="..\bin\<xsl:value-of select="$ApplicationName"/>Module.dll"&gt;
      &lt;CopyToOutputDirectory&gt;Always&lt;/CopyToOutputDirectory&gt;
    &lt;/Content&gt;
    &lt;Content Include="ProfileCatalog.xml"&gt;
      &lt;CopyToOutputDirectory&gt;Always&lt;/CopyToOutputDirectory&gt;
    &lt;/Content&gt;
    &lt;None Include="..\..\..\Images\Exit32.png" /&gt;
    &lt;None Include="..\..\..\Images\Exit16.png" /&gt;
    &lt;None Include="..\..\..\Images\About32.png" /&gt;
    &lt;None Include="..\..\..\Images\About16.png" /&gt;
    &lt;None Include="..\..\..\Images\Exit.ico" /&gt;
    &lt;None Include="..\..\..\Images\About.ico" /&gt;
    &lt;None Include="..\..\..\Images\WindowsCascade.ico" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileVert32.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileVert16.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileHoriz32.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileHoriz16.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowCascade32.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowCascade16.png" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileVert.ico" /&gt;
    &lt;None Include="..\..\..\Images\WindowsTileHoriz.ico" /&gt;
<xsl:if test="$ManifestKeyFile!=''">
    &lt;None Include="<xsl:value-of select="$ManifestKeyFile"/>" /&gt;
</xsl:if>
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;BootstrapperPackage Include="Microsoft.Net.Client.3.5"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;ProductName&gt;.NET Framework Client Profile&lt;/ProductName&gt;
      &lt;Install&gt;false&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
    &lt;BootstrapperPackage Include="Microsoft.Net.Framework.2.0"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;ProductName&gt;.NET Framework 2.0 %28x86%29&lt;/ProductName&gt;
      &lt;Install&gt;false&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
    &lt;BootstrapperPackage Include="Microsoft.Net.Framework.3.0"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;ProductName&gt;.NET Framework 3.0 %28x86%29&lt;/ProductName&gt;
      &lt;Install&gt;false&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
    &lt;BootstrapperPackage Include="Microsoft.Net.Framework.3.5"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;ProductName&gt;.NET Framework 3.5&lt;/ProductName&gt;
      &lt;Install&gt;false&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
    &lt;BootstrapperPackage Include="Microsoft.Net.Framework.3.5.SP1"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;ProductName&gt;.NET Framework 3.5 SP1&lt;/ProductName&gt;
      &lt;Install&gt;true&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
<xsl:if test="$USE_XPO='yes'">
    &lt;PublishFile Include="DevExpress.XPO.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
</xsl:if>
    &lt;PublishFile Include="DevExpress.BonusSkins.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.Charts.<xsl:value-of select="$DevExpressFileVersion"/>.Core"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.Printing.<xsl:value-of select="$DevExpressFileVersion"/>.Core"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.Utils.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraBars.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>.UI"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraEditors.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraGrid.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraLayout.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraNavBar.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.CodeParser.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraPrinting.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.Reports.<xsl:value-of select="$DevExpressFileVersion"/>.Designer"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>.Extensions"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.PivotGrid.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraPivotGrid.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.RichEdit.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.RichEdit.<xsl:value-of select="$DevExpressFileVersion"/>.Core"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraRichEdit.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraTreeList.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraVerticalGrid.<xsl:value-of select="$DevExpressFileVersion"/>"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.PivotGrid.<xsl:value-of select="$DevExpressFileVersion"/>.Core"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>.Extensions"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="ProfileCatalog.xml"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;File&lt;/FileType&gt;
    &lt;/PublishFile&gt;
    &lt;PublishFile Include="SMDiagnostics"&gt;
      &lt;Visible&gt;False&lt;/Visible&gt;
      &lt;Group&gt;
      &lt;/Group&gt;
      &lt;TargetPath&gt;
      &lt;/TargetPath&gt;
      &lt;PublishState&gt;Include&lt;/PublishState&gt;
      &lt;IncludeHash&gt;True&lt;/IncludeHash&gt;
      &lt;FileType&gt;Assembly&lt;/FileType&gt;
    &lt;/PublishFile&gt;  &lt;/ItemGroup&gt;
  &lt;Import Project="$(MSBuildBinPath)\Microsoft.CSharp.targets" /&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>