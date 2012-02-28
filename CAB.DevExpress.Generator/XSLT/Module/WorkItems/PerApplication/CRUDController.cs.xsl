<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="CRUDController.cs">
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

using <xsl:value-of select="$ApplicationName"/>Module.Services;
using Microsoft.Practices.CompositeUI;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	public class <xsl:value-of select="$FormularName"/>CRUDController : Controller
	{
		// We depend on the customer queue service to tell us which customer is next
		private <xsl:value-of select="$FormularName"/>Service _<xsl:value-of select="$FormularName"/>Service;
		private int index;

		public <xsl:value-of select="$FormularName"/>CRUDController()
		{
			index = 0;
		}
		
		[ServiceDependency]
		public <xsl:value-of select="$FormularName"/>Service <xsl:value-of select="$FormularName"/>CRUDService
		{
			set { _<xsl:value-of select="$FormularName"/>Service = value; }
		}

		public new <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FormularName"/>CRUDWorkItem WorkItem
		{
			get { return base.WorkItem as <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FormularName"/>CRUDWorkItem; }
		}

		public <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$FormularName"/> GetNext<xsl:value-of select="$FormularName"/>()
		{
			if (index &lt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1) 
				index++;
			return _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
		}

		// A grid directly operates on a list of <xsl:value-of select="$FormularName"/>, thus it does not need to operate with
		// The navigation buttons. But when a navigarion button is pressed the grid may be notified about the navigation event.
		public void WorkWith<xsl:value-of select="$FormularName"/>(<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$FormularName"/> _<xsl:value-of select="$FormularName"/>)
		{
			WorkItem.WorkWith<xsl:value-of select="$FormularName"/>(_<xsl:value-of select="$FormularName"/>);
		}
	}
}
</xsl:template>
</xsl:stylesheet>