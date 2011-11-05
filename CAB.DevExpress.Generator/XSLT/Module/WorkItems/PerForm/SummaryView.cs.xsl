<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="SummaryView.cs">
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
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
    [SmartPart]
    public partial class <xsl:value-of select="$FormularName"/>SummaryView : XtraUserControl
    {
        private <xsl:value-of select="$FormularName"/>SummaryController controller;

        public <xsl:value-of select="$FormularName"/>SummaryView()
        {
            InitializeComponent();
        }

       
        [CreateNew]
        public <xsl:value-of select="$FormularName"/>SummaryController Controller
        {
            set { controller = value; }
        }

        private void OnSave(object sender, EventArgs e)
        {
            controller.Save();
        }

        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);
            if (!controller.WorkItem.UIExtensionSites.Contains("<xsl:value-of select="$FormularName"/>Context"))
            controller.WorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.<xsl:value-of select="$FormularName"/>Context, <xsl:value-of select="$FormularName"/>ContextMenu);
        }

        internal void FocusFirstTab()
        {
            if (tabbedWorkspace1.TabPages.Count &gt; 0)
                tabbedWorkspace1.SelectedTabPage = tabbedWorkspace1.TabPages[0];
        }
    }
}
</xsl:template>
</xsl:stylesheet>