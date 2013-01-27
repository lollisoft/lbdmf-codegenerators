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

<xsl:template name="Service.cs">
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

// The example companies, organizations, products, domain names, e-mail addresses,
// logos, people, places, and events depicted herein are fictitious.  No association
// with any real company, organization, product, domain name, email address, logo,
// person, places, or events is intended or should be inferred.

using System.Collections;
using <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Utility;
using System;
using System.Collections.Generic;
<xsl:if test="$USE_XPO='yes'">
using DevExpress.Xpo;
</xsl:if>

namespace <xsl:value-of select="$ApplicationName"/>Module.Services
{
	public class MockValue<xsl:value-of select="$FormularName"/> {
		static Random r = new Random();
		
		public string StringValue { get { return "Mock value " + r.Next(10); } }
		public string BinaryValue { get { return "Mock value " + r.Next(10); } }
		public bool BitValue { get { return false; } }
		public int IntegerValue { get { return r.Next(10000); } }
	}
	[Service]
	public class <xsl:value-of select="$FormularName"/>Service
	{
<xsl:if test="$USE_XPO!='yes'">
		private ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt; _<xsl:value-of select="$FormularName"/>List;
        public List&lt;<xsl:value-of select="$FormularName"/>&gt; <xsl:value-of select="$FormularName"/>List
        {
            get { return _<xsl:value-of select="$FormularName"/>List.Values; }
        }
</xsl:if>

<xsl:if test="$USE_XPO='yes'">
		XPCollection&lt;<xsl:value-of select="$FormularName"/>&gt; coll<xsl:value-of select="$FormularName"/> = new XPCollection&lt;<xsl:value-of select="$FormularName"/>&gt;();
		public XPCollection&lt;<xsl:value-of select="$FormularName"/>&gt; Load()
		{
			int AccountIDValue = 1;

			coll<xsl:value-of select="$FormularName"/>.DeleteObjectOnRemove = true;
            coll<xsl:value-of select="$FormularName"/>.Load();
		
            if (coll<xsl:value-of select="$FormularName"/>.Count == 0)
			{
				CreateMockData();
                coll<xsl:value-of select="$FormularName"/>.Reload();
                coll<xsl:value-of select="$FormularName"/>.Load();
			}

			return coll<xsl:value-of select="$FormularName"/>;
		}
</xsl:if>

		protected void CreateMockData()
		{
			int AccountIDValue = 1;
			MockValue<xsl:value-of select="$FormularName"/> mv = new MockValue<xsl:value-of select="$FormularName"/>();
<xsl:if test="$USE_XPO='yes'">
			ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt; _<xsl:value-of select="$FormularName"/>List;
</xsl:if>
			_<xsl:value-of select="$FormularName"/>List = new ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt;
			                   	{
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'1'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'2'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'3'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'4'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'5'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'6'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'7'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'8'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'9'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'10'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'11'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'12'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>,
<xsl:call-template name="MockData">
		<xsl:with-param name="CustomerID" select="'13'"/>
		<xsl:with-param name="FormularID" select="$FormularID"/>
		<xsl:with-param name="FormularName" select="$FormularName"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
			};
            foreach (<xsl:value-of select="$FormularName"/> a in _<xsl:value-of select="$FormularName"/>List.Values) a.Save();

		}
		
		public <xsl:value-of select="$FormularName"/>Service()
		{
			int AccountIDValue = 1;
			
<xsl:if test="$USE_XPO='yes'">
            coll<xsl:value-of select="$FormularName"/>.Load();
            if (coll<xsl:value-of select="$FormularName"/>.Count == 0)
            {
</xsl:if>
				CreateMockData();
<xsl:if test="$USE_XPO='yes'">
			}
</xsl:if>			
		}

		public void Add(<xsl:value-of select="$FormularName"/> new<xsl:value-of select="$FormularName"/>)
		{
		
		}

		public void Delete(<xsl:value-of select="$FormularName"/> new<xsl:value-of select="$FormularName"/>)
		{
		
		}

		public void Save(<xsl:value-of select="$FormularName"/> new<xsl:value-of select="$FormularName"/>)
		{
		
		}
		
		public int Count()
		{
<xsl:if test="$USE_XPO='yes'">
            return coll<xsl:value-of select="$FormularName"/>.Count;
</xsl:if>			
<xsl:if test="$USE_XPO!='yes'">
			return _<xsl:value-of select="$FormularName"/>List.Count;
</xsl:if>			
		}
		
		public <xsl:value-of select="$FormularName"/> GetByIndex(int index)
		{
<xsl:if test="$USE_XPO='yes'">
            return coll<xsl:value-of select="$FormularName"/>[index];;
</xsl:if>			
<xsl:if test="$USE_XPO!='yes'">
			return _<xsl:value-of select="$FormularName"/>List.Values[index];
</xsl:if>
		}
		
<xsl:if test="$FormularName='CustomerAccount'">
		public IEnumerable GetByCustomerID(int customerID)
		{
			return _<xsl:value-of select="$FormularName"/>List[customerID];
		}
</xsl:if>
	}
}
</xsl:template>

<xsl:template name="MockData">
<xsl:param name="CustomerID"/>
<xsl:param name="FormularID"/>
<xsl:param name="FormularName"/>
<xsl:param name="ApplicationName"/>
<xsl:choose>
<xsl:when test="$ApplicationName='BankTeller'">
<xsl:if test="$FormularName='CustomerAccount'">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>
{<xsl:value-of select="$CustomerID"/>, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>
</xsl:if>

<xsl:if test="$FormularName='Customer'">

<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>
{<xsl:value-of select="$CustomerID"/>, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:otherwise>
</xsl:choose>
</xsl:for-each>)}<xsl:if test="position()!=last()">
</xsl:if>
</xsl:if>
</xsl:when>
<xsl:otherwise>
<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>
{<xsl:value-of select="$CustomerID"/>, new <xsl:value-of select="$FormularName"/>(AccountIDValue++<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
<xsl:variable name="FieldName" select="@name"/>
<xsl:variable name="TableName" select="@tablename"/>, mv.<xsl:value-of select="@dbtype"/>Value</xsl:otherwise>
</xsl:choose>
</xsl:for-each>)}<xsl:if test="position()!=last()">
</xsl:if>
</xsl:otherwise>
</xsl:choose>
</xsl:template>

</xsl:stylesheet>