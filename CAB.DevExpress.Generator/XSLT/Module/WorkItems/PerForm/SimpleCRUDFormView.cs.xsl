<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="SimpleCRUDFormView.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="USE_XPO"/>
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
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	[SmartPart]
	public partial class <xsl:value-of select="$FormularName"/>SimpleCRUDFormView : XtraUserControl
	{
		// The <xsl:value-of select="$FormularName"/> state is stored in our parent work item

		[State]
		public <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$FormularName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>
		{
			set { _<xsl:value-of select="$FormularName"/> = value; }
			get { return _<xsl:value-of select="$FormularName"/>; }
		}

		private <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$FormularName"/><xsl:value-of select="' '"/>_<xsl:value-of select="$FormularName"/>;

		public <xsl:value-of select="$FormularName"/>SimpleCRUDFormView()
		{
			InitializeComponent();
		}

		private void <xsl:value-of select="$FormularName"/>SimpleCRUDFormView_Load(object sender, EventArgs e)
		{
			if (!DesignMode)
			{
				<xsl:value-of select="$FormularName"/>BindingSource.Add(_<xsl:value-of select="$FormularName"/>);
			}
		}
	}
}
</xsl:template>
</xsl:stylesheet>