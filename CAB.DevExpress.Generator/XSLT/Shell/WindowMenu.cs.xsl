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

<xsl:template name="WindowMenu.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System.Drawing;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Shell.Properties;
//using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using CABDevExpress.Workspaces;
using DevExpress.XtraBars;
using DevExpress.XtraTabbedMdi;
using Microsoft.Practices.CompositeUI;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    public class WindowMenu : BarSubItem
    {
    	private Bar bar;
        private readonly XtraTabbedMdiWorkspace mdiManager;
        //private readonly Form shell;
        private WindowMenuHelper menuHelper;
        private WorkItem rootWorkItem;

        public WindowMenu(Bar bar, XtraTabbedMdiWorkspace mdiManager, WorkItem rootWorkItem)
        {
            this.bar = bar;
            this.mdiManager = mdiManager;
            //this.shell = shell;
            this.rootWorkItem = rootWorkItem;
            Manager = bar.Manager;
            menuHelper = new WindowMenuHelper(mdiManager);

            Caption = "Window";
            AddAllMenuItems();
        }

        private void AddAllMenuItems()
        {
            BarButtonItem bbiTabbed = AddBarItem("&amp;Use Tabbed MDI", null, null, menuHelper.MdiChangeMode);
            bbiTabbed.ButtonStyle = BarButtonStyle.Check;
            bbiTabbed.Down = true;

            AddBarItem("&amp;Cascade", Resources.WindowCascade16, Resources.WindowCascade32, menuHelper.MdiLayoutCascade);
            AddBarItem("Tile &amp;Horizontally", Resources.WindowsTileHoriz16, Resources.WindowsTileHoriz32, menuHelper.MdiLayoutTileHorizontal);
            AddBarItem("Tile &amp;Vertically", Resources.WindowsTileVert16, Resources.WindowsTileVert32, menuHelper.MdiLayoutTileVertical);

            BarSubItem bsiWindows = new BarSubItem(Manager, "&amp;Windows");
            AddItem(bsiWindows);
            bsiWindows.AddItem(new BarMdiChildrenListItem());
        }

        private BarButtonItem AddBarItem(string caption, Image glyph, Image largeGlyph,
            ItemClickEventHandler itemClickEventHandler)
        {
            BarButtonItem item = new BarButtonItem(Manager, caption);
            item.Glyph = glyph;
            item.LargeGlyph = largeGlyph;
            item.ItemClick += itemClickEventHandler;
            AddItem(item);
            rootWorkItem.UIExtensionSites[ExtensionSiteNames.WindowToolBar].Add&lt;BarButtonItem&gt;(item);
            return item;
        }
    }
}
</xsl:template>
</xsl:stylesheet>