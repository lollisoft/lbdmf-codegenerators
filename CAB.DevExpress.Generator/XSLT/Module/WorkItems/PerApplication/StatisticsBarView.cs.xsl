<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="StatisticsBarView.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI.SmartParts;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	[SmartPart]
    public partial class StatisticsBarView : XtraUserControl, ISmartPartInfoProvider
    {
        /// &lt;summary&gt; 
        /// Required designer variable.
        /// &lt;/summary&gt;
        public StatisticsBarView()
        {
            // This call is required by the Windows.Forms Form Designer.
            InitializeComponent();
        }

        public ISmartPartInfo GetSmartPartInfo(Type smartPartInfoType)
        {
            return infoProvider.GetSmartPartInfo(smartPartInfoType);
        }
    }
}
</xsl:template>
</xsl:stylesheet>