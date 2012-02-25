<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="Entity.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/>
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

using System;

namespace <xsl:value-of select="$ApplicationName"/>Common
{
	[Serializable]
	public class <xsl:value-of select="$FormularName"/>
	{
		private readonly int id;

		public <xsl:value-of select="$FormularName"/>()
		{
			id = -1;
		}
		
		public <xsl:value-of select="$FormularName"/>(int _id, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
			<xsl:if test="position() != 1">,</xsl:if>int _<xsl:value-of select="@name"/>
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
			<xsl:if test="position() != 1">,</xsl:if>int _<xsl:value-of select="@name"/>
    </xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			<xsl:if test="position() != 1">,</xsl:if>bool _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			<xsl:if test="position() != 1">,</xsl:if>float _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			<xsl:if test="position() != 1">,</xsl:if>int _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			<xsl:if test="position() != 1">,</xsl:if>string _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			/*<xsl:if test="position() != 1">,</xsl:if>binary _<xsl:value-of select="@name"/>*/
			</xsl:when>
			<xsl:otherwise>
			/*<xsl:if test="position() != 1">,</xsl:if>unknown _<xsl:value-of select="@name"/>*/
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>)
		{
			id = _id;
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            //this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
            //this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
		}

		/// &lt;summary&gt;
		/// The unique id of the <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public int ID
		{
			get { return id; }
		}

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public int _<xsl:value-of select="@name"/> { get; set; }
	</xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public int _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='String'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		//public binary _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:otherwise>
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		//public _<xsl:value-of select="@dbtype"/>  <xsl:value-of select="@name"/> { get; set; }
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		public override string ToString()
		{
			string FormatStringValue = "";
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
			<xsl:if test="position()!=1">
			FormatStringValue += ", ";
			</xsl:if>
			FormatStringValue += "{<xsl:value-of select="position()-1"/>}";
</xsl:for-each>
			return string.Format(FormatStringValue, <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
			<xsl:if test="position()!=1">, </xsl:if>_<xsl:value-of select="@name"/></xsl:for-each>).Substring(0, 20);

		}
	}
}
</xsl:template>
</xsl:stylesheet>
