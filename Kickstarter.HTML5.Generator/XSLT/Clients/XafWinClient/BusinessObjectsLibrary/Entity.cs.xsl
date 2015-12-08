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
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="Entity.cs"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="Stereotype"/>using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl;
using DevExpress.Xpo;
using DevExpress.Xpo.Metadata;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BusinessObjectsLibrary {
    [DefaultClassOptions]
    public class <xsl:value-of select="$FormularName"/> : BaseObject {
<xsl:if test="$Stereotype='preferencepage'">
		Guid ownerId;
</xsl:if>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
		string __<xsl:value-of select="$FieldName"/>;
</xsl:for-each>

        public <xsl:value-of select="$FormularName"/>(Session session)
            : base(session) {
        }
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
		[Persistent("<xsl:value-of select="$FieldName"/>")]
        public string _<xsl:value-of select="$FieldName"/> {
            get {
                return __<xsl:value-of select="$FieldName"/>;
            }
            set {
                SetPropertyValue("_<xsl:value-of select="$FieldName"/>", ref __<xsl:value-of select="$FieldName"/>, value);
            }
        }
</xsl:for-each>
/*
        [Size(SizeAttribute.Unlimited), ValueConverter(typeof(ImageValueConverter))]
        public Image Photo {
            get { return GetDelayedPropertyValue&lt;Image&gt;("Photo"); }
            set { SetDelayedPropertyValue&lt;Image&gt;("Photo", value); }
        }
*/
<xsl:if test="$Stereotype='preferencepage'">
        [Browsable(false)]
        public Guid OwnerId {
            get {
                return ownerId;
            }
            set {
                SetPropertyValue("OwnerId", ref ownerId, value);
            }
        }
</xsl:if>
    }
}
</xsl:template>
</xsl:stylesheet>
