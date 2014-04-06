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

<xsl:template name="CommonDefinitions.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    public class WorkspaceNames
    {
        public const string ShellNavBarWorkspace = "ShellNavBarWorkspace";
        public const string ShellContentWorkspace = "ShellContentWorkspace";
        public const string DockManagerWorkspace = "DockManagerWorkspace";
    }
    public class ExtensionSiteNames
    {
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
        public const string <xsl:value-of select="$FormularName"/>Context = "<xsl:value-of select="$FormularName"/>Context";
        public const string <xsl:value-of select="$FormularName"/> = "<xsl:value-of select="$FormularName"/>";
</xsl:for-each>
        public const string Queue = "Queue";
        public const string File = "Page_Home_Group_File";
        public const string MainMenu = "Page_Home";
        public const string FileDropDown = "FileDropDown";
        public const string MainStatus = "MainStatus";
        public const string NavBar = "NavBar";
        public const string SkinsDropDown = "SkinsDropDown";
        public const string SkinsToolBar = "SkinsToolBar";
        public const string ToolBar = "ToolBar";
        public const string WindowToolBar = "WindowToolBar";

        // UseRibbonForm
        public const string Ribbon = "Ribbon";
        public const string RibbonLookAndFeel = "Look &amp; Feel";
        public const string RibbonSkins = "Skins";
        public const string RibbonSkinGallery = "Skin Gallery";
        public const string RibbonSkinGalleryGroup = "Skin Gallery Group";
        public const string RibbonWindows = "Windows";
        public const string RibbonPageHeader = "RibbonPageHeader";
        public const string RibbonQuickAccessToolbar = "RibbonQuickAccessToolbar";
        public const string RibbonApplicationMenu = "RibbonApplicationMenu";
        public const string RibbonAppMenuBottomPane = "RibbonAppMenuBottomPane";
    }
    public class EventNames
    {
        public const string StatusUpdate = "topic://BankShell/StatusUpdate";
        public const string SkinPopup = "topic://BankShell/SkinPopup";
        public const string SwitchSkin = "topic://BankShell/SwitchSkin";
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
        public const string <xsl:value-of select="$FormularName"/>Closed = "topic://BankShell/<xsl:value-of select="$FormularName"/>Closed";
</xsl:for-each>

        // UseRibbonForm
        public const string RibbonSkinChange = "topic://BankShell/RibbonSkinChange";

        public const string Exit = "ExitCommandEvent";				// string is repeated in config
        public const string HelpAbout = "HelpAboutCommandEvent";		// string is repeated in config
    }
    public class CommandNames
    {
        public const string Exit = "ExitCommand";				// string is repeated in config
        public const string HelpAbout = "HelpAboutCommand";		// string is repeated in config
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
        public const string Accept<xsl:value-of select="$FormularName"/> = "QueueAccept<xsl:value-of select="$FormularName"/>";
        public const string Edit<xsl:value-of select="$FormularName"/> = "Edit<xsl:value-of select="$FormularName"/>";
</xsl:for-each>
        public const string DxMenuSamplePopup = "DxMenuSamplePopup";

        // UseRibbonForm
        public const string RibbonCascadeWindows = "RibbonCascadeWindows";
        public const string RibbonTileWindowsHoriz = "RibbonTileWindowsHoriz";
        public const string RibbontileWindowsVert = "RibbontileWindowsVert";
    }
}
</xsl:template>
</xsl:stylesheet>