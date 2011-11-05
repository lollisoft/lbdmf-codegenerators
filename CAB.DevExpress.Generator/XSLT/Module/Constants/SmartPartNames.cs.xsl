<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="SmartPartNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.Constants
{
	public class SmartPartNames
	{
		public const string HelpAbout = "HelpAboutView";
		public const string Statistics = "StatisticsView";
	}
}
</xsl:template>
</xsl:stylesheet>