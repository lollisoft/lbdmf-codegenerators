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

<xsl:template name="readme.txt">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
------------------------------------------------------------------------------
CABDevExpress.ExtensionKit 4th Drop 
http://www.codeplex.com/CABDevExpress
------------------------------------------------------------------------------

*** Release Notes ***

Things changed
--------------
* I've gone back to calling release 'drops' because they are not as official as a 'version' as it's a 
source code framework and somtimes we're literally just dropping stuff in - and never delivering binaries.

* Removed IUIBarItemLinksAdapter (and implemented BarLinksOwnerCollectionUIAdapter : BarLinksCollectionUIAdapter 
removed IRibbonGroupUI (wasn't used)

* Lots of small code clean-up in the Adapters (using Guard.ArgumentNotNull consistently; not checking for null if 
it's unnecessary, or doing if it is; wrong class name used in XML comments etc)

* Removed the InternalCollection property for most UIElementAdapters (most of them weren't used, nor should be)

* Fixed XtraNavBarWorkspace.Close() bug where NavBarGroups were not removed

Things Added
------------
* Ribbon support Added 
1) RibbonApplicationMenuUIAdapter
2) RibbonPageHeaderUIAdapter
3) RibbonQuickAccessToolbarUIAdapter
4) RibbonGalleryUIAdapter and RibbonGalleryGroupUIAdapter (thanks to DevLynx)

* Tests have been written and included using XUnit (not very comprehensive as yet, but it's a start)
see the XUnit CodePlex site at http://www.codeplex.com/xunit 
Note: there is a "ReSharper" plugin for XUnit at http://www.codeplex.com/xunitext/Release/ProjectReleases.aspx


We appreciate any comments or contributions.

------------------------------------------------------------------------------
Contributors:

Espen Schaathun (espen_schaathun@hotmail.com)
Vincent Guerci (puy0@hotmail.com)
Peter van der Woude (PandaWood) (spurrymoses@gmail.com)
DevLynx (http://DevLynx.LiveJournal.com)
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