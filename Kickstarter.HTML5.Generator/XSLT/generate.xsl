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
<xsl:import href="exsl.xsl"/>

<xsl:import href="AzureAuthenticationDemo.sln.xsl"/>
<xsl:import href="Utils/DBCreator/generate.xsl"/>
<xsl:import href="Services/CustomAuthenticationService/generate.xsl"/>
<xsl:import href="Services/ClientServer_Wcf_CustomAuth.Service/generate.xsl"/>
<xsl:import href="Clients/DXTremeClient/generate.xsl"/>
<xsl:import href="Clients/XafWinClient/generate.xsl"/>

<xsl:template match="lbDMF">

<xsl:variable name="DevExpressVersion" select="'15.2.3.0'"/>
<xsl:variable name="DevExpressFileVersion" select="'v15.2'"/>
<xsl:variable name="ToolsVersion" select="'4.0'"/>
<xsl:variable name="VSVersion" select="'12.00'"/>
<xsl:variable name="VSVersionYear" select="'2012'"/>
<xsl:variable name="OldToolsVersion" select="'3.5'"/>

<exsl:document href="Kickstarter.HTML5.Application/AzureAuthenticationDemo.sln" method="text">
<xsl:call-template name="AzureAuthenticationDemo.sln">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</exsl:document>

<xsl:call-template name="DBCreator">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
<xsl:call-template name="CustomAuthenticationService">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
<xsl:call-template name="ClientServer_Wcf_CustomAuth.Service">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
<xsl:call-template name="DXTremeClient">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
<xsl:call-template name="XafWinClient">
		<xsl:with-param name="OldToolsVersion" select="$OldToolsVersion"/>
		<xsl:with-param name="ToolsVersion" select="$ToolsVersion"/>
		<xsl:with-param name="DevExpressVersion" select="$DevExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DevExpressFileVersion"/>
		<xsl:with-param name="VSVersionYear" select="$VSVersionYear"/>
		<xsl:with-param name="VSVersion" select="$VSVersion"/>
</xsl:call-template>
</xsl:template>

</xsl:stylesheet>