<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2015  Lothar Behrens (lothar.behrens@lollisoft.de)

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
<xsl:import href="exsl.xsl"/>

<!-- Main solution -->
<xsl:import href="SyncFusionSmartClient.sln.xsl"/>

<xsl:import href="ShellCommon/ShellCommon.csproj.xsl"/>
<xsl:import href="ShellCommon/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="ShellCommon/Helper/ToolStripBuilder.cs.xsl"/>
<xsl:import href="ShellCommon/Constants/EventNames.cs.xsl"/>
<xsl:import href="ShellCommon/Constants/ExtensionSiteNames.cs.xsl"/>
<xsl:import href="ShellCommon/Constants/WorkItemStates.cs.xsl"/>
<xsl:import href="ShellCommon/Constants/WorkspaceNames.cs.xsl"/>

<xsl:import href="Common/Common.csproj.xsl"/>
<xsl:import href="Common/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Common/NotifyPropertyChangedBase.cs.xsl"/>
<xsl:import href="Common/NHibernateWrapper.cs.xsl"/>
<xsl:import href="Common/IShowInShell.cs.xsl"/>
<xsl:import href="Common/Entity.cs.xsl"/>
<xsl:import href="Common/mapping/NHibernate.hbm.xml.xsl"/>

<xsl:import href="Module/Module.csproj.xsl"/>
<xsl:import href="Module/ModuleInit.cs.xsl"/>
<xsl:import href="Module/WorkItems/WorkItem.cs.xsl"/>
<xsl:import href="Module/WorkItems/EntityCRUDWorkItem.cs.xsl"/>
<xsl:import href="Module/Views/EntityPerFormGridView.cs.xsl"/>
<xsl:import href="Module/Views/EntityPerFormGridView.Designer.cs.xsl"/>
<xsl:import href="Module/Views/EntityPerFormGridView.resx.xsl"/>
<xsl:import href="Module/Views/ViewMode.cs.xsl"/>
<xsl:import href="Module/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Module/Properties/Resources.Designer.cs.xsl"/>
<xsl:import href="Module/Properties/Resources.resx.xsl"/>

<xsl:import href="Service/Service.csproj.xsl"/>
<xsl:import href="Service/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Service/Services/EntityService.cs.xsl"/>
<xsl:import href="Service/Services/ServiceBase.cs.xsl"/>

<xsl:import href="Shell/Shell.csproj.xsl"/>
<xsl:import href="Shell/Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Shell/Properties/Resources.Designer.cs.xsl"/>
<xsl:import href="Shell/Properties/Resources.resx.xsl"/>
<xsl:import href="Shell/Properties/Settings.Designer.cs.xsl"/>
<xsl:import href="Shell/Properties/Settings.settings.xsl"/>
<xsl:import href="Shell/App.config.xsl"/>
<xsl:import href="Shell/ProfileCatalog.xml.xsl"/>
<xsl:import href="Shell/ShellApplication.cs.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.cs.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.Designer.cs.xsl"/>
<xsl:import href="Shell/ShellRibbonForm.resx.xsl"/>

<xsl:output method="text" indent="no"/>

<!-- OldToolsVersion for .Net framework selection (probably) -->
<xsl:variable name="OldToolsVersion" select="'3.5'"/>
<!-- TargetFrameworkVersion for .Net framework selection -->
<xsl:variable name="TargetFrameworkVersion" select="'v4.0'"/>

<xsl:template match="lbDMF">
<xsl:variable name="ApplicationID" select="//lbDMF/@applicationid"/>
<xsl:variable name="DBName" select="//lbDMF/applicationparameter/parameter[@name='DBName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="DBUser" select="//lbDMF/applicationparameter/parameter[@name='DBUser'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="OrginalApplicationName" select="//lbDMF/applications/application[@ID=$ApplicationID]/@name"/>
<xsl:variable name="ApplicationName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$OrginalApplicationName"/>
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

<!-- Optionally overridable location of database files -->
<xsl:variable name="CustomDataStorePath" select="//lbDMF/applicationparameter/parameter[@name='CustomDataStorePath'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="CustomDataStoreFile" select="//lbDMF/applicationparameter/parameter[@name='CustomDataStoreFile'][@applicationid=$ApplicationID]/@value"/>

Have application ID = <xsl:value-of select="$ApplicationID"/>
Create <xsl:value-of select="$OrginalApplicationName"/>
DBName <xsl:value-of select="$DBName"/>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.sln" method="text">
<xsl:call-template name="SyncFusionSmartClient.sln">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/ShellCommon.csproj" method="text">
<xsl:call-template name="ShellCommon.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="TargetFrameworkVersion" select="$TargetFrameworkVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ShellCommonAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Helper/ToolStripBuilder.cs" method="text">
<xsl:call-template name="ToolStripBuilder.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Constants/EventNames.cs" method="text">
<xsl:call-template name="EventNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Constants/ExtensionSiteNames.cs" method="text">
<xsl:call-template name="ExtensionSiteNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Constants/WorkItemStates.cs" method="text">
<xsl:call-template name="WorkItemStates.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/ShellCommon/Constants/WorkspaceNames.cs" method="text">
<xsl:call-template name="WorkspaceNames.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/{$ApplicationName}.Common.csproj" method="text">
<xsl:call-template name="Common.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/NotifyPropertyChangedBase.cs" method="text">
<xsl:call-template name="NotifyPropertyChangedBase.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/NHibernateWrapper.cs" method="text">
<xsl:call-template name="NHibernateWrapper.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/IShowInShell.cs" method="text">
<xsl:call-template name="IShowInShell.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>
<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/{$TableName}.cs" method="text">
<xsl:call-template name="Entity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
</xsl:call-template>
</exsl:document>
</xsl:for-each>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/mapping/{$ApplicationName}.hbm.xml" method="text">
<xsl:call-template name="NHibernate.hbm.xml">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Common/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="Common.AssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/{$ApplicationName}.Module.csproj" method="text">
<xsl:call-template name="Module.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/{$ApplicationName}ModuleInit.cs" method="text">
<xsl:call-template name="ModuleInit.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/WorkItems/{$ApplicationName}WorkItem.cs" method="text">
<xsl:call-template name="WorkItem.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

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

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/WorkItems/{$FormularName}CRUDWorkItem.cs" method="text">
<xsl:call-template name="EntityCRUDWorkItem.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Views/{$FormularName}PerFormGridView.cs" method="text">
<xsl:call-template name="EntityPerFormGridView.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Views/{$FormularName}PerFormGridView.Designer.cs" method="text">
<xsl:call-template name="EntityPerFormGridView.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Views/{$FormularName}PerFormGridView.resx" method="text">
<xsl:call-template name="EntityPerFormGridView.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

</xsl:for-each>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Views/ViewMode.cs" method="text">
<xsl:call-template name="ViewMode.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ModuleAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="ModuleResources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Module/Properties/Resources.resx" method="text">
<xsl:call-template name="ModuleResources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Service/{$ApplicationName}.Service.csproj" method="text">
<xsl:call-template name="Service.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Service/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ServiceAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>
<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Service/Services/{$TableName}Service.cs" method="text">
<xsl:call-template name="EntityService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="TableID" select="$TableID"/>
		<xsl:with-param name="TableName" select="$TableName"/>
</xsl:call-template>
</exsl:document>
</xsl:for-each>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/{$ApplicationName}.Service/Services/ServiceBase.cs" method="text">
<xsl:call-template name="ServiceBase.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Shell.csproj" method="text">
<xsl:call-template name="Shell.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="ShellAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="ShellResources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Properties/Resources.resx" method="text">
<xsl:call-template name="ShellResources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Properties/Settings.Designer.cs" method="text">
<xsl:call-template name="ShellSettings.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/Properties/Settings.settings" method="text">
<xsl:call-template name="ShellSettings.settings">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<!-- Only support local files yet. Ignore the CustomDataStorePath and CustomDataStoreFile from the model. -->
<xsl:if test="$ApplicationName='lbDMFManager'">
<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/App.config" method="text">
<xsl:call-template name="App.config">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="CustomDataStorePath" select="'lbDMF'"/>
		<xsl:with-param name="CustomDataStoreFile" select="'lbDMF'"/>
</xsl:call-template>
</exsl:document>
</xsl:if>

<!-- Only support local files yet. Ignore the CustomDataStorePath and CustomDataStoreFile from the model. -->
<xsl:if test="$ApplicationName!='lbDMFManager'">
<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/App.config" method="text">
<xsl:call-template name="App.config">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="CustomDataStorePath" select="'lbDMF'"/>
		<xsl:with-param name="CustomDataStoreFile" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>
</xsl:if>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/ProfileCatalog.xml" method="text">
<xsl:call-template name="ProfileCatalog.xml">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/ShellApplication.cs" method="text">
<xsl:call-template name="ShellApplication.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.cs" method="text">
<xsl:call-template name="ShellRibbonForm.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.Designer.cs" method="text">
<xsl:call-template name="ShellRibbonForm.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="SyncFusionSmartClient/{$ApplicationName}/Shell/ShellRibbonForm.resx" method="text">
<xsl:call-template name="ShellRibbonForm.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

</xsl:template>

<!-- here is the template that does the replacement -->
<xsl:template name="SubstringReplace">
	<xsl:param name="stringIn"/>
	<xsl:param name="substringIn"/>
	<xsl:param name="substringOut"/>
	<xsl:choose>
		<xsl:when test="contains($stringIn,$substringIn)">
			<xsl:value-of select="concat(substring-before($stringIn,$substringIn),$substringOut)"/>
			<xsl:call-template name="SubstringReplace">
				<xsl:with-param name="stringIn" select="substring-after($stringIn,$substringIn)"/>
				<xsl:with-param name="substringIn" select="$substringIn"/>
				<xsl:with-param name="substringOut" select="$substringOut"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="$stringIn"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


</xsl:stylesheet>