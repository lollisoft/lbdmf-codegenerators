<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="PerFormMasterDetailView.cs">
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
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.Services;
using DevExpress.Utils;
using DevExpress.Utils.Menu;
using DevExpress.XtraEditors;
using DevExpress.XtraGrid.Menu;
using DevExpress.XtraGrid.Views.Grid;
using DevExpress.XtraGrid.Views.Grid.ViewInfo;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
                                                                    <!-- Master Sonderfall -->
namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	[SmartPart]
	public partial class <xsl:value-of select="$FormularName"/>sView : XtraUserControl
	{
		<!-- Master Sonderfall -->
<xsl:if test="$FormularName='CustomerAccount'">
		private <xsl:value-of select="$ApplicationName"/>Common.Customer<xsl:value-of select="' '"/>_Customer;
</xsl:if>
		private <xsl:value-of select="$FormularName"/>Service _<xsl:value-of select="$FormularName"/>Service;

		private readonly DXMenuItem popupMenuItem = new DXMenuItem("Say Hello...");


<xsl:if test="$FormularName='CustomerAccount'">
		// The <xsl:value-of select="$FormularName"/> state is stored in our parent work item
		[State]		<!-- Master Sonderfall -->
		public <xsl:value-of select="$ApplicationName"/>Common.Customer<xsl:value-of select="' '"/>Customer
		{
			set { _Customer = value; }
		}
</xsl:if>

<xsl:if test="$FormularName='Customer'">
		private <xsl:value-of select="$FormularName"/>AccountService accountService;
		// Make sure our required <xsl:value-of select="$FormularName"/>AccountService is available
		[ServiceDependency]
		public <xsl:value-of select="$FormularName"/>AccountService AccountService
		{
			set { accountService = value; }
		}
</xsl:if>

		// Make sure our required <xsl:value-of select="$FormularName"/>Service is available
		[ServiceDependency]
		public <xsl:value-of select="$FormularName"/>Service <xsl:value-of select="$FormularName"/>Service
		{
			set { _<xsl:value-of select="$FormularName"/>Service = value; }
		}

		[ServiceDependency]
		public WorkItem ParentWorkItem { protected get; set; }

		public <xsl:value-of select="$FormularName"/>sView()
		{
			InitializeComponent();
			
			// If the grid must be readonly, apply this
			//this.gridAccountsView.OptionsBehavior.Editable = false;

			gridAccountsView.MouseDown += grid_MouseDown;
		}

		void grid_MouseDown(object sender, MouseEventArgs e)
		{
			bool RightMouseClicked = (e.Button &amp; MouseButtons.Right) != 0;
			if (RightMouseClicked)
			{
				var view = sender as GridView;
				var mouseEventArgs = e as DXMouseEventArgs;
				if (view == null || mouseEventArgs == null)
					return;

				GridHitInfo hitInfo = view.CalcHitInfo(mouseEventArgs.Location);
				view.FocusedRowHandle = hitInfo.RowHandle;

				CreateAndShowPopupMenu(hitInfo, view);
			}
		}

		protected void CreateAndShowPopupMenu(GridHitInfo hitInfo, GridView view)
		{
			var menu = new ViewMenu(view);
			menu.Items.Add(popupMenuItem);
			menu.Show(hitInfo.HitPoint);
		}

		private void <xsl:value-of select="$FormularName"/>sView_Load(object sender, EventArgs e)
		{
			HookupCabEvents();
<xsl:if test="$FormularName='Customer'">
			if (_Customer != null)
				gridAccounts.DataSource = accountService.GetByCustomerID(_Customer.ID);
</xsl:if>
		}

		private void HookupCabEvents()
		{
			ParentWorkItem.Commands[CommandNames.DxMenuSamplePopup].AddInvoker(popupMenuItem, "Click");
		}
	}
}
</xsl:template>
</xsl:stylesheet>