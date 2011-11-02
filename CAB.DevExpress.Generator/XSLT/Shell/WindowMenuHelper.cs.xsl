<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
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