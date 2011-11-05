<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="CommandNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.Constants
{
	public class CommandNames
	{
		public const string Exit = "ExitCommand";				// string is repeated in config
		public const string HelpAbout = "HelpAboutCommand";		// string is repeated in config
		public const string AcceptCustomer = "QueueAcceptCustomer";
		public const string EditCustomer = "EditCustomer";
		public const string DxMenuSamplePopup = "DxMenuSamplePopup";

        // UseRibbonForm
        public const string RibbonCascadeWindows = "RibbonCascadeWindows";
        public const string RibbonTileWindowsHoriz = "RibbonTileWindowsHoriz";
        public const string RibbontileWindowsVert = "RibbontileWindowsVert";
    }
}
</xsl:template>
</xsl:stylesheet>