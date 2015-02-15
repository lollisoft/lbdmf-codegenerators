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
                   namespace="lbDMFManager.Common"
                   assembly="lbDMFManager.Common"&gt;
  &lt;!--
	Relationships overview
	=========================================
	A Product is in many categories
	A Category has many products
	An Order has many order lines
	An OrderLine belongs to an Order
	An OrderLine belongs to a Product
--&gt;
  &lt;class name="anwendungen" table="anwendungen" lazy="false"&gt;

    &lt;id name="_id"&gt;
      &lt;column name="ID" /&gt;
      &lt;generator class="native" /&gt;
    &lt;/id&gt;

    &lt;property name="_name" not-null="true" length="250"&gt;
      &lt;column name="name"/&gt;
    &lt;/property&gt;

    &lt;property name="_titel" not-null="true" length="250"&gt;
      &lt;column name="titel"/&gt;
    &lt;/property&gt;

    &lt;property name="_modulename" not-null="true" length="250"&gt;
      &lt;column name="modulename"/&gt;
    &lt;/property&gt;

    &lt;property name="_functor" not-null="true" length="250"&gt;
      &lt;column name="functor"/&gt;
    &lt;/property&gt;

    &lt;property name="_interface" not-null="true" length="250"&gt;
      &lt;column name="interface"/&gt;
    &lt;/property&gt;

    &lt;property name="_requirements" not-null="true" length="250"&gt;
      &lt;column name="requirements"/&gt;
    &lt;/property&gt;

    &lt;property name="_background" not-null="true" length="250"&gt;
      &lt;column name="background"/&gt;
    &lt;/property&gt;

    &lt;property name="_model_complete" not-null="true" length="250"&gt;
      &lt;column name="model_complete"/&gt;
    &lt;/property&gt;

  &lt;/class&gt;

&lt;/hibernate-mapping&gt;
</xsl:template>
</xsl:stylesheet>