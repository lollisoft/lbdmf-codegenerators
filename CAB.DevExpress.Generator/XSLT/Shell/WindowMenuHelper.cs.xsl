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

<xsl:template name="WindowMenuHelper.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System;
using System.Windows.Forms;
using CABDevExpress.Workspaces;
using DevExpress.XtraTabbedMdi;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    internal class WindowMenuHelper
    {
        //public enum MdiMode
        //{
        //    Tabbed,
        //    Windowed
        //}

        //private MdiMode mdiMode = MdiMode.Tabbed;
        //private XtraTabbedMdiManager mdiManager;
        private XtraTabbedMdiWorkspace mdiWorkspace;
        //private Form shell;

        internal WindowMenuHelper() { }

        internal WindowMenuHelper(XtraTabbedMdiWorkspace mdiManager)
        {
            mdiWorkspace = mdiManager;
            //Shell = shell;
        }

        public XtraTabbedMdiWorkspace MdiWorkSpace
        {
            get { return mdiWorkspace; }
            set { mdiWorkspace = value; }
        }

        //public Form Shell
        //{
        //    get { return shell; }
        //    set { shell = value; }
        //}

        public void MdiChangeMode(object sender, EventArgs e)
        {
            //mdiMode = mdiMode == MdiMode.Tabbed ? MdiMode.Windowed : MdiMode.Tabbed; // Toggle
            //SetMdiMode(mdiMode);
            mdiWorkspace.MdiChangeMode();
        }

        //private void SetMdiMode(MdiMode mode)
        //{
        //    MdiWorkSpace.MdiParent = mode == MdiMode.Tabbed ? Shell : null;
        //}

        public void MdiLayoutCascade(object sender, EventArgs e)
        {
           // LayoutMdi(MdiLayout.Cascade);
            mdiWorkspace.LayoutMdi(MdiLayout.Cascade);
        }

        public void MdiLayoutTileHorizontal(object sender, EventArgs e)
        {
            //LayoutMdi(MdiLayout.TileHorizontal);
            mdiWorkspace.LayoutMdi(MdiLayout.TileHorizontal);
        }

        public void MdiLayoutTileVertical(object sender, EventArgs e)
        {
            //LayoutMdi(MdiLayout.TileVertical);
            mdiWorkspace.LayoutMdi(MdiLayout.TileVertical);
        }

        //private void LayoutMdi(MdiLayout layout)
        //{
        //    SetMdiMode(MdiMode.Windowed);
        //    MdiWorkSpace.MdiParent = null;
        //    Shell.LayoutMdi(layout);
        //}
    }
}
</xsl:template>
</xsl:stylesheet>