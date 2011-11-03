<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="MenuItemElementCollection.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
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

using System.Configuration;
using <xsl:value-of select="$ApplicationName"/>Shell.Config;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
	class MenuItemElementCollection : ConfigurationElementCollection
	{
		protected override ConfigurationElement CreateNewElement()
		{
			return new MenuItemElement();
		}

		protected override object GetElementKey(ConfigurationElement element)
		{
			var e = (MenuItemElement)element;
			return e.ID;
		}
	}
}
</xsl:template>
</xsl:stylesheet>