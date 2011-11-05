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

namespace <xsl:value-of select="$ApplicationName"/>Module.Services
{
	[Service]
	public class <xsl:value-of select="$FormularName"/>Service
	{
		private readonly ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt; <xsl:value-of select="$FormularName"/>s;

		public <xsl:value-of select="$FormularName"/>Service()
		{
			<xsl:value-of select="$FormularName"/>s = new ListDictionary&lt;int, <xsl:value-of select="$FormularName"/>&gt;
			                   	{
			                   		{1, new <xsl:value-of select="$FormularName"/>(1, 123456781, "Checking", 1842)},
			                   		{1, new <xsl:value-of select="$FormularName"/>(2, 123456782, "Savings", 9367)},
			                   		{2, new <xsl:value-of select="$FormularName"/>(3, 54491229, "Salary from Employer", 1000)},
			                   		{2, new <xsl:value-of select="$FormularName"/>(4, 54491243, "House loan", -450000)},
			                   		{2, new <xsl:value-of select="$FormularName"/>(5, 051500044, "Student loan", -41345)},
			                   		{3, new <xsl:value-of select="$FormularName"/>(6, 987654321, "Interest Checking", 2496)},
			                   		{3, new <xsl:value-of select="$FormularName"/>(7, 987654322, "Money Market", 21959)},
			                   		{3, new <xsl:value-of select="$FormularName"/>(8, 987654323, "Car Loan", -19483)}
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