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

<xsl:template name="DataStoreFactory.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using DevExpress.Xpo.DB;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text;

namespace <xsl:value-of select="$ApplicationName"/>Common
{
    public static class DataStoreFactory
    {
        static bool forceCreateSchema;

        public static bool ForceCreateSchema
        {
            get
            {
                return DataStoreFactory.forceCreateSchema;
            }
            set
            {
                DataStoreFactory.forceCreateSchema = value;
            }
        }

        public static IDataStore CreateDataStore()
        {
            IDataStore dataStoreSqLite;
            forceCreateSchema = false;
            try
            {
                if (!Directory.Exists(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService"))
                {
                    Directory.CreateDirectory(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService");
                    forceCreateSchema = true;
                }

<xsl:if test="$USE_XPO='yes'">
                dataStoreSqLite = DevExpress.Xpo.XpoDefault.GetConnectionProvider(
<xsl:if test="$DB_ENGINE='postgresql'">
				//TODO: Define your host!
				DevExpress.Xpo.DB.PostgreSqlConnectionProvider.GetConnectionString("vmhost.behrens.de", "dba", "trainres", "<xsl:value-of select="$ApplicationName"/>"),
</xsl:if>
<xsl:if test="$DB_ENGINE='access'">
				// Local userprofile based location.
				DevExpress.Xpo.DB.AccessConnectionProvider.GetConnectionString(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), @".\<xsl:value-of select="$ApplicationName"/>.mdb")),
</xsl:if>
<xsl:if test="$DB_ENGINE='sqlite'">
<xsl:if test="$ApplicationName='lbDMFManager'">
				// Development machine based location.
                DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(@"C:\lbDMF", @"lbDMF.db3")),
</xsl:if>
<xsl:if test="$ApplicationName!='lbDMFManager'">
				// Local userprofile based location.
				//DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), @".\<xsl:value-of select="$ApplicationName"/>.db3")),
				// Server based location.
                DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService", @"<xsl:value-of select="$ApplicationName"/>.db3")),
</xsl:if>
</xsl:if>

                DevExpress.Xpo.DB.AutoCreateOption.DatabaseAndSchema);
</xsl:if>
            }
            catch (Exception e)
            {
                Trace.WriteLine("GetConnectionProvider could not get created: " + e.Message);
                throw;
            }

            return dataStoreSqLite;
        }
    }
}
</xsl:template>
</xsl:stylesheet>