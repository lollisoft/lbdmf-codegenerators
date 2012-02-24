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

            try
            {
                RibbonPage ribbonPage = new RibbonPage(BankTellerRibbon);
                workItem.UIExtensionSites[ExtensionSiteNames.Ribbon].Add&lt;RibbonPage&gt;(ribbonPage);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbon, ribbonPage);

                RibbonPageGroup ribbonGroup = new RibbonPageGroup(BankTellerRibbonGroup);
                workItem.UIExtensionSites[BankTellerRibbon].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
                workItem.UIExtensionSites.RegisterSite(BankTellerRibbonGroup, ribbonGroup);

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
                createCommand(BankTellerRibbonGroup, <xsl:value-of select="$FormularName"/>, btn<xsl:value-of select="$FormularName"/>);
</xsl:for-each>
            }
            catch (Exception e)
            {
                XtraMessageBox.Show("Failed to init module ribbon page: " + e.Message, "Error");
            }
        }

        private void createCommand(string BankTellerRibbonGroup, string acceptCustomerCaption, BarButtonItem command1)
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