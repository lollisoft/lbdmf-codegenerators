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

<xsl:template name="StsHostStsService.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using StsService;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.ServiceModel;
using System.ServiceProcess;
using System.Text;

namespace StsServiceHost
{
    public partial class StsService : ServiceBase
    {
        ServiceHost userProfileServiceHost;
        ServiceHost serviceHost;
        public StsService()
        {
            InitializeComponent();
        }


        protected static bool CreateDataStore(out bool forceCreateSchema)
        {
            forceCreateSchema = false;
            try
            {
                if (!Directory.Exists(@"C:\lbDMFManagerStsStore"))
                {
                    Directory.CreateDirectory(@"C:\lbDMFManagerStsStore");
                    forceCreateSchema = true;
                }

                DevExpress.Xpo.XpoDefault.DataLayer = DevExpress.Xpo.XpoDefault.GetDataLayer(

                //TODO: Fix Database file name.
                DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(@"C:\lbDMFManagerStsStore", @"lbDMFManagerStsStore.db3")),

                DevExpress.Xpo.DB.AutoCreateOption.DatabaseAndSchema);
            }
            catch (Exception e)
            {
                Trace.WriteLine("GetConnectionProvider could not get created: " + e.Message);
                return false;
            }

            return true;
        }

        protected override void OnStart(string[] args)
        {
            bool forceCreateSchema = false;
            if (!CreateDataStore(out forceCreateSchema))
            {
                Trace.WriteLine("Service could not get started.");
                throw new InvalidOperationException("Failed to open datastore");
            }

            if (forceCreateSchema)
            {

            }

            serviceHost = new ServiceHost(typeof(SecurityTokenService));
            serviceHost.Open();

            userProfileServiceHost = new ServiceHost(typeof(UserProfileService));
            userProfileServiceHost.Open();
		}

        protected override void OnStop()
        {
            if (serviceHost != null)
                serviceHost.Close();
				
            if (userProfileServiceHost != null)
                userProfileServiceHost.Close();
        }
    }
}
</xsl:template>
</xsl:stylesheet>