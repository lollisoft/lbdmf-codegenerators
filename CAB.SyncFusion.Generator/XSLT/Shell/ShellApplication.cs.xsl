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

<xsl:template name="ShellApplication.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.UIElements;
using Microsoft.Practices.CompositeUI.WinForms;
using Syncfusion.CAB.WinForms.Commands;
using Syncfusion.CAB.WinForms.UIElements;
using Syncfusion.Windows.Forms.Tools;
using Syncfusion.Windows.Forms.Tools.XPMenus;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace Shell
{
    class ShellApplication : FormShellApplication&lt;WorkItem, ShellRibbonForm&gt;
    {   
        /// &lt;summary&gt;
        /// Der Haupteinstiegspunkt für die Anwendung.
        /// &lt;/summary&gt;
        [STAThread]
        static void Main()
        {
#if (DEBUG)
            RunInDebugMode();
#else
            RunInReleaseMode();
#endif
        }

        protected override void AddServices()
        {
            base.AddServices();

            //RootWorkItem.Services.AddNew&lt;ProfileCatalogModuleInfoStore, IModuleInfoStore&gt;();
            //RootWorkItem.Services.AddNew&lt;WorkspaceLocatorService, IWorkspaceLocatorService&gt;();
            //RootWorkItem.Services.Remove&lt;IModuleEnumerator&gt;();
            //RootWorkItem.Services.Remove&lt;IModuleLoaderService&gt;();
            //RootWorkItem.Services.AddNew&lt;XmlStreamDependentModuleEnumerator, IModuleEnumerator&gt;();
            //RootWorkItem.Services.AddNew&lt;DependentModuleLoaderService, IModuleLoaderService&gt;();
            //RootWorkItem.Services.AddOnDemand&lt;ActionCatalogService, IActionCatalogService&gt;();
            //RootWorkItem.Services.AddOnDemand&lt;EntityTranslatorService, IEntityTranslatorService&gt;();
        }


        protected override void BeforeShellCreated()
        {
            base.BeforeShellCreated();
            //Registers Command Adapters.
            ICommandAdapterMapService mapService = this.RootWorkItem.Services.Get&lt;ICommandAdapterMapService&gt;();
            mapService.Register(typeof(BarItem), typeof(BarItemCommandAdapter));
            mapService.Register(typeof(TreeNodeAdv), typeof(TreeNodeCommandAdapter));
            mapService.Register(typeof(XPTaskBarItemCollectionAdapter), typeof(XPTaskBarCommandAdapter));
            mapService.Register(typeof(RibbonControlItemCollectionAdapter), typeof(RibbonControlCommandAdapter));

            // Registers UIElement Adapter Factories.
            IUIElementAdapterFactoryCatalog catalog = RootWorkItem.Services.Get&lt;IUIElementAdapterFactoryCatalog&gt;();
            catalog.RegisterFactory(new StatusBarAdvUIAdapterFactory());
            catalog.RegisterFactory(new XPMenusUIAdapterFactory());
            catalog.RegisterFactory(new TreeViewUIAdapterFactory());
            catalog.RegisterFactory(new XPTaskBarItemAdapterFactory());
            catalog.RegisterFactory(new RibbonControlItemAdapterFactory());
        }

        private static void RunInDebugMode()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            new ShellApplication().Run();
        }

        private static void RunInReleaseMode()
        {
            AppDomain.CurrentDomain.UnhandledException += new UnhandledExceptionEventHandler(AppDomainUnhandledException);
            Application.SetCompatibleTextRenderingDefault(false);
            try
            {
                new ShellApplication().Run();
            }
            catch (Exception ex)
            {
                HandleException(ex);
            }
        }


        private static void AppDomainUnhandledException(object sender, UnhandledExceptionEventArgs e)
        {
            HandleException(e.ExceptionObject as Exception);
        }

        private static void HandleException(Exception ex)
        {
            if (ex == null)
                return;

            //ExceptionPolicy.HandleException(ex, "Default Policy");
            MessageBox.Show("An unhandled exception occurred, and the application is terminating. For more information, see your Application event log.");
            Application.Exit();
        }
    }
}
</xsl:template>
</xsl:stylesheet>