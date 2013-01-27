<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2013  Lothar Behrens (lothar.behrens@lollisoft.de)

    This library is free software; you can redistribute it and/or
    modify it under the terms of the GNU Lesser General Public
    License as published by the Free Software Foundation; either
    version 2.1 of the License, or (at your option) any later version.

    This library is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
    Lesser General Public License for more details.

    You should have received a copy of the GNU Lesser General Public
    License along with this library; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA


    The author of this work will be reached by e-Mail or paper mail.
    e-Mail: lothar.behrens@lollisoft.de
    p-Mail: Lothar Behrens
            Ginsterweg 4
            
            65760 Eschborn (germany)
-->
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