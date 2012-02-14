<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="ExtensionSiteNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.Constants
{
	public class ExtensionSiteNames
	{
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID]">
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
</xsl:for-each>
		public const string File = "File";
		public const string MainMenu = "MainMenu";
		public const string FileDropDown = "FileDropDown";
		public const string MainStatus = "MainStatus";
		public const string NavBar = "NavBar";
		public const string Queue = "Queue";
		public const string Customer = "Customer";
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
}
</xsl:template>
</xsl:stylesheet>