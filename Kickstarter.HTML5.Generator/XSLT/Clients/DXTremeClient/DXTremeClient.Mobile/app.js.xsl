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

<xsl:template name="dxtreme.mobile.app.js">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
$(function() {
    
    DXTremeClient.app = new DevExpress.framework.html.HtmlApplication({
        // Prior to version 15.1.3: https://www.devexpress.com/Support/WhatsNew/DevExtreme/files/15.1.3.bc.xml
		// ns: DXTremeClient,
		namespace: DXTremeClient,
        viewPortNode: document.getElementById("viewPort"),
        defaultLayout: DXTremeClient.config.defaultLayout,
        navigation: DXTremeClient.config.navigation
    });


    DXTremeClient.getImageUrl = function (base64Data) {
        if (!base64Data) {
            return "images/NoImage.jpg";
        }
        return "data:image/jpg;base64," + base64Data;
    };

    //try {
        //DXTremeClient.DataManipulationRight = DataManipulationRight("http://localhost:54002/CustomAuthenticationDataService.svc");//DXTremeClient.db._url);
        DXTremeClient.DataManipulationRight = DataManipulationRight(DXTremeClient.db._url);
    //} catch (e) {
        // Another dialog is shown
    //}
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
    DXTremeClient.app.router.register(":view/:id", { view: "<xsl:value-of select="$FormularName"/>", id: undefined });
</xsl:for-each>
    DXTremeClient.app.router.register(":view/:id", { view: "About", id: undefined });
    DXTremeClient.app.router.register("LogOn/:id", { view: "LogOn", oid: undefined });
});
</xsl:template>
</xsl:stylesheet>
