<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="AboutView.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI.SmartParts;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	[SmartPart]
	public partial class About<xsl:value-of select="$ApplicationName"/>View : XtraUserControl
	{
		public About<xsl:value-of select="$ApplicationName"/>View()
		{
			InitializeComponent();
		}
	}
}
</xsl:template>
</xsl:stylesheet>