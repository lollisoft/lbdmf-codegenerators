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

<xsl:template name="Module.csproj">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="USE_AUTH"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="USE_XPO"/><xsl:param name="DB_ENGINE"/>&lt;Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003" ToolsVersion="<xsl:value-of select="$ToolsVersion"/>"&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;AnyCPU&lt;/Platform&gt;
    &lt;ProductVersion&gt;9.0.30729&lt;/ProductVersion&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;ProjectGuid&gt;{F5E262B3-2535-4579-B2A6-3FC5BD45EABB}&lt;/ProjectGuid&gt;
    &lt;OutputType&gt;Library&lt;/OutputType&gt;
    &lt;AppDesignerFolder&gt;Properties&lt;/AppDesignerFolder&gt;
    &lt;RootNamespace&gt;<xsl:value-of select="$ApplicationName"/>Module&lt;/RootNamespace&gt;
    &lt;AssemblyName&gt;<xsl:value-of select="$ApplicationName"/>Module&lt;/AssemblyName&gt;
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
    &lt;PublishUrl&gt;publish\&lt;/PublishUrl&gt;
    &lt;Install&gt;true&lt;/Install&gt;
    &lt;InstallFrom&gt;Disk&lt;/InstallFrom&gt;
    &lt;UpdateEnabled&gt;false&lt;/UpdateEnabled&gt;
    &lt;UpdateMode&gt;Foreground&lt;/UpdateMode&gt;
    &lt;UpdateInterval&gt;7&lt;/UpdateInterval&gt;
    &lt;UpdateIntervalUnits&gt;Days&lt;/UpdateIntervalUnits&gt;
    &lt;UpdatePeriodically&gt;false&lt;/UpdatePeriodically&gt;
    &lt;UpdateRequired&gt;false&lt;/UpdateRequired&gt;
    &lt;MapFileExtensions&gt;true&lt;/MapFileExtensions&gt;
    &lt;ApplicationRevision&gt;0&lt;/ApplicationRevision&gt;
    &lt;ApplicationVersion&gt;1.0.0.%2a&lt;/ApplicationVersion&gt;
    &lt;UseApplicationTrust&gt;false&lt;/UseApplicationTrust&gt;
    &lt;BootstrapperEnabled&gt;true&lt;/BootstrapperEnabled&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' "&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;DebugType&gt;full&lt;/DebugType&gt;
    &lt;Optimize&gt;false&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;DEBUG;UseRibbonForm<xsl:if test="$USE_XPO='yes'">;USE_XPO</xsl:if>&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' "&gt;
    &lt;DebugType&gt;pdbonly&lt;/DebugType&gt;
    &lt;Optimize&gt;true&lt;/Optimize&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;DefineConstants&gt;TRACE;UseRibbonForm<xsl:if test="$USE_XPO='yes'">;USE_XPO</xsl:if>&lt;/DefineConstants&gt;
    &lt;ErrorReport&gt;prompt&lt;/ErrorReport&gt;
    &lt;WarningLevel&gt;4&lt;/WarningLevel&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Reference Include="DevExpress.Printing.<xsl:value-of select="$DevExpressFileVersion"/>.Core, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
<xsl:if test="$USE_XPO='yes'">
    &lt;Reference Include="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
<xsl:if test="$DB_ENGINE='postgresql'">
    &lt;Reference Include="Npgsql, Version=2.0.8.0, Culture=neutral, PublicKeyToken=5d8b90d52f46fda7, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Npgsql.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
</xsl:if>
</xsl:if>
    &lt;Reference Include="DevExpress.XtraPrinting.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraReports.<xsl:value-of select="$DevExpressFileVersion"/>.Extensions, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Utils.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraBars.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.Charts.<xsl:value-of select="$DevExpressFileVersion"/>.Core, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
    &lt;Reference Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
    &lt;Reference Include="DevExpress.XtraCharts.<xsl:value-of select="$DevExpressFileVersion"/>.UI, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraEditors.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraGrid.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraLayout.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
    &lt;Reference Include="DevExpress.XtraNavBar.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.RichEdit.<xsl:value-of select="$DevExpressFileVersion"/>.Core, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="DevExpress.XtraRichEdit.<xsl:value-of select="$DevExpressFileVersion"/>, Version=<xsl:value-of select="$DevExpressVersion"/>, Culture=neutral, PublicKeyToken=b88d1754d700e49a, processorArchitecture=MSIL" /&gt;
    &lt;Reference Include="Microsoft.Practices.ObjectBuilder, Version=1.0.51206.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Microsoft.Practices.ObjectBuilder.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
<xsl:if test="$USE_AUTH='yes'">
    &lt;Reference Include="Microsoft.Practices.EnterpriseLibrary.Common, Version=3.1.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Microsoft.Practices.EnterpriseLibrary.Common.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="Microsoft.Practices.EnterpriseLibrary.Security, Version=3.1.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Lib\Microsoft.Practices.EnterpriseLibrary.Security.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
</xsl:if>
    &lt;Reference Include="ShellCommon"&gt;
      &lt;HintPath&gt;..\bin\ShellCommon.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="System" /&gt;
    &lt;Reference Include="System.configuration" /&gt;
    &lt;Reference Include="System.ServiceModel" /&gt;
    &lt;Reference Include="System.Data" /&gt;
    &lt;Reference Include="System.Design" /&gt;
    &lt;Reference Include="System.Drawing" /&gt;
    &lt;Reference Include="System.Windows.Forms" /&gt;
    &lt;Reference Include="System.Xml" /&gt;
    &lt;Reference Include="System.Runtime.Serialization" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="MaskedTextProvider.cs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="GenericDataLayoutCRUDFormView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="GenericDataLayoutCRUDFormView.Designer.cs"&gt;
      &lt;DependentUpon&gt;GenericDataLayoutCRUDFormView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="Constants\CommandNames.cs" /&gt;
    &lt;Compile Include="Constants\EventNames.cs" /&gt;
    &lt;Compile Include="Constants\ExtensionSiteNames.cs" /&gt;
    &lt;Compile Include="Constants\SmartPartNames.cs" /&gt;
    &lt;Compile Include="Constants\WorkItemStates.cs" /&gt;
    &lt;Compile Include="Constants\WorkspaceNames.cs" /&gt;
    &lt;Compile Include="Properties\Resources.Designer.cs"&gt;
      &lt;AutoGen&gt;True&lt;/AutoGen&gt;
      &lt;DesignTime&gt;True&lt;/DesignTime&gt;
      &lt;DependentUpon&gt;Resources.resx&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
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
    &lt;Compile Include="Services\<xsl:value-of select="$FormularName"/>QueueService.cs" /&gt;
    <!--&lt;Compile Include="Services\<xsl:value-of select="$FormularName"/>Service.cs" /&gt;-->
</xsl:for-each>

<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>
    &lt;Compile Include="Services\<xsl:value-of select="$TableName"/>Service.cs" /&gt;
</xsl:for-each>



    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\About<xsl:value-of select="$ApplicationName"/>View.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\About<xsl:value-of select="$ApplicationName"/>View.Designer.cs"&gt;
      &lt;DependentUpon&gt;About<xsl:value-of select="$ApplicationName"/>View.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\<xsl:value-of select="$ApplicationName"/>WorkItem.cs" /&gt;
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
</xsl:if>	
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\StatisticsBarView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\StatisticsBarView.Designer.cs"&gt;
      &lt;DependentUpon&gt;StatisticsBarView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;Compile Include="WorkItems\Customer\CustomerDetailController.cs" /&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerCommentsView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerCommentsView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerCommentsView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerQueueController.cs" /&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerDetailView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerDetailView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerDetailView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerSummaryController.cs" /&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerWorkItem.cs" /&gt;
</xsl:if>	
    &lt;Compile Include="Reports\IReport.cs"/&gt;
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
    &lt;Compile Include="Reports\<xsl:value-of select="$FormularName"/>ReportService.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="Reports\<xsl:value-of select="$FormularName"/>Report.cs"&gt;
      &lt;SubType&gt;Component&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="Reports\<xsl:value-of select="$FormularName"/>Report.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>Report.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>sView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>sView.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>sView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>PerFormGridView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>PerFormGridView.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>PerFormGridView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\<xsl:value-of select="$FormularName"/>CRUDController.cs" /&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>CRUDWorkItem.cs" /&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Designer.cs"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
</xsl:for-each>
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;Compile Include="WorkItems\Customer\CustomerHeaderView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerHeaderView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerHeaderView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerSummaryView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\Customer\CustomerSummaryView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerSummaryView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerQueueView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerQueueView.Designer.cs"&gt;
      &lt;DependentUpon&gt;CustomerQueueView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
</xsl:if>	
    &lt;Compile Include="Properties\AssemblyInfo.cs" /&gt;
    &lt;Compile Include="<xsl:value-of select="$ApplicationName"/>ModuleInit.cs" /&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\UserInfoView.cs"&gt;
      &lt;SubType&gt;UserControl&lt;/SubType&gt;
    &lt;/Compile&gt;
    &lt;Compile Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\UserInfoView.Designer.cs"&gt;
      &lt;DependentUpon&gt;UserInfoView.cs&lt;/DependentUpon&gt;
    &lt;/Compile&gt;
    &lt;Service Include="{94E38DFF-614B-4cbd-B67C-F211BB35CE8B}" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Reference Include="CABDevExpress.ExtensionKit, Version=0.5.0.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Blocks\bin\CABDevExpress.ExtensionKit.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="<xsl:value-of select="$ApplicationName"/>Common, Version=0.0.0.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\bin\<xsl:value-of select="$ApplicationName"/>Common.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="<xsl:value-of select="$ApplicationName"/>Security, Version=0.0.0.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\bin\<xsl:value-of select="$ApplicationName"/>Security.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="Microsoft.Practices.CompositeUI, Version=1.0.51205.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Blocks\bin\Microsoft.Practices.CompositeUI.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
    &lt;Reference Include="Microsoft.Practices.CompositeUI.WinForms, Version=1.0.51205.0, Culture=neutral, processorArchitecture=MSIL"&gt;
      &lt;SpecificVersion&gt;False&lt;/SpecificVersion&gt;
      &lt;HintPath&gt;..\..\..\Blocks\bin\Microsoft.Practices.CompositeUI.WinForms.dll&lt;/HintPath&gt;
    &lt;/Reference&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;EmbeddedResource Include="GenericDataLayoutCRUDFormView.resx"&gt;
      &lt;DependentUpon&gt;GenericDataLayoutCRUDFormView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="Properties\Resources.resx"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
      &lt;Generator&gt;ResXFileCodeGenerator&lt;/Generator&gt;
      &lt;LastGenOutput&gt;Resources.Designer.cs&lt;/LastGenOutput&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\About<xsl:value-of select="$ApplicationName"/>View.resx"&gt;
      &lt;DependentUpon&gt;About<xsl:value-of select="$ApplicationName"/>View.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerView.resx"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
      &lt;DependentUpon&gt;CustomerView.cs&lt;/DependentUpon&gt;
    &lt;/EmbeddedResource&gt;
</xsl:if>	
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\StatisticsBarView.resx"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
      &lt;DependentUpon&gt;StatisticsBarView.cs&lt;/DependentUpon&gt;
    &lt;/EmbeddedResource&gt;
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;EmbeddedResource Include="WorkItems\Customer\CustomerCommentsView.resx"&gt;
      &lt;DependentUpon&gt;CustomerCommentsView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
</xsl:if>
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
    &lt;EmbeddedResource Include="Reports\<xsl:value-of select="$FormularName"/>Report.resx"&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>Report.cs&lt;/DependentUpon&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>sView.resx"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>sView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>PerFormGridView.resx"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>PerFormGridView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.resx"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$FormularName"/>\<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.resx"&gt;
      &lt;DependentUpon&gt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
</xsl:for-each>	
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;EmbeddedResource Include="WorkItems\Customer\CustomerHeaderView.resx"&gt;
      &lt;DependentUpon&gt;CustomerHeaderView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\Customer\CustomerDetailView.resx"&gt;
      &lt;DependentUpon&gt;CustomerDetailView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\Customer\CustomerSummaryView.resx"&gt;
      &lt;DependentUpon&gt;CustomerSummaryView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\CustomerQueueView.resx"&gt;
      &lt;DependentUpon&gt;CustomerQueueView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
</xsl:if>
    &lt;EmbeddedResource Include="WorkItems\<xsl:value-of select="$ApplicationName"/>\UserInfoView.resx"&gt;
      &lt;DependentUpon&gt;UserInfoView.cs&lt;/DependentUpon&gt;
      &lt;SubType&gt;Designer&lt;/SubType&gt;
    &lt;/EmbeddedResource&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\statsSmall.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\statsLarge.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\customersLarge.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
<xsl:if test="$ApplicationName='BankTeller'">
    &lt;None Include="Properties\DataSources\<xsl:value-of select="$ApplicationName"/>Common.Customer.datasource" /&gt;
    &lt;None Include="Properties\DataSources\<xsl:value-of select="$ApplicationName"/>Common.CustomerAccount.datasource" /&gt;
</xsl:if>
    &lt;None Include="..\..\..\Images\customersSmall.png" /&gt;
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
      &lt;Install&gt;true&lt;/Install&gt;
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
      &lt;Install&gt;false&lt;/Install&gt;
    &lt;/BootstrapperPackage&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\AcceptCustomer.ico" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\Edit.ico" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\AcceptCustomer16.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\AcceptCustomer32.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\Edit16.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;None Include="..\..\..\Images\Edit32.png" /&gt;
  &lt;/ItemGroup&gt;
  &lt;Import Project="$(MSBuildBinPath)\Microsoft.CSharp.targets" /&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>