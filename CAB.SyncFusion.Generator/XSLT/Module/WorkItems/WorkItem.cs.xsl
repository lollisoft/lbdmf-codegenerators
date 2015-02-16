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
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="WorkItem.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using <xsl:value-of select="$ApplicationName"/>.Common;
using <xsl:value-of select="$ApplicationName"/>.Module.Views;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.SmartParts;
using System;
using System.Collections.Generic;
using System.Linq;

namespace <xsl:value-of select="$ApplicationName"/>.Module.WorkItems
{
    public class <xsl:value-of select="$ApplicationName"/>WorkItem : WorkItem, IShowInShell
    {
        private ViewMode viewMode = ViewMode.ViewGrid;
        private IWorkspace contentWorkspace;

        public <xsl:value-of select="$ApplicationName"/>WorkItem()
        {

        }

        public void Show(IWorkspace navbarWorkspace, IWorkspace content)
        {
            contentWorkspace = content;

            Activate();
        }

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
        [CommandHandler("<xsl:value-of select="@menuname"/>")]
        public void On<xsl:value-of select="$FormularName"/>(object sender, EventArgs e)
        {
            var workItem = WorkItems.Get&lt;<xsl:value-of select="$FormularName"/>CRUDWorkItem&gt;("<xsl:value-of select="$FormularName"/>_" + viewMode);

            if (workItem == null)
            {
                workItem = WorkItems.AddNew&lt;<xsl:value-of select="$FormularName"/>CRUDWorkItem&gt;("<xsl:value-of select="$FormularName"/>_" + viewMode);
            }

			workItem.ViewMode = viewMode;
            workItem.Show(contentWorkspace);
        }
</xsl:for-each>
    }

}
</xsl:template>
</xsl:stylesheet>