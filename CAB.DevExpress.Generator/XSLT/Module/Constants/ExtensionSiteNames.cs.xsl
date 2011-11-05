<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="ExtensionSiteNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.Constants
{
	public class ExtensionSiteNames
	{
		public const string CustomerContext = "CustomerContext";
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