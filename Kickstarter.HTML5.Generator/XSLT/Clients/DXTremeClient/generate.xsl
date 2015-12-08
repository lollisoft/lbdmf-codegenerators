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

<xsl:import href="DXTremeClient.Mobile/app.html.xsl"/>
<xsl:import href="DXTremeClient.Mobile/app.js.xsl"/>
<xsl:import href="DXTremeClient.Mobile/app.css.xsl"/>
<xsl:import href="DXTremeClient.Mobile/dxtremeclient.config.js.xsl"/>
<xsl:import href="DXTremeClient.Mobile/DXTremeClient.Mobile.dxjsproj.xsl"/>

<xsl:import href="DXTremeClient.Mobile/views/LogOn.css.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/LogOn.dxview.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/LogOn.js.xsl"/>

<xsl:import href="DXTremeClient.Mobile/views/ListView.js.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/ListView.dxview.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/ListView.css.xsl"/>

<xsl:import href="DXTremeClient.Mobile/views/EditView.js.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/EditView.dxview.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/EditView.css.xsl"/>

<xsl:import href="DXTremeClient.Mobile/views/DetailView.js.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/DetailView.dxview.xsl"/>
<xsl:import href="DXTremeClient.Mobile/views/DetailView.css.xsl"/>

<xsl:import href="DXTremeClient.Mobile/data/DataManipulationRight.js.xsl"/>

<xsl:import href="DXTremeClient.Shared/data/contact-view-model.js.xsl"/>
<xsl:import href="DXTremeClient.Shared/dxtremeclient.shared.config.js.xsl"/>
<xsl:import href="DXTremeClient.Shared/DXTremeClient.Shared.dxjsproj.xsl"/>

<xsl:import href="dxtreme.mobile.app.sln.xsl"/>

<xsl:output method="text" indent="no"/>

<xsl:variable name="USE_AUTH" select="'yes'"/>

<xsl:variable name="SUPPORT_BROKERED_AUTH" select="'no'"/>

<xsl:template name="DXTremeClient">
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>


<xsl:variable name="ApplicationID" select="//lbDMF/@applicationid"/>
<xsl:variable name="DBName" select="//lbDMF/applicationparameter/parameter[@name='DBName'][@applicationid=$ApplicationID]/@value"/>
<xsl:variable name="DBUser" select="//lbDMF/applicationparameter/parameter[@name='DBUser'][@applicationid=$ApplicationID]/@value"/>

<xsl:variable name="InternalDBName" select="//lbDMF/applicationparameter/parameter[@name='InternalDBName'][@applicationid=$ApplicationID]/@value"/>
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

Have application ID = <xsl:value-of select="$ApplicationID"/>
Create <xsl:value-of select="$OrginalApplicationName"/>
DBName <xsl:value-of select="$DBName"/>
InternalDBName <xsl:value-of select="$InternalDBName"/>



<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/dxtreme.mobile.app.sln" method="text">
<xsl:call-template name="dxtreme.mobile.app.sln">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>

		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/app.js" method="text">
<xsl:call-template name="dxtreme.mobile.app.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/app.css" method="text">
<xsl:call-template name="dxtreme.mobile.app.css">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/app.html" method="text">
<xsl:call-template name="dxtreme.mobile.app.html">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/dxtremeclient.config.js" method="text">
<xsl:call-template name="dxtremeclient.config.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/DXTremeClient.Mobile.dxjsproj" method="text">
<xsl:call-template name="DXTremeClient.Mobile.dxjsproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>

		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/LogOn.css" method="text">
<xsl:call-template name="dxtreme.mobile.LogOn.css">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/LogOn.dxview" method="text">
<xsl:call-template name="dxtreme.mobile.LogOn.dxview">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/LogOn.js" method="text">
<xsl:call-template name="dxtreme.mobile.LogOn.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/data/DataManipulationRight.js" method="text">
<xsl:call-template name="DataManipulationRight.js">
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

<xsl:variable name="Stereotype">
<xsl:value-of select="//formularparameter/parameter[@formularid=$FormularID][@name='stereotype']/@value"/>
</xsl:variable>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-ListView.js" method="text">
<xsl:call-template name="dxtreme.mobile.ListView.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-ListView.dxview" method="text">
<xsl:call-template name="dxtreme.mobile.ListView.dxview">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-ListView.css" method="text">
<xsl:call-template name="dxtreme.mobile.ListView.css">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-EditView.js" method="text">
<xsl:call-template name="dxtreme.mobile.EditView.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-EditView.dxview" method="text">
<xsl:call-template name="dxtreme.mobile.EditView.dxview">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-EditView.css" method="text">
<xsl:call-template name="dxtreme.mobile.EditView.css">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-DetailView.js" method="text">
<xsl:call-template name="dxtreme.mobile.DetailView.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="Stereotype" select="$Stereotype"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-DetailView.dxview" method="text">
<xsl:call-template name="dxtreme.mobile.DetailView.dxview">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="Stereotype" select="$Stereotype"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Mobile/views/{$FormularName}/{$FormularName}-DetailView.css" method="text">
<xsl:call-template name="dxtreme.mobile.DetailView.css">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Shared/data/{$FormularName}-view-model.js" method="text">
<xsl:call-template name="contact-view-model.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
</xsl:call-template>
</exsl:document>

</xsl:for-each>

<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Shared/dxtremeclient.shared.config.js" method="text">
<xsl:call-template name="dxtremeclient.shared.config.js">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="Kickstarter.HTML5.Application/Clients/DXTremeClient/DXTremeClient.Shared/DXTremeClient.Shared.dxjsproj" method="text">
<xsl:call-template name="DXTremeClient.Shared.dxjsproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>

		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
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