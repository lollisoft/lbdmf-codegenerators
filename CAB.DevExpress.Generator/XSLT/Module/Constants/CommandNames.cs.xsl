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