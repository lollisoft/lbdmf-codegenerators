<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="Report.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/><xsl:param name="USE_XPO"/>
//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using <xsl:value-of select="$ApplicationName"/>Common.XPO;
using DevExpress.Xpo;


namespace <xsl:value-of select="$ApplicationName"/>Module.Reports
{
	public partial class <xsl:value-of select="$FormularName"/>Report : XtraReport, IReport
	{
        public <xsl:value-of select="$FormularName"/>Report()
        {
            InitializeComponent();
        }
		
		public void LoadDataSource()
		{
            DataSource = new XPCollection&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO.</xsl:if><xsl:value-of select="$FormularName"/>&gt;();
		}
	}
}
</xsl:template>
</xsl:stylesheet>
