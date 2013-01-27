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

<xsl:template name="RibbonWindows.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System.Drawing;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Shell.Properties;
//using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using CABDevExpress.Workspaces;
using DevExpress.XtraBars;
using DevExpress.XtraBars.Ribbon;
using DevExpress.XtraTabbedMdi;
using Microsoft.Practices.CompositeUI;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    internal static class <xsl:value-of select="$ApplicationName"/>RibbonWindows
    {
        private static WindowMenuHelper windowMenuHelper = new WindowMenuHelper();

        internal static void Add(WorkItem workItem, XtraTabbedMdiWorkspace mdiManager)
        {
            RibbonPageGroup ribbonGroup = new RibbonPageGroup(ExtensionSiteNames.RibbonWindows);
            workItem.UIExtensionSites[ExtensionSiteNames.MainMenu].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
            workItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.RibbonWindows, ribbonGroup);

            windowMenuHelper.MdiWorkSpace = mdiManager;
            //windowMenuHelper.Shell = shell;

            AddAllRibbonItems(workItem); 
        }

        private static void AddAllRibbonItems(WorkItem workItem)
        {
            AddBarItem(workItem, "&amp;Cascade", Resources.WindowCascade16, Resources.WindowCascade32, windowMenuHelper.MdiLayoutCascade);
            AddBarItem(workItem, "Tile &amp;Horizontally", Resources.WindowsTileHoriz16, Resources.WindowsTileHoriz32, windowMenuHelper.MdiLayoutTileHorizontal);
            AddBarItem(workItem, "Tile &amp;Vertically", Resources.WindowsTileVert16, Resources.WindowsTileVert32, windowMenuHelper.MdiLayoutTileVertical);

            BarCheckItem bbiTabbed = AddCheckItem(workItem, "&amp;Use Tabbed MDI", windowMenuHelper.MdiChangeMode);
            bbiTabbed.Checked = true;

            BarSubItem bsiWindows = new BarSubItem();
            bsiWindows.Caption = "&amp;Windows";
            AddItem(bsiWindows, workItem);
            bsiWindows.AddItem(new BarMdiChildrenListItem());
        }

        private static BarCheckItem AddCheckItem(WorkItem workItem, string caption, ItemClickEventHandler itemClickEventHandler)
        {
            BarCheckItem item = new BarCheckItem();
            item.Caption = caption;
            item.ItemClick += itemClickEventHandler;
            AddItem(item, workItem);
            return item;
        }

        private static BarButtonItem AddBarItem(WorkItem workItem, string caption, Image glyph, Image largeGlyph,
            ItemClickEventHandler itemClickEventHandler)
        {
            BarButtonItem item = new BarButtonItem();
            item.RibbonStyle = RibbonItemStyles.SmallWithText;
            item.Caption = caption;
            item.Glyph = glyph;
            item.LargeGlyph = largeGlyph;
            // here we bypass the command and event broker of the CAB and set the
            // event handler directly. We could have used events and commands but
            // this is simpler and there is no advantage to using CAB commands
            // (other than it utilizes better decoupling).
            item.ItemClick += itemClickEventHandler;
            AddItem(item, workItem);
            return item;
        }

        private static void AddItem(BarItem item, WorkItem workItem)
        {
            workItem.UIExtensionSites[ExtensionSiteNames.RibbonWindows].Add&lt;BarItem&gt;(item);
        }
    }
}
</xsl:template>
</xsl:stylesheet>