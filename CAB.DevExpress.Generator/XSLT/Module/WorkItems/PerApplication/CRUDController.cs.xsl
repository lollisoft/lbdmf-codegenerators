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
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="CRUDController.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="USE_XPO"/>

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

using <xsl:value-of select="$ApplicationName"/>Module.Services;
using Microsoft.Practices.CompositeUI;

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	public class <xsl:value-of select="$FormularName"/>CRUDController : Controller
	{
		// We depend on the customer queue service to tell us which customer is next
		private <xsl:value-of select="$TableName"/>Service _<xsl:value-of select="$FormularName"/>Service;
		private int index;

		public <xsl:value-of select="$FormularName"/>CRUDController()
		{
			index = 0;
		}
		
		[ServiceDependency]
		public <xsl:value-of select="$TableName"/>Service <xsl:value-of select="$FormularName"/>CRUDService
		{
			set { _<xsl:value-of select="$FormularName"/>Service = value; }
		}

		public new <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FormularName"/>CRUDWorkItem WorkItem
		{
			get { return base.WorkItem as <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FormularName"/>CRUDWorkItem; }
		}

		public <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> GetNext<xsl:value-of select="$FormularName"/>()
		{
			if (index &lt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1) 
				index++;
			return _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
		}

		// A grid directly operates on a list of <xsl:value-of select="$FormularName"/>, thus it does not need to operate with
		// The navigation buttons. But when a navigarion button is pressed the grid may be notified about the navigation event.
		public void WorkWith<xsl:value-of select="$FormularName"/>(<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> _<xsl:value-of select="$FormularName"/>)
		{
			WorkItem.WorkWith<xsl:value-of select="$FormularName"/>(_<xsl:value-of select="$FormularName"/>);
		}
	}
}
</xsl:template>
</xsl:stylesheet>