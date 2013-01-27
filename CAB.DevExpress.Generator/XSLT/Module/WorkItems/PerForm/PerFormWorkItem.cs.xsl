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

<xsl:template name="PerFormWorkItem.cs">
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
using System.Drawing;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.Properties;
using CABDevExpress.SmartPartInfos;
using DevExpress.XtraBars;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.EventBroker;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.WinForms;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	public class <xsl:value-of select="$FormularName"/>WorkItem : WorkItem
	{
		public static readonly string <xsl:value-of select="$FormularName"/>DETAIL_TABWORKSPACE = "tabbedWorkspace1";

		private BarItem edit<xsl:value-of select="$FormularName"/>MenuItem1;
		private <xsl:value-of select="$FormularName"/>SummaryView<xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>SummaryView;
		private <xsl:value-of select="$FormularName"/>CommentsView commentsView;
		private BarStaticItem addressLabel;

		// This event is published to indicate that the module would like to
		// "update status". The only subscriber to this event today is the shell
		// which updates the status bar. These two components don't know anything
		// about one another, because they communicate indirectly via the
		// EventBroker. In reality, you can have any number of publishers and
		// any number of subscribers; in fact, other modules will undoubtedly
		// also publish status update events.
		[EventPublication(EventNames.StatusUpdate, PublicationScope.Global)]
		public event EventHandler&lt;DataEventArgs&lt;string&gt;&gt; UpdateStatusTextEvent;

		public void Show(IWorkspace parentWorkspace)
		{
			<xsl:value-of select="$FormularName"/>SummaryView = <xsl:value-of select="$FormularName"/>SummaryView ?? Items.AddNew&lt;<xsl:value-of select="$FormularName"/>SummaryView&gt;();

			AddMenuItems();

			var <xsl:value-of select="$FormularName"/> = (<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>)State[WorkItemStates.<xsl:value-of select="$FormularName"/>];

			OnStatusTextUpdate(string.Format("Editing {0}", <xsl:value-of select="$FormularName"/>.ToString()));
			var smartPartInfo = new XtraWindowSmartPartInfo
			                    	{
			                    		Title = <xsl:value-of select="$FormularName"/>.ToString()
			                    	};
			//<xsl:value-of select="$FormularName"/>SummaryView.Dock = DockStyle.Fill;
			parentWorkspace.Show(<xsl:value-of select="$FormularName"/>SummaryView, smartPartInfo);

			UpdateUserAddressLabel(<xsl:value-of select="$FormularName"/>);

			Activate();
            parentWorkspace.SmartPartActivated += new EventHandler&lt;WorkspaceEventArgs&gt;(parentWorkspace_SmartPartActivated);

			// When activating, force focus on the first tab in the view.
			// Extensions may have added stuff at the end of the tab.
			<xsl:value-of select="$FormularName"/>SummaryView.FocusFirstTab();
		}

        void parentWorkspace_SmartPartActivated(object sender, WorkspaceEventArgs e)
        {
        if ((e.SmartPart==<xsl:value-of select="$FormularName"/>SummaryView)&amp;&amp; (this.Status==WorkItemStatus.Inactive))
            this.Activate();
        }

        

		private void UpdateUserAddressLabel(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>)
		{
			if (addressLabel != null) return;

			addressLabel = new BarStaticItem();
			UIExtensionSites[ExtensionSiteNames.MainStatus].Add(addressLabel);
			addressLabel.Caption = <xsl:value-of select="$FormularName"/>.ToString(); //<xsl:value-of select="$FormularName"/>.Address1;
		}

		private void AddMenuItems()
		{
			if (edit<xsl:value-of select="$FormularName"/>MenuItem1 != null) return;

            const string editCaption = "Edit";
            edit<xsl:value-of select="$FormularName"/>MenuItem1 = new BarButtonItem 
                                        {
                                            Caption = editCaption,
                                            Hint = editCaption,
                                            Glyph = Resources.Edit16,
                                            LargeGlyph = Resources.Edit32
                                        };
#if UseRibbonForm
            UIExtensionSites[ExtensionSiteNames.File].Add(edit<xsl:value-of select="$FormularName"/>MenuItem1);
#else
			UIExtensionSites[Resources.<xsl:value-of select="$FormularName"/>MenuExtensionSite].Add(edit<xsl:value-of select="$FormularName"/>MenuItem1);
            UIExtensionSites[ExtensionSiteNames.ToolBar].Add(edit<xsl:value-of select="$FormularName"/>MenuItem1);
#endif
		}

		private void SetUIElementVisibility(bool visible)
		{
			if (edit<xsl:value-of select="$FormularName"/>MenuItem1 != null)
				edit<xsl:value-of select="$FormularName"/>MenuItem1.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;

			if (addressLabel != null)
				addressLabel.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;
		}

		// We watch for when we are activated (i.e., shown to
		// be worked on), we want to fire a status update event and show ourselves
		// in the provided workspace.
		protected override void OnActivated()
		{
			base.OnActivated();

			SetUIElementVisibility(true);
		}

		protected override void OnDeactivated()
		{
			base.OnDeactivated();

			SetUIElementVisibility(false);
		}

		protected virtual void OnStatusTextUpdate(string newText)
		{
			if (UpdateStatusTextEvent != null)
			{
				UpdateStatusTextEvent(this, new DataEventArgs&lt;string&gt;(newText));
			}
		}

		// This is called by <xsl:value-of select="$FormularName"/>DetailController when the user has indicated
		// that they want to show the comments. We dynamically create the comments
		// view and add it to our tab workspace.
		public void Show<xsl:value-of select="$FormularName"/>Comments()
		{
			CreateCommentsView();

			IWorkspace ws = Workspaces[<xsl:value-of select="$FormularName"/>DETAIL_TABWORKSPACE];
			if (ws != null)
			{
				ws.Show(commentsView);
			}
		}

		private void CreateCommentsView()
		{
			commentsView = commentsView ?? Items.AddNew&lt;<xsl:value-of select="$FormularName"/>CommentsView&gt;();
			var info = new XtraTabSmartPartInfo
			           	{
			           		Title = "Title",
			           		Text = "Comments",
			           		PageHeaderFont = new Font("Comic Sans MS", 11.25F, FontStyle.Regular)
			           	};
			RegisterSmartPartInfo(commentsView, info);
		}

		//note let this string constant server to inform that it's not defined anywhere else in code
		[CommandHandler("<xsl:value-of select="$FormularName"/>MouseOver")]
		public void On<xsl:value-of select="$FormularName"/>Edit(object sender, EventArgs args)
		{
			if (Status != WorkItemStatus.Active) return;

			Form form = <xsl:value-of select="$FormularName"/>SummaryView.ParentForm;
			string tooltipText = "This is <xsl:value-of select="$FormularName"/> work item " + ID;
			var toolTip = new ToolTip {IsBalloon = true};
			if (form != null) 
				toolTip.Show(tooltipText, form, form.Size.Width - 30, 30, 3000);
		}
	}
}
</xsl:template>
</xsl:stylesheet>