<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="View.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/>
using System;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Commands;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	[SmartPart]
	public partial class <xsl:value-of select="$FormularName"/>View : XtraUserControl, ISmartPartInfoProvider
	{
		public <xsl:value-of select="$FormularName"/>View()
		{
			InitializeComponent();
		}

        [CommandHandler("Command 1")]
        public void OnAcceptCustomer(object sender, EventArgs e)
        {
            XtraMessageBox.Show("Command 1 issued");
        }

        [CommandHandler("Command 2")]
        public void OnAcceptCustomer1(object sender, EventArgs e)
        {
            XtraMessageBox.Show("Command 2 issued");
        }

		public ISmartPartInfo GetSmartPartInfo(Type smartPartInfoType)
		{
			return infoProvider.GetSmartPartInfo(smartPartInfoType);
		}
	}
}
</xsl:template>
</xsl:stylesheet>