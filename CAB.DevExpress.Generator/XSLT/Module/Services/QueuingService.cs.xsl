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

<xsl:template name="QueuingService.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/>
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

using <xsl:value-of select="$ApplicationName"/>Common;
using Microsoft.Practices.CompositeUI;
using System;

namespace <xsl:value-of select="$ApplicationName"/>Module.Services
{
	public class MockValue<xsl:value-of select="$FormularName"/>Queue {
		static Random r = new Random();
		
		public string StringValue { get { return "Mock value " + r.Next(10); } }
		public string BinaryValue { get { return "Mock value " + r.Next(10); } }
		public bool BitValue { get { return false; } }
		public int IntegerValue { get { return r.Next(10000); } }
	}
	[Service]
	public class <xsl:value-of select="$FormularName"/>QueueService
	{
		private readonly <xsl:value-of select="$FormularName"/>[] <xsl:value-of select="$FormularName"/>Array;
		private int idx;

		public <xsl:value-of select="$FormularName"/>QueueService()
		{
			int <xsl:value-of select="$FormularName"/>IDValue = 1;
			MockValue<xsl:value-of select="$FormularName"/>Queue mv = new MockValue<xsl:value-of select="$FormularName"/>Queue();
			<xsl:if test="count(//lbDMF/formularfields/formular[@formularid=$FormularID])>0">
			<xsl:value-of select="$FormularName"/>Array = new[]
				{
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>new <xsl:value-of select="$FormularName"/>(<xsl:value-of select="$FormularName"/>IDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>
				};
			</xsl:if>
		}

		public bool HasMore
		{
			get
			{
				return idx &lt; <xsl:value-of select="$FormularName"/>Array.Length;
			}
		}

		public <xsl:value-of select="$FormularName"/> GetNext()
		{
			if (!HasMore)
				return null;

			return <xsl:value-of select="$FormularName"/>Array[idx++];
		}
	}
}
</xsl:template>
</xsl:stylesheet>