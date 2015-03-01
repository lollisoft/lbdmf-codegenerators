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
<xsl:import href="../exsl.xsl"/>

<xsl:template name="Entity.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="TableName"/><xsl:param name="TableID"/>using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace <xsl:value-of select="$ApplicationName"/>.Common
{
    public class <xsl:value-of select="$TableName"/> : NotifyPropertyChangedBase
    {
        private int _idField;

		<xsl:for-each select="//lbDMF/dbcolumns/column[@tablename=$TableName]">
<xsl:variable name="FieldName" select="@name"/>
	<xsl:choose>
			<xsl:when test="@typ='Bit'">
        private bool _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='BIT'">
        private bool _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='BOOLEAN'">
        private bool _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='Float'">
        private float _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='FLOAT'">
        private float _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='int4'">
<xsl:variable name="PK" select="//lbDMF/primarykeys/primarykey[@pkcolumn=$FieldName]/@pkcolumn"/>
<xsl:variable name="Key" select="//lbDMF/foreignkeys/foreignkey[@fktable=$TableName][@fkcolumn=$FieldName]/@fktable"/>
<!-- Ignore primary key definitions as defined above using an explicite aggregated field -->
<xsl:if test="not($PK)">
<!-- Ignore foreign keys as they are represented by object references and not their foreign key value -->
<xsl:if test="$Key!=$TableName">
        private int _<xsl:value-of select="@name"/>Field;
</xsl:if>
<xsl:if test="not($Key)">
        private int _<xsl:value-of select="@name"/>Field;
</xsl:if>
</xsl:if>
			</xsl:when>
			<xsl:when test="@typ='bpchar'">
        private string _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='richtext'">
        private string _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='DATETIME'">
        private DateTime _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='TEXT'">
        private string _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:when test="@typ='Binary'">
        //private binary _<xsl:value-of select="@name"/>Field;
			</xsl:when>
			<xsl:otherwise>
		/// &lt;summary&gt;
		/// <xsl:value-of select="@name"/> of <xsl:value-of select="$TableName"/>.
		/// &lt;/summary&gt;
		//[Persistent("<xsl:value-of select="@name"/>")]
		//public _<xsl:value-of select="@typ"/>  <xsl:value-of select="@name"/> { get; set; }
			</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

        public <xsl:value-of select="$TableName"/>()
        {
        }

        public int _id
        {
            get { return _idField; }
            set { SetField(ref _idField, value, "_idField"); }
        }

		<xsl:for-each select="//lbDMF/dbcolumns/column[@tablename=$TableName]">
<xsl:variable name="FieldName" select="@name"/>
	<xsl:choose>
			<xsl:when test="@typ='Bit'">
        public virtual bool _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='BIT'">
        public virtual bool _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='BOOLEAN'">
        public virtual bool _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='Float'">
        public virtual float _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='FLOAT'">
        public virtual float _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='int4'">
<xsl:variable name="PK" select="//lbDMF/primarykeys/primarykey[@pkcolumn=$FieldName]/@pkcolumn"/>
<xsl:variable name="Key" select="//lbDMF/foreignkeys/foreignkey[@fktable=$TableName][@fkcolumn=$FieldName]/@fktable"/>
<!-- Ignore primary key definitions as defined above using an explicite aggregated field -->
<xsl:if test="not($PK)">
<!-- Ignore foreign keys as they are represented by object references and not their foreign key value -->
<xsl:if test="$Key!=$TableName">
        public virtual int _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
</xsl:if>
<xsl:if test="not($Key)">
        public virtual int _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
</xsl:if>
</xsl:if>
			</xsl:when>
			<xsl:when test="@typ='bpchar'">
        public virtual string _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='richtext'">
        public virtual string _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='DATETIME'">
        public virtual DateTime _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='TEXT'">
        public virtual string _<xsl:value-of select="@name"/>
        {
            get { return _<xsl:value-of select="@name"/>Field; }
            set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        }
			</xsl:when>
			<xsl:when test="@typ='Binary'">
        //public virtual binary _<xsl:value-of select="@name"/>
        //{
        //    get { return _<xsl:value-of select="@name"/>Field; }
        //    set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        //}
			</xsl:when>
			<xsl:otherwise>
        //public virtual <xsl:value-of select="@typ"/> _<xsl:value-of select="@name"/>
        //{
        //    get { return _<xsl:value-of select="@name"/>Field; }
        //    set { SetField(ref _<xsl:value-of select="@name"/>Field, value, "_<xsl:value-of select="@name"/>Field"); }
        //}
			</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
    }
}
</xsl:template>
</xsl:stylesheet>