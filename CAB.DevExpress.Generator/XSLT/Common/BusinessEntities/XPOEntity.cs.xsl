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

<xsl:template name="XPOEntity.cs">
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
using DevExpress.Xpo;

namespace <xsl:value-of select="$ApplicationName"/>Common.XPO
{
	public class <xsl:value-of select="$FormularName"/> : XPObject
	{
		public <xsl:value-of select="$FormularName"/>() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public <xsl:value-of select="$FormularName"/>(Session session)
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

		public <xsl:value-of select="$FormularName"/>(int _id<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
			<!--<xsl:if test="position() != 1">,</xsl:if>int _<xsl:value-of select="@name"/>-->
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
			, int _<xsl:value-of select="@name"/>
    </xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			, bool _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			, float _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='FLOAT'">
			, float _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			, int _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			, string _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='bpchar'">
			, string _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='DATE'">
			, DateTime _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='DATETIME'">
			, DateTime _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='TEXT'">
			, string _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			, string _<xsl:value-of select="@name"/>
			</xsl:when>
			<xsl:otherwise>
			/*, unknown _<xsl:value-of select="@name"/>*/
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>)
		{
			//Oid = _id;
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
            //this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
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
			<xsl:when test="@dbtype='FLOAT'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='bpchar'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DATE'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DATETIME'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='TEXT'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            this._<xsl:value-of select="@name"/> = _<xsl:value-of select="@name"/>;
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
		[Aggregated]
		public int ID
		{
			get { return Oid; }
		}

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	<!-- Als Aktion erzeugt in relationen -->
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		//[Persistent("<xsl:value-of select="@name"/>")]
		//public <xsl:value-of select="@name"/> _<xsl:value-of select="@name"/> { get; set; }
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
		[Persistent("<xsl:value-of select="@name"/>")]
		public bool _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='FLOAT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public float _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public int _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='String'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='bpchar'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='DATE'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='DATETIME'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public DateTime _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='TEXT'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		[Persistent("<xsl:value-of select="@name"/>")]
		public string _<xsl:value-of select="@name"/> { get; set; }
			</xsl:when>
			<xsl:otherwise>
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$FormularName"/>.
		/// &lt;/summary&gt;
		//[Persistent("<xsl:value-of select="@name"/>")]
		//public _<xsl:value-of select="@dbtype"/>  <xsl:value-of select="@name"/> { get; set; }
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation definitions (collection side) <xsl:value-of select="$FormularID"/>
<!-- The collection side. -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		// Action event <xsl:value-of select="@event"/> actionid <xsl:value-of select="@actionid"/>
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
	//<xsl:value-of select="$DetailFormularName"/>* detailForm_<xsl:value-of select="$DetailFormularName"/>;
	[Association("<xsl:value-of select="$FormularName"/>-<xsl:value-of select="$DetailFormularName"/>")]
	public XPCollection&lt;<xsl:value-of select="$DetailFormularName"/>&gt; <xsl:value-of select="$DetailFormularName"/> { get { return GetCollection&lt;<xsl:value-of select="$DetailFormularName"/>&gt;("<xsl:value-of select="$DetailFormularName"/>"); } }

		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>

		// Relation definitions (single side)
<!-- The single side. -->
	<xsl:for-each select="//lbDMF/formularactions/action">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="formularid" select="@formularid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:variable name="aID" select="//lbDMF/formulare/formular[@ID=$formularid]/@applicationid"/>
		<xsl:if test="$ApplicationID=$aID">
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">
		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	<xsl:if test="$FormularName=$DetailFormularName">
	<xsl:variable name="tempRealDetailFormularName" select="//lbDMF/formulare/formular[@ID=$formularid]/@name"/>
		<xsl:variable name="RealDetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempRealDetailFormularName"/>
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
	<xsl:if test="@steptyp='4'">
	//bool LB_STDCALL updateFromMaster_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	private <xsl:value-of select="$RealDetailFormularName"/> _<xsl:value-of select="$RealDetailFormularName"/>;
	[Association("<xsl:value-of select="$RealDetailFormularName"/>-<xsl:value-of select="$FormularName"/>")]
	public <xsl:value-of select="$RealDetailFormularName"/><xsl:value-of select="' '"/><xsl:value-of select="$RealDetailFormularName"/> {
      get { return _<xsl:value-of select="$RealDetailFormularName"/>; }
      set { SetPropertyValue("<xsl:value-of select="$RealDetailFormularName"/>", ref _<xsl:value-of select="$RealDetailFormularName"/>, value); }
    }

	</xsl:if>
	<xsl:if test="@steptyp='5'">
	//void LB_STDCALL updateFromDetail_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
	</xsl:if>
	</xsl:for-each>
	
		public override string ToString()
		{
			string FormatStringValue = "";
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
			<xsl:if test="position()!=1">
			FormatStringValue += ", ";
			</xsl:if>
			FormatStringValue += "{<xsl:value-of select="position()-1"/>}";
</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
			return string.Format(FormatStringValue<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:choose><xsl:when test="@isfk='1'"></xsl:when><xsl:otherwise>
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>, _<xsl:value-of select="@name"/></xsl:otherwise></xsl:choose></xsl:for-each>).Substring(0, 20);

		}
	}
}
</xsl:template>
</xsl:stylesheet>
