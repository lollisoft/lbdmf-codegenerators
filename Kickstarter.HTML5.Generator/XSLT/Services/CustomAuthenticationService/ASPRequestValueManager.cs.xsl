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

<xsl:template name="ASPRequestValueManager.cs"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using DevExpress.Persistent.Base;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ODataDemoServiceBase {
    public class ASPRequestValueManager&lt;ValueType&gt; : IValueManager&lt;ValueType&gt; {
        private string requestEntryName;
        public ASPRequestValueManager()
        {
            requestEntryName = Guid.NewGuid().ToString();
        }
        public ASPRequestValueManager(string key)
        {
            requestEntryName = Guid.NewGuid().ToString();
        }
        public ValueType Value
        {
            get {
                if(CanManageValue)
                    return (ValueType)HttpContext.Current.Items[requestEntryName];
                else
                    return default(ValueType);
            }
            set {
                HttpContext.Current.Items[requestEntryName] = value;
            }
        }
        public bool CanManageValue {
            get {
                if(HttpContext.Current == null)
                    return false;
                if(HttpContext.Current.Request == null)
                    return false;
                return true;
            }
        }
        public void Clear() {
            Value = default(ValueType);
        }
        private HttpRequest Request {
            get {
                if(HttpContext.Current == null) {
                    throw new InvalidOperationException("HttpContext.Current is null");
                }
                if(HttpContext.Current.Request == null)
                    throw new InvalidOperationException("HttpContext.Current.Request is null");
                return HttpContext.Current.Request;
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>
