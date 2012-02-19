<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="Service.cs">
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

// The example companies, organizations, products, domain names, e-mail addresses,
// logos, people, places, and events depicted herein are fictitious.  No association
// with any real company, organization, product, domain name, email address, logo,
// person, places, or events is intended or should be inferred.

using System.Collections;
using <xsl:value-of select="$ApplicationName"/>Common;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Utility;
using System;

namespace <xsl:value-of select="$ApplicationName"/>Module.Services
{
	public class MockValue {
		static Random r = new Random();
		
		public string StringValue { get { return "Mock value " + r.Next(10); } }
		public int IntegerValue { get { return r.Next(10000); } }
	}
	[Service]
	public class <xsl:value-of select="$FormularName"/>Service
	{
		private readonly ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt; <xsl:value-of select="$FormularName"/>s;

		public <xsl:value-of select="$FormularName"/>Service()
		{
			int AccountIDValue = 1;
			MockValue mv = new MockValue();
			<xsl:value-of select="$FormularName"/>s = new ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt;
			                   	{
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{1, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{1, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{2, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{2, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{2, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{3, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{3, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{3, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{3, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{4, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{4, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{4, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{4, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>,
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>{4, new <xsl:value-of select="$FormularName"/>(AccountIDValue++, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/><xsl:variable name="TableName" select="@tablename"/>mv.<xsl:value-of select="@dbtype"/>Value<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>)}<xsl:if test="position()!=last()">,
</xsl:if></xsl:for-each>
								};
		}

		public IEnumerable GetByCustomerID(int customerID)
		{
			return <xsl:value-of select="$FormularName"/>s[customerID];
		}
	}
}
</xsl:template>
</xsl:stylesheet>