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

using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using DevExpress.XtraBars;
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

			//Retrieve well known workspaces
			IWorkspace navbarWorkspace = workItem.Workspaces[WorkspaceNames.ShellNavBarWorkspace];
			IWorkspace contentWorkspace = workItem.Workspaces[WorkspaceNames.ShellContentWorkspace];

            <xsl:value-of select="$ApplicationName"/>WorkItem <xsl:value-of select="$ApplicationName"/>WorkItem = workItem.WorkItems.AddNew&lt;<xsl:value-of select="$ApplicationName"/>WorkItem&gt;();
            <xsl:value-of select="$ApplicationName"/>WorkItem.Show(navbarWorkspace, contentWorkspace);

			IWorkspace dockWorkspace = workItem.Workspaces[WorkspaceNames.DockManagerWorkspace];
			<xsl:value-of select="$ApplicationName"/>WorkItem.Show(dockWorkspace);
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