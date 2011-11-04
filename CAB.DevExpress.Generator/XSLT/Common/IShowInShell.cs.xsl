<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../exsl.xsl"/>

<xsl:template name="IShowInShell.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using Microsoft.Practices.CompositeUI.SmartParts;

namespace <xsl:value-of select="$ApplicationName"/>Common
{
	public interface IShowInShell
	{
		void Show(IWorkspace navbarWorkspace, IWorkspace content);
	}
}
</xsl:template>
</xsl:stylesheet>