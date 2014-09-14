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

<xsl:template name="WorkItem.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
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
using <xsl:value-of select="$ApplicationName"/>Common;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.Properties;
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
using <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>;
</xsl:for-each>
using CABDevExpress.SmartPartInfos;
using CABDevExpress.Workspaces;
using DevExpress.XtraBars;
using DevExpress.XtraBars.Docking;
using DevExpress.XtraReports.UserDesigner;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.EventBroker;
using Microsoft.Practices.CompositeUI.Services;
using Microsoft.Practices.CompositeUI.SmartParts;
using DevExpress.XtraEditors;
using <xsl:value-of select="$ApplicationName"/>Module.Reports;
using DevExpress.XtraReports.UI;
using System.IO;
using ShellCommon;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
    public enum ReportType
    {
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
        <xsl:value-of select="$FormularName"/>,
</xsl:for-each>
		UnknownType
    }

	public class <xsl:value-of select="$ApplicationName"/>WorkItem : WorkItem, IShowInShell
	{
        private ViewMode viewMode = ViewMode.ViewGrid;
		private BarItem queueItem;
		private IWorkspace contentWorkspace;

		// The work item uses the state persistence service that's been registered
		// in the shell initialization
		public IStatePersistenceService PersistenceService
		{
			get { return Services.Get&lt;IStatePersistenceService&gt;(); }
		}

		// Here we populate the work item with some of our views and start showing
		// ourselves. The <xsl:value-of select="$ApplicationName"/>MainView has smart part placeholders named
		// UserInfo and CustomerList; these are filled in at runtime with the
		// smart parts that are registered with those names. We chose to put a
		// UserInfoView in the "UserInfo" placeholder, and a CustomerQueueView
		// in the "CustomerList" placeholder.
		//
		// Note that order is important here. When we create the <xsl:value-of select="$ApplicationName"/>MainView,
		// it is going to assume that the smart parts that it needs already exist
		// in the work item. Therefore, we create the smart parts first, and then
		// create the main view that contains them.
		public void Show(IWorkspace navbarWorkspace, IWorkspace content)
		{
			contentWorkspace = content;

			AddMenuItems();
			AddShowNavBarGroups(navbarWorkspace);
			Activate();
		}

		private void AddShowNavBarGroups(IWorkspace navbarWorkspace)
		{
			SmartParts.AddNew&lt;UserInfoView&gt;("UserInfo");	//named because it will be used in a placeholder
<xsl:if test="$ApplicationName='BankTeller'">
			var customerView = SmartParts.AddNew&lt;CustomerView&gt;();
</xsl:if>	
			var statisticsBarView = SmartParts.AddNew&lt;StatisticsBarView&gt;(SmartPartNames.Statistics);

<xsl:if test="$ApplicationName='BankTeller'">
			var customerInfo = new XtraNavBarGroupSmartPartInfo
			                   	{
			                   		Title = "Customers",
			                   		LargeImage = Resources.customersLarge,
			                   		SmallImage = Resources.customersSmall
			                   	};
</xsl:if>	

			var statsInfo = new XtraNavBarGroupSmartPartInfo
			                	{
			                		Title = "Statistics",
			                		LargeImage = Resources.statsLarge,
			                		SmallImage = Resources.statsSmall
			                	};

<xsl:if test="$ApplicationName='BankTeller'">
			navbarWorkspace.Show(customerView, customerInfo);
</xsl:if>	
			navbarWorkspace.Show(statisticsBarView, statsInfo);
		}

		private void AddMenuItems()
		{
			if (queueItem != null) return;

<xsl:if test="$ApplicationName='BankTeller'">
            const string acceptCustomerCaption = "Accept Customer";
            var acceptCustomer = new BarButtonItem
            {
                Caption = acceptCustomerCaption,
                Hint = acceptCustomerCaption,
                Glyph = Resources.AcceptCustomer16,
                LargeGlyph = Resources.AcceptCustomer32,
                ItemShortcut = new BarShortcut(Keys.Control | Keys.A)
            };

            string extensionSite;
#if UseRibbonForm
            extensionSite = ExtensionSiteNames.File;
            // add also the the Quick Access Toolbar and to the ApplicationMenu
            UIExtensionSites[ExtensionSiteNames.RibbonQuickAccessToolbar].Add(acceptCustomer);
            UIExtensionSites[ExtensionSiteNames.RibbonApplicationMenu].Add(acceptCustomer);
#else
            queueItem = new BarSubItem { Caption = "Queue" };

            UIExtensionSites[ExtensionSiteNames.File].Add(queueItem);
            UIExtensionSites.RegisterSite(ExtensionSiteNames.Queue, queueItem);
            extensionSite = ExtensionSiteNames.Queue;
            UIExtensionSites[ExtensionSiteNames.ToolBar].Add(acceptCustomer);
#endif
            UIExtensionSites[extensionSite].Add(acceptCustomer);
			Commands[CommandNames.AcceptCustomer].AddInvoker(acceptCustomer, "ItemClick");
</xsl:if>	
		}

		private bool ShowQueueMenu
		{
			set
			{
				//if (queueItem != null &amp;&amp; queueItem.Visibility != value)
				if (queueItem != null &amp;&amp; ((queueItem.Visibility == BarItemVisibility.Always ? true : false) != value))
				{
					queueItem.Visibility = value ? BarItemVisibility.Always : BarItemVisibility.Never;
				}
			}
		}

		protected override void OnActivated()
		{
			base.OnActivated();

			ShowQueueMenu = true;
		}

<xsl:if test="$ApplicationName='BankTeller'">
		// When the user clicks on a customer in their customer queue, the
		// CustomerQueueController calls us to tell us to start working with
		// the customer.
		//
		// Editing a customer is self-contained in a work item (the CustomerWorkItem)
		// so we end up with one CustomerWorkItem contained in ourselves for
		// each customer that is being edited.
		public void WorkWithCustomer(<xsl:value-of select="$ApplicationName"/>Common.Customer customer)
		{
			// Construct a key to register the work item in ourselves
			string key = string.Format("Customer#{0}", customer.ID);

			// Have we already made the work item for this customer?
			// If so, return the existing one.
			var workItem = WorkItems.Get&lt;CustomerWorkItem&gt;(key);

			if (workItem == null)
			{
				workItem = WorkItems.AddNew&lt;CustomerWorkItem&gt;(key);
				//Set ID before setting state.  State will be cleared if a new id is set.
				workItem.ID = key;
				workItem.State[WorkItemStates.Customer] = customer;
				
				// Ask the persistence service if we have a saved version of
				// this work item. If so, load it from persistence.
				if (PersistenceService != null &amp;&amp; PersistenceService.Contains(workItem.ID))
					workItem.Load();
			}

			workItem.Show(contentWorkspace);
		}
</xsl:if>

        /// &lt;summary&gt;
        /// Usage sample for the CABDevExpress.Extension Kit XtraWindowWorkspace and XtraWindowSmartPartInfo
        /// the example shows an 'About Dialog'
        /// &lt;/summary&gt;
        private void ShowHelpAbout()
        {
            if (!SmartParts.Contains(SmartPartNames.HelpAbout))
                SmartParts.AddNew&lt;About<xsl:value-of select="$ApplicationName"/>View&gt;(SmartPartNames.HelpAbout);

            var smartPartInfo = new XtraWindowSmartPartInfo
                                    {
                                        Modal = true,
                                        StartPosition = FormStartPosition.CenterParent,
                                        FormBorderStyle = FormBorderStyle.FixedDialog,
                                        MinimizeBox = false,
                                        MaximizeBox = false,
                                        Height = 150,
                                        Width = 350,
                                        Title = "About"
                                    };

            // the two properties added by CABDevExpress.ExtensionKit's XtraWindowSmartPartInfo
            var xtraWindow = new XtraWindowWorkspace();
            xtraWindow.Show(SmartParts[SmartPartNames.HelpAbout], smartPartInfo);
        }

        [CommandHandler("ViewGrid")]
        public void OnViewGrid(object sender, EventArgs e)
        {
			viewMode = ViewMode.ViewGrid;
        }

        [CommandHandler("ViewFixedForm")]
        public void OnViewFixedForm(object sender, EventArgs e)
        {
			viewMode = ViewMode.ViewFixedForm;
        }

        [CommandHandler("ViewDesignableForm")]
        public void OnViewDesignableForm(object sender, EventArgs e)
        {
			viewMode = ViewMode.ViewDesignableForm;
        }

        [CommandHandler("ViewGenericDataLayoutForm")]
        public void OnViewGenericDataLayoutForm(object sender, EventArgs e)
        {
			viewMode = ViewMode.ViewGenericDataLayoutForm;
        }

		private void LoadPreview(string url)
		{
			XtraReport r = XtraReport.FromFile(url, true);
			
			if (r is IReport)
				(r as IReport).LoadDataSource();
			r.ShowPreview();
		}
		
        [CommandHandler("Preview Report")]
        public void OnPreviewReport(object sender, EventArgs e)
        {
            string tag = RootWorkItem.State["Preview Report Tag"] as string;

            if (tag != null)
            {
                RootWorkItem.State["Preview Report Tag"] = null;
                LoadPreview(tag);
            }
		}

		private void LoadDesigner(ReportType type)
		{
			LoadDesigner(type, null);
		}

		private void LoadDesigner(ReportType type, string tag)
		{
            XRDesignRibbonForm form = new XRDesignRibbonForm();
			var controller = form.DesignMdiController;
			
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
			if (type == ReportType.<xsl:value-of select="$FormularName"/>)
			{
				controller.AddService(typeof(ReportTypeService), new <xsl:value-of select="$FormularName"/>ReportService());
			}
</xsl:for-each>
			
			if (tag == null || tag == "")
            {
                OpenFileDialog openFileDialog1 = new OpenFileDialog();
                openFileDialog1.InitialDirectory = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), "<xsl:value-of select="$ApplicationName"/>");
                openFileDialog1.Filter = "Report files (*.repx)|*.repx|All files (*.*)|*.*";
                openFileDialog1.FilterIndex = 2;
                openFileDialog1.RestoreDirectory = true;

                if (openFileDialog1.ShowDialog() == DialogResult.OK)
                {
                    tag = openFileDialog1.FileName;
                }
            }

            if (tag != null &amp;&amp; tag != "")
            {
                controller.OpenReport(XtraReport.FromFile(tag, true));
            }
            else 
            {
                controller.CreateNewReport();
            }

			form.DesignDockManager[DesignDockPanelType.FieldList].Show();
			form.ShowDialog();
		}

<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
        [CommandHandler("Create Report For <xsl:value-of select="$FormularName"/>")]
        public void OnCreateReport<xsl:value-of select="$FormularName"/>(object sender, EventArgs e)
        {
			LoadDesigner(ReportType.<xsl:value-of select="$FormularName"/>);
		}
		
        [CommandHandler("<xsl:value-of select="@menuname"/>")]
        public void On<xsl:value-of select="$FormularName"/>(object sender, EventArgs e)
        {
            var workItem = WorkItems.Get&lt;<xsl:value-of select="$FormularName"/>CRUDWorkItem&gt;("<xsl:value-of select="$FormularName"/>_" + viewMode);

            if (workItem == null)
            {
                workItem = WorkItems.AddNew&lt;<xsl:value-of select="$FormularName"/>CRUDWorkItem&gt;("<xsl:value-of select="$FormularName"/>_" + viewMode);
            }

			workItem.ViewMode = viewMode;
            workItem.Show(contentWorkspace);
        }
</xsl:for-each>

        [CommandHandler(CommandNames.ChangePassword)]
        public void OnChangePassword(object sender, EventArgs e)
        {
            IChangePasswordService changePasswordService = RootWorkItem.Services.Get&lt;IChangePasswordService&gt;(true);
            if (!changePasswordService.ChangePassword())
            {
                XtraMessageBox.Show("Your password was not changed. Maybe your provided old one was not correct.", "Error");
            }
        }

		[CommandHandler(CommandNames.HelpAbout)]
		public void OnHelpAbout(object sender, EventArgs e)
		{
            ShowHelpAbout();
        }

        [EventSubscription(EventNames.HelpAbout, ThreadOption.UserInterface)]
        public void OnHelpAboutEvent(object sender, EventArgs e)
        {
            ShowHelpAbout();
        }

		const string DockableStatisticsView = "DockableStatisticsView";

		/// &lt;summary&gt;
		/// Usage sample for the CABDevExpress.Extension Kit DockManagerWorkspace
		/// &lt;/summary&gt;
		/// &lt;param name="dockWorkspace"&gt;&lt;/param&gt;
		public void Show(IWorkspace dockWorkspace)
		{
			var info = new DockManagerSmartPartInfo {Name = "Statistics", Dock = DockingStyle.Right};

			SmartParts.AddNew&lt;StatisticsBarView&gt;(DockableStatisticsView);
			dockWorkspace.Show(SmartParts[DockableStatisticsView], info);
		}
	}
	
	public enum ViewMode {
		ViewGrid,
		ViewFixedForm,
		ViewDesignableForm,
		ViewGenericDataLayoutForm
	}
}
</xsl:template>
</xsl:stylesheet>