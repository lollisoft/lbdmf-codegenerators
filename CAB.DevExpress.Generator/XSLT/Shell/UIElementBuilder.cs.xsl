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

<xsl:template name="UIElementBuilder.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System;
using System.Configuration;
using <xsl:value-of select="$ApplicationName"/>Shell.Config;
//using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using DevExpress.XtraBars;
using DevExpress.XtraBars.Ribbon;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    /// &lt;summary&gt;
    /// This is a temporary implementation that will be replaced with something
    /// richer when we move it into the framework.
    /// &lt;/summary&gt;
    public static class UIElementBuilder
    {
        // Loads the menu items from App.config and put them into the menu strip, hooking
        // up the menu URIs for command dispatching.
        public static void LoadFromConfig(WorkItem workItem)
        {
            ShellItemsSection section = (ShellItemsSection)ConfigurationManager.GetSection("shellitems");

            foreach (MenuItemElement menuItem in section.MenuItems)
            {
                ProcessConfigItem(workItem, menuItem);
            }
        }

#if UseRibbonForm
        private static string InstantiateNonBarItemUiElement(WorkItem workItem, 
            MenuItemElement menuItem, string siteAndType, ref SimpleButton uiButton)
        {
            string site;
            site = siteAndType.Substring(0, siteAndType.IndexOf('='));
            if (workItem.UIExtensionSites.Contains(site))
            {
                string type = siteAndType.Substring(siteAndType.IndexOf('=') + 1);
                if (type != "SimpleButton")
                    throw new Exception("Unknown UI element type in configuration file.");
                if (uiButton == null)
                {
                    uiButton = new SimpleButton();
                    // OK. I'm abusing the system here to change a command into
                    // an event. I would not do this in anything other than a demo.
                    uiButton.Tag = menuItem.CommandName + "Event";
                    uiButton.Text = menuItem.Label;
                    uiButton.Image = MenuItemElement.GetGlyph(menuItem.Glyph);
                }
                workItem.UIExtensionSites[site].Add(uiButton);
            }
            return site;
        }

        private static void InstantiateBarItemUiElement(WorkItem workItem, 
            MenuItemElement menuItem, ref BarItem uiMenuItem, string site)
        {
            if (uiMenuItem == null)
            {
                uiMenuItem = menuItem.ToMenuItem();
                if (!String.IsNullOrEmpty(menuItem.CommandName))
                    workItem.Commands[menuItem.CommandName].AddInvoker(uiMenuItem, "ItemClick");
            }
            workItem.UIExtensionSites[site].Add(uiMenuItem);
        }

        private static void ProcessConfigItem(WorkItem workItem, MenuItemElement menuItem)
        {
            if (menuItem.Register)
            {
                RibbonPageGroup ribbonGroup = new RibbonPageGroup(menuItem.Label);
                workItem.UIExtensionSites[ExtensionSiteNames.MainMenu].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
                workItem.UIExtensionSites.RegisterSite(menuItem.RegistrationSite, ribbonGroup);
            }
            else
            {
                foreach (string siteAndType in menuItem.Site.Split(new char[] { ';' }))
                {
                    BarItem uiMenuItem = null;
                    SimpleButton uiButton = null;
                    string site = siteAndType;
                    if (siteAndType.Contains("="))
                        site = InstantiateNonBarItemUiElement(workItem, menuItem, siteAndType, ref uiButton);
                    else if (workItem.UIExtensionSites.Contains(site))
                        InstantiateBarItemUiElement(workItem, menuItem, ref uiMenuItem, site);
                }
            }
        }
#else
        private static void ProcessConfigItem(WorkItem workItem, MenuItemElement menuItem)
        {
            BarItem uiMenuItem = menuItem.ToMenuItem();

            foreach (string site in menuItem.Site.Split(new char[] { ';' }))
            {
                // this has not been modified to handle different uiElement types
                // if a siteType contains a different uiElement type the conditional
                // will fail and the uiElement item won't be added to the system.
                if (workItem.UIExtensionSites.Contains(site))
                {
                    workItem.UIExtensionSites[site].Add(uiMenuItem);
                }
            }

            if (menuItem.Register)
                workItem.UIExtensionSites.RegisterSite(menuItem.RegistrationSite, uiMenuItem);

            if (!String.IsNullOrEmpty(menuItem.CommandName))
                workItem.Commands[menuItem.CommandName].AddInvoker(uiMenuItem, "ItemClick");
        }
#endif

    }
}
</xsl:template>
</xsl:stylesheet>