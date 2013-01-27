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
<xsl:import href="../exsl.xsl"/>

<xsl:template name="ShellRibbonForm.cs">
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
//using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using CABDevExpress.UIElements;
using CABDevExpress.Workspaces;
using DevExpress.LookAndFeel;
using DevExpress.Utils;
using DevExpress.XtraBars.Ribbon;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.EventBroker;
using Microsoft.Practices.CompositeUI.Services;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.ObjectBuilder;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    // The shell represents the main window of the application. The shell
    // provides a menu, status bar, and a single workspace for the rest of
    // the window. Modules will use the workspace to display their role-
    // specific user interface.
    //
    // Core menu items (like Exit) are handled in the shell. We
    // ask for them to be dispatched on the user interface thread so that
    // we can directly call Form methods without using Invoke.
    //
    // We listen for status update events. Modules can fire status update
    // events to tell us to change the status bar.
    public partial class <xsl:value-of select="$ApplicationName"/>ShellRibbonForm : RibbonForm
    {
        private readonly WorkItem workItem;
        private IWorkItemTypeCatalogService workItemTypeCatalog;
        private readonly DockManagerWorkspace dockManagerWorkspace;

        public <xsl:value-of select="$ApplicationName"/>ShellRibbonForm()
        {
            InitializeComponent();
            barStaticItem1.Caption = String.Empty;
            dockManagerWorkspace = new DockManagerWorkspace(dockManager);
            AllowFormGlass = DefaultBoolean.False;
        }

        /// &lt;summary&gt;
        /// This constructor will be called by ObjectBuilder when the Form is created
        /// by calling WorkItem.Items.AddNew.
        /// &lt;/summary&gt;
        [InjectionConstructor]
        public <xsl:value-of select="$ApplicationName"/>ShellRibbonForm(WorkItem workItem, IWorkItemTypeCatalogService workItemTypeCatalog)
            : this()
        {
            this.workItem = workItem;
            this.workItemTypeCatalog = workItemTypeCatalog;
        }

        [CommandHandler(CommandNames.Exit)]
        public void OnFileExit(object sender, EventArgs e)
        {
            Application.Exit();
        }

        [EventSubscription(EventNames.Exit, ThreadOption.UserInterface)]
        public void OnFileExitEvent(object sender, EventArgs e)
        {
            Application.Exit();
        }

        [EventSubscription(EventNames.StatusUpdate, Thread = ThreadOption.UserInterface)]
        public void OnStatusUpdate(object sender, DataEventArgs&lt;string&gt; e)
        {
            barStaticItem1.Caption = e.Data;
        }

        [EventSubscription(EventNames.RibbonSkinChange, ThreadOption.UserInterface)]
        public void ModifyLookAndFeel(object sender, DataEventArgs&lt;DynamicCommandEventLink&gt; e)
        {
            UserLookAndFeel.Default.SetSkinStyle((string)e.Data.Data);
        }

        public XtraNavBarWorkspace NavBarWorkspace
        {
            get { return navBarWorkspace; }
        }

        public DockManagerWorkspace DockManagerWorkspace
        {
            get { return dockManagerWorkspace; }
        }
    }
}
</xsl:template>
</xsl:stylesheet>