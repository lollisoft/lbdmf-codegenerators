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

<xsl:template name="PerFormMasterDetailView.Designer.cs">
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

//using <xsl:value-of select="$FormularName"/>=<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>;

                                                                    <!-- Master Sonderfall -->
namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>sView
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
			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			this.gridAccounts = new DevExpress.XtraGrid.GridControl();
			this.gridAccountsView = new DevExpress.XtraGrid.Views.Grid.GridView();
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.gridAccounts)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.gridAccountsView)).BeginInit();
			this.SuspendLayout();
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
			this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$TableName"/>);
			// 
			// gridAccounts
			// 
			this.gridAccounts.Dock = System.Windows.Forms.DockStyle.Fill;
			this.gridAccounts.EmbeddedNavigator.Name = "";
			this.gridAccounts.Location = new System.Drawing.Point(0, 0);
			this.gridAccounts.MainView = this.gridAccountsView;
			this.gridAccounts.Name = "gridAccounts";
			this.gridAccounts.Size = new System.Drawing.Size(445, 271);
			this.gridAccounts.TabIndex = 2;
			this.gridAccounts.ViewCollection.AddRange(new DevExpress.XtraGrid.Views.Base.BaseView[] {
			                                                                                        	this.gridAccountsView});
			// 
			// gridView1
			// 
			this.gridAccountsView.GridControl = this.gridAccounts;
			this.gridAccountsView.Name = "gridView1";
			this.gridAccountsView.OptionsSelection.EnableAppearanceFocusedCell = false;
			// 
			// <xsl:value-of select="$FormularName"/>sView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.gridAccounts);
			this.Name = "<xsl:value-of select="$FormularName"/>sView";
			this.Size = new System.Drawing.Size(445, 271);
			this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>sView_Load);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.gridAccounts)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.gridAccountsView)).EndInit();
			this.ResumeLayout(false);

		}

		#endregion

		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
		private DevExpress.XtraGrid.GridControl gridAccounts;
		private DevExpress.XtraGrid.Views.Grid.GridView gridAccountsView;



	}
}
</xsl:template>
</xsl:stylesheet>