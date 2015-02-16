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

<xsl:template name="NHibernateWrapper.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using <xsl:value-of select="$ApplicationName"/>.Common;
using NHibernate;
using NHibernate.Cfg;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace <xsl:value-of select="$ApplicationName"/>.Common
{
<xsl:variable name="TableName">
<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:if test="position()=1">
<xsl:value-of select="@name"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
    public static class NHibernateWrapper
    {
        static Configuration _cfg = null;

        private static ISessionFactory _sessionFactory;

        public static void Configure()
        {
            //here we read the configuration from the application's
            // config file. See the &lt;hibernate-configuration &gt; section in app.config.
            _cfg = new Configuration();
            _cfg.Configure();
            _cfg.AddAssembly(typeof(<xsl:value-of select="$TableName"/>).Assembly);
            _sessionFactory = _cfg.BuildSessionFactory();
        }

        public static ISessionFactory GetSessionFactory()
        {
            if (_sessionFactory == null)
                Configure();
            return _sessionFactory;
        }
    }
}
</xsl:template>
</xsl:stylesheet>