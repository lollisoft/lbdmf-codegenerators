<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="DetailController.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/>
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

using Microsoft.Practices.CompositeUI;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	public class <xsl:value-of select="$FormularName"/>DetailController : Controller
	{
		public new <xsl:value-of select="$FormularName"/>WorkItem WorkItem
		{
			get { return base.WorkItem as <xsl:value-of select="$FormularName"/>WorkItem; }
		}

		public void Show<xsl:value-of select="$FormularName"/>Comments()
		{
			WorkItem.Show<xsl:value-of select="$FormularName"/>Comments();
		}
	}
}
</xsl:template>
</xsl:stylesheet>