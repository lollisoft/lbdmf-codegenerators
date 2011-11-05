<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="SummaryController.cs">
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

using System;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.WinForms;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	public class <xsl:value-of select="$FormularName"/>SummaryController : Controller
	{
		// The <xsl:value-of select="$FormularName"/>SummaryController is the controller used by the <xsl:value-of select="$FormularName"/>SummaryView.
		// The summary view contains the pieces of the other views to display a <xsl:value-of select="$FormularName"/>,
		// and includes the Save button for the user to save their changes. The save
		// request is forwarded up to the work item.

		public new <xsl:value-of select="$FormularName"/>WorkItem WorkItem
		{
			get { return base.WorkItem as <xsl:value-of select="$FormularName"/>WorkItem; }
		}

		public void Save()
		{
			WorkItem.Save();
		}

		[CommandHandler(CommandNames.Edit<xsl:value-of select="$FormularName"/>)]
		public void On<xsl:value-of select="$FormularName"/>Edit(object sender, EventArgs args)
		{
			if (WorkItem.Status != WorkItemStatus.Active) return;

			var tabWorkspace = WorkItem.Workspaces[<xsl:value-of select="$FormularName"/>WorkItem.<xsl:value-of select="$FormularName"/>DETAIL_TABWORKSPACE] as TabWorkspace;
			if (tabWorkspace != null)
				tabWorkspace.SelectedIndex = 0;
		}
		
	}
}
</xsl:template>
</xsl:stylesheet>