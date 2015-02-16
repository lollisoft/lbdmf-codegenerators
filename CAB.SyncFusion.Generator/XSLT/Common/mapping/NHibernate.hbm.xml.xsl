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

<xsl:template name="NHibernate.hbm.xml">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>&lt;?xml version="1.0"?&gt;
&lt;hibernate-mapping xmlns="urn:nhibernate-mapping-2.2"
                   namespace="<xsl:value-of select="$ApplicationName"/>.Common"
                   assembly="<xsl:value-of select="$ApplicationName"/>.Common"&gt;
  &lt;!--
	Relationships overview
	=========================================
	A Product is in many categories
	A Category has many products
	An Order has many order lines
	An OrderLine belongs to an Order
	An OrderLine belongs to a Product
--&gt;

<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>

  &lt;class name="<xsl:value-of select="$TableName"/>" table="<xsl:value-of select="$TableName"/>" lazy="false"&gt;

    &lt;id name="_id"&gt;
      &lt;column name="ID" /&gt;
      &lt;generator class="native" /&gt;
    &lt;/id&gt;
	
		<xsl:for-each select="//lbDMF/dbcolumns/column[@tablename=$TableName]">
<xsl:variable name="FieldName" select="@name"/>
	<xsl:choose>
			<xsl:when test="@typ='Bit'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='BIT'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='BOOLEAN'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='Float'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='FLOAT'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='int4'">
<xsl:variable name="PK" select="//lbDMF/primarykeys/primarykey[@pkcolumn=$FieldName]/@pkcolumn"/>
<xsl:variable name="Key" select="//lbDMF/foreignkeys/foreignkey[@fktable=$TableName][@fkcolumn=$FieldName]/@fktable"/>
<!-- Ignore primary key definitions as defined above using an explicite aggregated field -->
<xsl:if test="not($PK)">
<!-- Ignore foreign keys as they are represented by object references and not their foreign key value -->
<xsl:if test="$Key!=$TableName">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
</xsl:if>
<xsl:if test="not($Key)">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
</xsl:if>
</xsl:if>
			</xsl:when>
			<xsl:when test="@typ='bpchar'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='richtext'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='DATETIME'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='TEXT'">
    &lt;property name="_<xsl:value-of select="@name"/>" not-null="true" &gt;
      &lt;column name="<xsl:value-of select="@name"/>"/&gt;
    &lt;/property&gt;
			</xsl:when>
			<xsl:when test="@typ='Binary'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

  &lt;/class&gt;

</xsl:for-each>

&lt;/hibernate-mapping&gt;
</xsl:template>
</xsl:stylesheet>