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

<xsl:template name="dxtreme.mobile.app.html">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>&lt;!DOCTYPE html&gt;
&lt;html&gt;
&lt;head&gt;
    &lt;title&gt;<xsl:value-of select="$ApplicationName"/>&lt;/title&gt;

    &lt;meta name="apple-mobile-web-app-capable" content="yes" /&gt;
    &lt;meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" /&gt;


    &lt;!-- Framework --&gt;
    &lt;script type="text/javascript" src="js/jquery-1.10.2.min.js"&gt;&lt;/script&gt;
    &lt;script type="text/javascript" src="js/knockout-3.0.0.js"&gt;&lt;/script&gt;
    &lt;script type="text/javascript" src="js/globalize.js"&gt;&lt;/script&gt;

    &lt;script type="text/javascript" src="js/dx.all.js"&gt;&lt;/script&gt;
    
    
    

    &lt;!--
    &lt;script type="text/javascript" src="js/dx.all.debug.js"&gt;&lt;/script&gt;
    
    
    
--&gt;

    &lt;link rel="stylesheet" type="text/css" href="css/dx.common.css" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="css/dx.ios.default.css" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="css/dx.android.holo-dark.css" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="css/dx.desktop.default.css" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="css/dx.win8.black.css" /&gt;
    &lt;!-- link rel="stylesheet" type="text/css" href="css/dx.win8.white.css" / --&gt;
    &lt;!-- link rel="stylesheet" type="text/css" href="css/dxtreme.win8.black.small-12.2.css" / --&gt;

    &lt;link rel="stylesheet" type="text/css" href="app.css" /&gt;
    &lt;script type="text/javascript" src="dxtremeclient.shared.config.js"&gt;&lt;/script&gt;
    &lt;script type="text/javascript" src="dxtremeclient.config.js"&gt;&lt;/script&gt;
    &lt;script type="text/javascript" src="app.js"&gt;&lt;/script&gt;
    &lt;script type="text/javascript" src="data/db.js"&gt;&lt;/script&gt;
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
    &lt;script type="text/javascript" src="data/<xsl:value-of select="$FormularName"/>-view-model.js"&gt;&lt;/script&gt;
</xsl:for-each>
    &lt;script type="text/javascript" src="data\DataManipulationRight.js"&gt;&lt;/script&gt;
    &lt;!-- Layouts --&gt;
    &lt;script type="text/javascript" src="layouts/Navbar/NavbarLayout.js"&gt;&lt;/script&gt;
    &lt;link rel="stylesheet" type="text/css" href="layouts/Navbar/NavbarLayout.css" /&gt;
    &lt;link rel="dx-template" type="text/html" href="layouts/Navbar/NavbarLayout.html" /&gt;

    &lt;!-- Views --&gt;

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

<!-- Todo: Implement variants for different kints of navigational behaviour. -->

    &lt;script type="text/javascript" src="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-ListView.js"&gt;&lt;/script&gt;
    &lt;link rel="dx-template" type="text/html" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-ListView.dxview" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-ListView.css" /&gt;

	&lt;script type="text/javascript" src="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-DetailView.js"&gt;&lt;/script&gt;
    &lt;link rel="dx-template" type="text/html" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-DetailView.dxview" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-DetailView.css" /&gt;

    &lt;script type="text/javascript" src="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-EditView.js"&gt;&lt;/script&gt;
    &lt;link rel="dx-template" type="text/html" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-EditView.dxview" /&gt;
    &lt;link rel="stylesheet" type="text/css" href="views/<xsl:value-of select="$FormularName"/>/<xsl:value-of select="$FormularName"/>-EditView.css" /&gt;

</xsl:for-each>


    &lt;link rel="dx-template" type="text/html" href="views/about.html" /&gt;

    &lt;script&gt;
        $(function () {
            DXTremeClient.app.navigate("LogOn/null");
        });
    &lt;/script&gt;
	
<!-- Action to be defined in the contact class -->
		&lt;script type="text/javascript" src="views/LogOn.js"&gt;&lt;/script&gt;
		&lt;link rel="dx-template" type="text/html" href="views/LogOn.dxview"/&gt;
		&lt;link rel="stylesheet" type="text/css" href="views/LogOn.css"/&gt;

&lt;/head&gt;
&lt;body&gt;
    &lt;div class="dx-viewport" id="viewPort"&gt;&lt;/div&gt;
&lt;/body&gt;
&lt;/html&gt;
</xsl:template>
</xsl:stylesheet>
