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

<xsl:template name="XPOTableLightEntity.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="TableName"/><xsl:param name="TableID"/>//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

// Template: XPOTableLightEntity.cs
using System;
using DevExpress.Xpo;

namespace <xsl:value-of select="$ApplicationName"/>Common.XPO
{
	public class <xsl:value-of select="$TableName"/> : XPLiteObject
	{
		public <xsl:value-of select="$TableName"/>() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public <xsl:value-of select="$TableName"/>(Session session)
			: base(session)
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}

	    public override void AfterConstruction()
		{
			base.AfterConstruction();
			// Place here your initialization code. 
		}

        int _id;

		/// &lt;summary&gt;
		/// The unique id of the <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		<xsl:for-each select="//lbDMF/dbcolumns/column[@tableid=$TableID]">

<xsl:variable name="ColumnID" select="@ID"/>
	
<xsl:variable name="StereoType" select="//lbDMF/dbcolumnparameter/parameter[@columnid=$ColumnID][@name='stereotype']/@value"/>
		
		
<xsl:variable name="FieldName" select="@name"/>
	<xsl:choose>
			<xsl:when test="@typ='Bit'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='BIT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='BOOLEAN'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='Float'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='FLOAT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='int4'">
<xsl:variable name="PK" select="//lbDMF/primarykeys/primarykey[@pkcolumn=$FieldName]/@pkcolumn"/>
<xsl:variable name="Key" select="//lbDMF/foreignkeys/foreignkey[@fktable=$TableName][@fkcolumn=$FieldName]/@fktable"/>
<!-- Ignore primary key definitions as defined above using an explicite aggregated field -->
<xsl:if test="not($PK)">
<!-- Ignore foreign keys as they are represented by object references and not their foreign key value -->
<xsl:if test="$Key!=$TableName">
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public int _<xsl:value-of select="@name"/> { get; set; }
</xsl:if>
<xsl:if test="not($Key)">
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public int _<xsl:value-of select="@name"/> { get; set; }
</xsl:if>
</xsl:if>
			</xsl:when>
			<xsl:when test="@typ='bpchar'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='richtext'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='DATE'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='DATETIME'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='TEXT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		[MemberDesignTimeVisibility(false)]</xsl:if>		
		[Persistent("<xsl:value-of select="@name"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@name, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@name, 2))"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@typ='Binary'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		//[MemberDesignTimeVisibility(false)]</xsl:if>		
		//[Persistent("<xsl:value-of select="@name"/>")]
		//public binary _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:otherwise>
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
<xsl:if test="$StereoType='PasswordField'">
		// Hide a password field in the frontend.
		//[MemberDesignTimeVisibility(false)]</xsl:if>		
		//[Persistent("<xsl:value-of select="@name"/>")]
		//public _<xsl:value-of select="@typ"/>  <xsl:value-of select="@name"/> { get; set; }
			</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation definitions (collection side) <xsl:value-of select="$TableName"/> Id: <xsl:value-of select="$TableID"/>
<!-- The collection side. -->

		<xsl:for-each select="//lbDMF/foreignkeys/foreignkey[@pktable=$TableName]">
		<xsl:variable name="FKTableRefId" select="@tableid"/>
		<xsl:if test="//lbDMF/dbtables/table[@ID=$FKTableRefId][@anwendungenid=$ApplicationID]/@anwendungenid=$ApplicationID">
		[Association("<xsl:value-of select="@pktable"/>-<xsl:value-of select="@fktable"/>_<xsl:value-of select="@fkcolumn"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@fktable, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@fktable, 2))"/>")]
		public XPCollection&lt;<xsl:value-of select="@fktable"/>&gt; <xsl:value-of select="@fktable"/>_<xsl:value-of select="@fkcolumn"/> { get { return GetCollection&lt;<xsl:value-of select="@fktable"/>&gt;("<xsl:value-of select="@fktable"/>_<xsl:value-of select="@fkcolumn"/>"); } }
		</xsl:if>
		</xsl:for-each>

		// Relation definitions (single side) <xsl:value-of select="$TableName"/> Id: <xsl:value-of select="$TableID"/>
<!-- The single side. -->
		<xsl:for-each select="//lbDMF/foreignkeys/foreignkey[@tableid=$TableID][@fktable=$TableName]">
		private <xsl:value-of select="@pktable"/> _<xsl:value-of select="@fkcolumn"/>;
		[Association("<xsl:value-of select="@pktable"/>-<xsl:value-of select="$TableName"/>_<xsl:value-of select="@fkcolumn"/>")]
		[DisplayName("<xsl:value-of select="concat(translate(substring(@pktable, 1, 1), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), substring(@pktable, 2))"/>")]
		public <xsl:value-of select="@pktable"/><xsl:value-of select="' '"/><xsl:value-of select="@fkcolumn"/> {
		get { return _<xsl:value-of select="@fkcolumn"/>; }
		set { SetPropertyValue("<xsl:value-of select="@fkcolumn"/>", ref _<xsl:value-of select="@fkcolumn"/>, value); }
		}
	</xsl:for-each>
	}
}
</xsl:template>
</xsl:stylesheet>
