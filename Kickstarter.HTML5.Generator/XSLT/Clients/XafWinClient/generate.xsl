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


<xsl:import href="BusinessObjectsLibrary/Entity.cs.xsl"/>
<xsl:import href="BusinessObjectsLibrary/BusinessObjectsLibrary.csproj.xsl"/>

<xsl:import href="XafWinClient.Module/Module.cs.xsl"/>
<xsl:import href="XafWinClient.Module/XafWinClient.Module.csproj.xsl"/>

<xsl:import href="XafWinClient.Module.Win/generate.xsl"/>
<xsl:import href="XafWinClient.Win/generate.xsl"/>

<xsl:output method="text" indent="no"/>

<xsl:variable name="USE_AUTH" select="'yes'"/>

<xsl:variable name="SUPPORT_BROKERED_AUTH" select="'no'"/>

<xsl:template name="XafWinClient">
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>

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

<exsl:document href="Kickstarter.HTML5.Application/Clients/XafWinClient/BusinessObjectsLibrary/BusinessObjectsLibrary.csproj" method="text">
<xsl:call-template name="BusinessObjectsLibrary.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/XafWinClient/XafWinClient.Module/Module.cs" method="text">
<xsl:call-template name="Module.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="Kickstarter.HTML5.Application/Clients/XafWinClient/XafWinClient.Module/XafWinClient.Module.csproj" method="text">
<xsl:call-template name="XafWinClient.Module.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
</xsl:call-template>
</exsl:document>

<xsl:call-template name="XafWinClient.Module.Win">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
</xsl:call-template>

<xsl:call-template name="XafWinClient.Win">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
</xsl:call-template>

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

<exsl:document href="Kickstarter.HTML5.Application/Clients/XafWinClient/BusinessObjectsLibrary/{$FormularName}.cs" method="text">
<xsl:call-template name="Entity.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="Stereotype" select="$Stereotype"/>
</xsl:call-template>
</exsl:document>


</xsl:for-each>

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