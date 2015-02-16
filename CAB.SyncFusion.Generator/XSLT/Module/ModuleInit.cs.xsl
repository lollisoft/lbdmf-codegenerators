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

<xsl:template name="ModuleInit.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="USE_XPO"/>
<!-- Auth pattern to be implemented -->
<xsl:param name="SUPPORT_BROKERED_AUTH"/>

<!-- WCF Based communication to a server -->
<xsl:param name="USE_DATASTORECLIENT"/>
<xsl:param name="DATASTORECLIENT_BINDING"/>
<xsl:param name="DATASTORECLIENT_SECURITY_MODE"/>
<xsl:param name="DB_ENGINE"/>using <xsl:value-of select="$ApplicationName"/>.Module.Properties;
using <xsl:value-of select="$ApplicationName"/>.Module.WorkItems;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using ShellCommon.Constants;
using ShellCommon.Helper;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using Syncfusion.Windows.Forms.Tools;
using System.Windows.Forms;

namespace <xsl:value-of select="$ApplicationName"/>.Module
{
    public class <xsl:value-of select="$ApplicationName"/>ModuleInit : ModuleInit
    {
        private readonly WorkItem workItem;
        private ToolStripBuilder tb;

        [InjectionConstructor]
        public <xsl:value-of select="$ApplicationName"/>ModuleInit([ServiceDependency] WorkItem workItem)
        {
            this.workItem = workItem;
            tb = new ToolStripBuilder();
        }

        public override void Load()
        {
            AddModuleRibbonPage();

            //Retrieve well known workspaces
            IWorkspace contentWorkspace = workItem.Workspaces[WorkspaceNames.LayoutWorkspace];

            <xsl:value-of select="$ApplicationName"/>WorkItem <xsl:value-of select="$ApplicationName"/>WorkItem = workItem.WorkItems.AddNew&lt;<xsl:value-of select="$ApplicationName"/>WorkItem&gt;();
            <xsl:value-of select="$ApplicationName"/>WorkItem.Show(null, contentWorkspace);
        }
        
        private void AddModuleRibbonPage()
        {
            string <xsl:value-of select="$ApplicationName"/>Ribbon = "<xsl:value-of select="$ApplicationName"/>";
            string <xsl:value-of select="$ApplicationName"/>RibbonGroup = "<xsl:value-of select="$ApplicationName"/> Group";
            string <xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup = "<xsl:value-of select="$ApplicationName"/> CRUD Group";
            string <xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup = "<xsl:value-of select="$ApplicationName"/> Window Group";
            string <xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup = "<xsl:value-of select="$ApplicationName"/> Report Group";

            try
            {
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>

<xsl:variable name="RibbonPageName"><xsl:call-template name="GetRibbonPageName"><xsl:with-param name="FormularID"><xsl:value-of select="$FormularID"/></xsl:with-param></xsl:call-template></xsl:variable>
<xsl:variable name="RibbonGroupName"><xsl:call-template name="GetRibbonGroupName"><xsl:with-param name="FormularID"><xsl:value-of select="$FormularID"/></xsl:with-param></xsl:call-template></xsl:variable>
                CreateLargeRibbonItem(<xsl:value-of select="$ApplicationName"/>RibbonGroup, "<xsl:value-of select="@menuname"/>", "<xsl:value-of select="$RibbonPageName"/>", "<xsl:value-of select="$RibbonGroupName"/>", Resources.<xsl:value-of select="$FormularName"/>, Resources.<xsl:value-of select="$FormularName"/>);
</xsl:for-each>
            }
            catch (Exception e)
            {

            }
        }

        private void CreateLargeRibbonItem(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string caption, string ribbonPage, string ribbonGroup, Bitmap smallImage, Bitmap largeImage, System.Windows.Forms.Keys keys = System.Windows.Forms.Keys.None)
        {
            var btnAnwendungen = tb.AddToolStripButton(caption, largeImage, TextImageRelation.ImageAboveText, false);
            
            createCommandButton(<xsl:value-of select="$ApplicationName"/>RibbonGroup, caption, btnAnwendungen, ribbonPage, ribbonGroup);
        }

        private void createCommandButton(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string acceptCustomerCaption, object command1, string ribbonPageName, string ribbonGroupName)
        {
            if (ribbonGroupName == null || ribbonGroupName.Trim() == "")
            {
                ribbonPageName = "Application";
                ribbonGroupName = <xsl:value-of select="$ApplicationName"/>RibbonGroup;
            }
			
			string pageTitle = ribbonPageName;
            string groupTitle = ribbonGroupName;

            ribbonPageName = "Page_" + ribbonPageName;
            ribbonGroupName = ribbonPageName + "_Group_" + ribbonGroupName;

            if (!workItem.UIExtensionSites.Contains(ribbonGroupName))
            {
                if (ribbonPageName != null &amp;&amp; ribbonPageName.Trim() != "")
                {
                    CreateRibbonPage(ribbonPageName, pageTitle);
                }
                CreateRibbonGroup(ribbonPageName, ribbonGroupName, groupTitle);
            }

            workItem.UIExtensionSites[ribbonGroupName].Add(command1);

            workItem.Commands[acceptCustomerCaption].AddInvoker(command1, "Click");
        }


        private void CreateRibbonGroup(string pageName, string groupName, string groupTitle)
        {
            if (!workItem.UIExtensionSites.Contains(groupName))
            {
                ToolStripEx ribbonGroup = new ToolStripEx();
                ribbonGroup.Text = groupTitle;
                workItem.UIExtensionSites[pageName].Add&lt;ToolStripEx&gt;(ribbonGroup);
                workItem.UIExtensionSites.RegisterSite(groupName, ribbonGroup);
            }
        }

        private void CreateRibbonPage(string pageName, string pageTitle)
        {
            if (!workItem.UIExtensionSites.Contains(pageName))
            {
                ToolStripTabItem item;

                item = new ToolStripTabItem();
                item.Text = pageTitle;
                item.Panel.TabItem = item;
                item.Panel.Size = new Size(979, 50);
                item.Size = new Size(100, 20);

                workItem.UIExtensionSites[WorkspaceNames.RibbonControlAdv].Add&lt;ToolStripTabItem&gt;(item);
                workItem.UIExtensionSites.RegisterSite(pageName, item.Panel);
            }
        }
    }
}
</xsl:template>

<xsl:template name="GetRibbonPageName"><xsl:param name="FormularID"/><xsl:value-of select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name='RibbonPageName']/@value"/></xsl:template>
<xsl:template name="GetRibbonGroupName"><xsl:param name="FormularID"/><xsl:value-of select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name='RibbonGroupName']/@value"/></xsl:template>

</xsl:stylesheet>