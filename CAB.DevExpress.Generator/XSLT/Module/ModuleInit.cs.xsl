<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../exsl.xsl"/>

<xsl:template name="ModuleInit.cs">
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
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using DevExpress.XtraEditors;
using DevExpress.XtraBars;
using DevExpress.XtraBars.Ribbon;
using <xsl:value-of select="$ApplicationName"/>Module.Properties;
using System.Drawing;

namespace <xsl:value-of select="$ApplicationName"/>Module
{
	// This is the initialization class for the Module. Any classes in the assembly that
	// derive from Microsoft.Practices.CompositeUI.ModuleInit will automatically
	// be created and called for initialization.

	public class <xsl:value-of select="$ApplicationName"/>ModuleInit : ModuleInit
	{
		private readonly WorkItem workItem;
		
		[InjectionConstructor]
		public <xsl:value-of select="$ApplicationName"/>ModuleInit([ServiceDependency] WorkItem workItem)
		{
			this.workItem = workItem;
		}

		private BarButtonItem editMenuItemSave;
        private BarButtonItem editMenuItemNew;
        private BarButtonItem editMenuItemDelete;
        private BarButtonItem editMenuItemFirst;
        private BarButtonItem editMenuItemPrevious;
        private BarButtonItem editMenuItemNext;
        private BarButtonItem editMenuItemLast;

        private BarButtonItem editMenuItemSimpleMode;
        private BarButtonItem editMenuItemDesignableMode;
        private BarButtonItem editMenuItemGridMode;
		
		public override void Load()
		{
			AddCustomerMenuItem();

            AddModuleRibbonPage();

			//Retrieve well known workspaces
			IWorkspace navbarWorkspace = workItem.Workspaces[WorkspaceNames.ShellNavBarWorkspace];
			IWorkspace contentWorkspace = workItem.Workspaces[WorkspaceNames.ShellContentWorkspace];

            <xsl:value-of select="$ApplicationName"/>WorkItem <xsl:value-of select="$ApplicationName"/>WorkItem = workItem.WorkItems.AddNew&lt;<xsl:value-of select="$ApplicationName"/>WorkItem&gt;();
            <xsl:value-of select="$ApplicationName"/>WorkItem.Show(navbarWorkspace, contentWorkspace);

			IWorkspace dockWorkspace = workItem.Workspaces[WorkspaceNames.DockManagerWorkspace];
			<xsl:value-of select="$ApplicationName"/>WorkItem.Show(dockWorkspace);
		}
		
        private void AddModuleRibbonPage()
        {
            //RibbonPage ribbonPage = new RibbonPage(ExtensionSiteNames.RibbonLookAndFeel);
            string BankTellerRibbon = "BankTeller";
            string BankTellerRibbonGroup = "BankTeller Group";
            string BankTellerRibbonCRUDGroup = "BankTeller CRUD Group";
            string BankTellerRibbonCRUDWindowGroup = "BankTeller Window Group";

            try
            {
                RibbonPage ribbonPage = new RibbonPage(BankTellerRibbon);
                workItem.UIExtensionSites[ExtensionSiteNames.Ribbon].Add&lt;RibbonPage&gt;(ribbonPage);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbon, ribbonPage);

                RibbonPageGroup ribbonGroup = new RibbonPageGroup(BankTellerRibbonGroup);
                workItem.UIExtensionSites[BankTellerRibbon].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbonGroup, ribbonGroup);

                RibbonPageGroup ribbonCRUDGroup = new RibbonPageGroup(BankTellerRibbonCRUDGroup);
                workItem.UIExtensionSites[BankTellerRibbon].Add&lt;RibbonPageGroup&gt;(ribbonCRUDGroup);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbonCRUDGroup, ribbonCRUDGroup);

                RibbonPageGroup ribbonCRUDWindowGroup = new RibbonPageGroup(BankTellerRibbonCRUDWindowGroup);
                workItem.UIExtensionSites[BankTellerRibbon].Add&lt;RibbonPageGroup&gt;(ribbonCRUDWindowGroup);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbonCRUDWindowGroup, ribbonCRUDWindowGroup);

<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID]">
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
                //<xsl:value-of select="$FormularName"/>
                const string <xsl:value-of select="$FormularName"/> = "<xsl:value-of select="@menuname"/>";
                var btn<xsl:value-of select="$FormularName"/> = new BarButtonItem
                {
                    Caption = <xsl:value-of select="$FormularName"/>,
                    Hint = "<xsl:value-of select="@menuhilfe"/>",
                    Glyph = Resources.<xsl:value-of select="$FormularName"/>,
                    LargeGlyph = Resources.<xsl:value-of select="$FormularName"/>,
                    //ItemShortcut = new BarShortcut(Keys.Control | Keys.A)
                };
                createCommandButton(BankTellerRibbonGroup, <xsl:value-of select="$FormularName"/>, btn<xsl:value-of select="$FormularName"/>);
</xsl:for-each>

            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "Save", Resources.CommitRow, ref editMenuItemSave);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "Delete", Resources.DeleteRow, ref editMenuItemDelete);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "New", Resources.NewRow, ref editMenuItemNew);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "First", Resources.FirstRow, ref editMenuItemFirst);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "Previous", Resources.PreviousRow, ref editMenuItemPrevious);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "Next", Resources.NextRow, ref editMenuItemNext);
            CreateBarButtonItem(BankTellerRibbonCRUDGroup, "Last", Resources.LastRow, ref editMenuItemLast);

            CreateBarButtonItem(BankTellerRibbonCRUDWindowGroup, "ViewGrid", Resources.ViewGrid, ref editMenuItemGridMode);
            CreateBarButtonItem(BankTellerRibbonCRUDWindowGroup, "ViewFixedForm", Resources.ViewFixedForm, ref editMenuItemSimpleMode);
            CreateBarButtonItem(BankTellerRibbonCRUDWindowGroup, "ViewDesignableForm", Resources.ViewDesignableForm, ref editMenuItemDesignableMode);
            }
            catch (Exception e)
            {
                XtraMessageBox.Show("Failed to init module ribbon page: " + e.Message, "Error");
            }
        }

        private void createCommandButton(string BankTellerRibbonGroup, string acceptCustomerCaption, BarButtonItem command1)
        {
            string extensionSite;
#if UseRibbonForm
            extensionSite = ExtensionSiteNames.File;
            // add also the the Quick Access Toolbar and to the ApplicationMenu
            workItem.UIExtensionSites[ExtensionSiteNames.RibbonQuickAccessToolbar].Add(command1);
            workItem.UIExtensionSites[BankTellerRibbonGroup].Add(command1);
#else
                queueItem = new BarSubItem { Caption = "Queue" };

                workItem.UIExtensionSites[ExtensionSiteNames.File].Add(queueItem);
                workItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.Queue, queueItem);
                extensionSite = ExtensionSiteNames.Queue;
                workItem.UIExtensionSites[ExtensionSiteNames.ToolBar].Add(command1);
#endif
            workItem.Commands[acceptCustomerCaption].AddInvoker(command1, "ItemClick");
        }

        private void CreateBarButtonItem(string BankTellerRibbonGroup, string Caption, Bitmap icon, ref BarButtonItem item)
        {
            if (item == null)
            {
                item = new BarButtonItem
                {
                    Caption = Caption,
                    Hint = Caption,
                    Glyph = icon,
                    LargeGlyph = icon
                };
                //UIExtensionSites[ExtensionSiteNames.File].Add(item);
				createCommandButton(BankTellerRibbonGroup, Caption, item);
            }
        }

		private void AddCustomerMenuItem()
		{
#if !UseRibbonForm
			BarItem customerItem = new BarSubItem();
            customerItem.Caption = "Customer";
			workItem.UIExtensionSites[ExtensionSiteNames.File].Add(customerItem);
			workItem.UIExtensionSites.RegisterSite(Resources.CustomerMenuExtensionSite, customerItem);
#endif
		}
	}
}
</xsl:template>
</xsl:stylesheet>