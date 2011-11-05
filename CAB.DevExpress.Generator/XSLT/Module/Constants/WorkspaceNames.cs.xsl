<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="WorkspaceNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.Constants
{
	public class WorkspaceNames
	{
		public const string ShellNavBarWorkspace = "ShellNavBarWorkspace";
		public const string ShellContentWorkspace = "ShellContentWorkspace";
		public const string DockManagerWorkspace = "DockManagerWorkspace";
	}
}
</xsl:template>
</xsl:stylesheet>