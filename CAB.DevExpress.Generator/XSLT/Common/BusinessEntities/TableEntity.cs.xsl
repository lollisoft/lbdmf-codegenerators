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

<xsl:template name="TableEntity.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="TableName"/><xsl:param name="TableID"/>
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

// Template: TableEntity.cs
using System;

namespace <xsl:value-of select="$ApplicationName"/>Common
{
	[Serializable]
	public class <xsl:value-of select="$TableName"/>
	{
		private readonly int id;

		public <xsl:value-of select="$TableName"/>()
		{
			id = -1;
		}

		/// &lt;summary&gt;
		/// The unique id of the <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public int ID
		{
			get { return id; }
		}

		<xsl:for-each select="//lbDMF/dbcolumns/column[@tableid=$TableID]">
		<xsl:choose>
			<xsl:when test="@typ='Bit'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='Float'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='FLOAT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='int4'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public int _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='String'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='bpchar'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='DATE'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='DATETIME'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='TEXT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='Binary'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:otherwise>
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		//public _<xsl:value-of select="@typ"/>  <xsl:value-of select="@name"/> { get; set; }
			</xsl:otherwise>
		</xsl:choose>
</xsl:for-each>
	}
}
</xsl:template>
</xsl:stylesheet>
