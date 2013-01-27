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

<xsl:template name="SummaryView.Designer.cs">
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
	partial class <xsl:value-of select="$FormularName"/>SummaryView
	{
		/// &lt;summary&gt; 
		/// Required designer variable.
		/// &lt;/summary&gt;
		private System.ComponentModel.IContainer components = null;

		/// &lt;summary&gt; 
		/// Clean up any resources being used.
		/// &lt;/summary&gt;
		/// &lt;param name="disposing"&gt;true if managed resources should be disposed; otherwise, false.&lt;/param&gt;
		protected override void Dispose(bool disposing)
		{
            if (controller.WorkItem.Status != WorkItemStatus.Terminated)
                controller.WorkItem.Terminate();
			if (disposing &amp;&amp; (components != null))
			{
                components.Dispose();               
			}
			base.Dispose(disposing);        
		}

		#region Component Designer generated code

		/// &lt;summary&gt; 
		/// Required method for Designer support - do not modify 
		/// the contents of this method with the code editor.
		/// &lt;/summary&gt;
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			this.tabbedWorkspace1 = new CABDevExpress.Workspaces.XtraTabWorkspace();
			this.tabSummary = new DevExpress.XtraTab.XtraTabPage();
			this.<xsl:value-of select="$FormularName"/>DetailView1 = new <xsl:value-of select="$FormularName"/>DetailView();
			this.tabAccounts = new DevExpress.XtraTab.XtraTabPage();
			this.<xsl:value-of select="$FormularName"/>AccountsView1 = new <xsl:value-of select="$FormularName"/>Account.<xsl:value-of select="$FormularName"/>AccountsView();
			this.SaveButton = new DevExpress.XtraEditors.SimpleButton();
			this.<xsl:value-of select="$FormularName"/>ContextMenu = new System.Windows.Forms.ContextMenuStrip(this.components);
			this.<xsl:value-of select="$FormularName"/>HeaderView1 = new <xsl:value-of select="$FormularName"/>HeaderView();
			this.infoProvider = new Microsoft.Practices.CompositeUI.SmartParts.SmartPartInfoProvider();
			((System.ComponentModel.ISupportInitialize)(this.tabbedWorkspace1)).BeginInit();
			this.tabbedWorkspace1.SuspendLayout();
			this.tabSummary.SuspendLayout();
			this.tabAccounts.SuspendLayout();
			this.SuspendLayout();
			// 
			// tabbedWorkspace1
			// 
			this.tabbedWorkspace1.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom)
			                                                                      | System.Windows.Forms.AnchorStyles.Left)
			                                                                     | System.Windows.Forms.AnchorStyles.Right)));
			this.tabbedWorkspace1.Location = new System.Drawing.Point(4, 122);
			this.tabbedWorkspace1.Name = "tabbedWorkspace1";
			this.tabbedWorkspace1.SelectedTabPage = this.tabSummary;
			this.tabbedWorkspace1.Size = new System.Drawing.Size(539, 294);
			this.tabbedWorkspace1.TabIndex = 1;
			this.tabbedWorkspace1.TabPages.AddRange(new DevExpress.XtraTab.XtraTabPage[] {
			                                                                             	this.tabSummary,
			                                                                             	this.tabAccounts});
			// 
			// tabSummary
			// 
			this.tabSummary.AutoScroll = true;
			this.tabSummary.Controls.Add(this.<xsl:value-of select="$FormularName"/>DetailView1);
			this.tabSummary.Name = "tabSummary";
			this.tabSummary.Padding = new System.Windows.Forms.Padding(5);
			this.tabSummary.Size = new System.Drawing.Size(530, 289);
			this.tabSummary.Text = "Summary";
			// 
			// <xsl:value-of select="$FormularName"/>DetailView1
			// 
			this.<xsl:value-of select="$FormularName"/>DetailView1.AutoScroll = true;
			this.<xsl:value-of select="$FormularName"/>DetailView1.Dock = System.Windows.Forms.DockStyle.Fill;
			this.<xsl:value-of select="$FormularName"/>DetailView1.Location = new System.Drawing.Point(5, 5);
			this.<xsl:value-of select="$FormularName"/>DetailView1.MinimumSize = new System.Drawing.Size(445, 271);
			this.<xsl:value-of select="$FormularName"/>DetailView1.Name = "<xsl:value-of select="$FormularName"/>DetailView1";
			this.<xsl:value-of select="$FormularName"/>DetailView1.Size = new System.Drawing.Size(520, 279);
			this.<xsl:value-of select="$FormularName"/>DetailView1.TabIndex = 0;
			// 
			// tabAccounts
			// 
			this.tabAccounts.Controls.Add(this.<xsl:value-of select="$FormularName"/>AccountsView1);
			this.tabAccounts.Name = "tabAccounts";
			this.tabAccounts.Padding = new System.Windows.Forms.Padding(5);
			this.tabAccounts.Size = new System.Drawing.Size(530, 289);
			this.tabAccounts.Text = "Accounts";
			// 
			// <xsl:value-of select="$FormularName"/>AccountsView1
			// 
			this.<xsl:value-of select="$FormularName"/>AccountsView1.Dock = System.Windows.Forms.DockStyle.Fill;
			this.<xsl:value-of select="$FormularName"/>AccountsView1.Location = new System.Drawing.Point(5, 5);
			this.<xsl:value-of select="$FormularName"/>AccountsView1.Name = "<xsl:value-of select="$FormularName"/>AccountsView1";
			this.<xsl:value-of select="$FormularName"/>AccountsView1.Size = new System.Drawing.Size(520, 279);
			this.<xsl:value-of select="$FormularName"/>AccountsView1.TabIndex = 0;
			// 
			// SaveButton
			// 
			this.SaveButton.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Right)));
			this.SaveButton.Location = new System.Drawing.Point(468, 422);
			this.SaveButton.Name = "SaveButton";
			this.SaveButton.Size = new System.Drawing.Size(75, 23);
			this.SaveButton.TabIndex = 2;
			this.SaveButton.Text = "Save";
			this.SaveButton.Click += new System.EventHandler(this.OnSave);
			// 
			// <xsl:value-of select="$FormularName"/>ContextMenu
			// 
			this.<xsl:value-of select="$FormularName"/>ContextMenu.Name = "<xsl:value-of select="$FormularName"/>ContextMenu";
			this.<xsl:value-of select="$FormularName"/>ContextMenu.Size = new System.Drawing.Size(61, 4);
			// 
			// <xsl:value-of select="$FormularName"/>HeaderView1
			// 
			this.<xsl:value-of select="$FormularName"/>HeaderView1.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                        | System.Windows.Forms.AnchorStyles.Right)));
			this.<xsl:value-of select="$FormularName"/>HeaderView1.Location = new System.Drawing.Point(4, 4);
			this.<xsl:value-of select="$FormularName"/>HeaderView1.Name = "<xsl:value-of select="$FormularName"/>HeaderView1";
			this.<xsl:value-of select="$FormularName"/>HeaderView1.Size = new System.Drawing.Size(535, 111);
			this.<xsl:value-of select="$FormularName"/>HeaderView1.TabIndex = 0;
			// 
			// <xsl:value-of select="$FormularName"/>SummaryView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.ContextMenuStrip = this.<xsl:value-of select="$FormularName"/>ContextMenu;
			this.Controls.Add(this.tabbedWorkspace1);
			this.Controls.Add(this.SaveButton);
			this.Controls.Add(this.<xsl:value-of select="$FormularName"/>HeaderView1);
			this.Name = "<xsl:value-of select="$FormularName"/>SummaryView";
			this.Size = new System.Drawing.Size(546, 450);
			((System.ComponentModel.ISupportInitialize)(this.tabbedWorkspace1)).EndInit();
			this.tabbedWorkspace1.ResumeLayout(false);
			this.tabSummary.ResumeLayout(false);
			this.tabAccounts.ResumeLayout(false);
			this.ResumeLayout(false);

		}

		#endregion

		private CABDevExpress.Workspaces.XtraTabWorkspace tabbedWorkspace1;
		private DevExpress.XtraTab.XtraTabPage tabSummary;
		private <xsl:value-of select="$FormularName"/>DetailView <xsl:value-of select="$FormularName"/>DetailView1;
		private DevExpress.XtraTab.XtraTabPage tabAccounts;
		private <xsl:value-of select="$FormularName"/>Account.<xsl:value-of select="$FormularName"/>AccountsView <xsl:value-of select="$FormularName"/>AccountsView1;
		private <xsl:value-of select="$FormularName"/>HeaderView <xsl:value-of select="$FormularName"/>HeaderView1;
		private DevExpress.XtraEditors.SimpleButton SaveButton;
		private System.Windows.Forms.ContextMenuStrip <xsl:value-of select="$FormularName"/>ContextMenu;
		private Microsoft.Practices.CompositeUI.SmartParts.SmartPartInfoProvider infoProvider;
	}
}
</xsl:template>
</xsl:stylesheet>