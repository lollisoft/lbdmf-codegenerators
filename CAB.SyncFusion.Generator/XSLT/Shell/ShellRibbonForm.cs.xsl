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
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.ObjectBuilder;
using ShellCommon.Constants;
using Syncfusion.Windows.Forms.Tools;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace Shell
{
    public partial class ShellRibbonForm : RibbonForm
    {
        private WorkItem parentWorkItem;

        public ShellRibbonForm()
        {
            InitializeComponent();

            _layoutWorkspace.Name = WorkspaceNames.LayoutWorkspace;
        }
 
    
        [InjectionConstructor]
        public ShellRibbonForm(WorkItem workItem, Microsoft.Practices.CompositeUI.Services.IWorkItemTypeCatalogService service)
            : this()
        {
            parentWorkItem = workItem;
            parentWorkItem.UIExtensionSites.RegisterSite(WorkspaceNames.RibbonControlAdv, this.ribbonControlAdv1);
        }
}
}
</xsl:template>
</xsl:stylesheet>