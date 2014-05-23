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

<xsl:template name="Service.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using DevExpress.Xpo.DB;
using DevExpress.Xpo.Metadata;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.ServiceModel;
using System.ServiceProcess;
using System.Text;

namespace <xsl:value-of select="$ApplicationName"/>DataStoreService
{
    public partial class <xsl:value-of select="$ApplicationName"/>Service : System.ServiceProcess.ServiceBase
    {
        ServiceHost serviceHost;
        <xsl:value-of select="$ApplicationName"/>DataStore dataStore;
        static IDataStore dataStoreSqLite;

        public <xsl:value-of select="$ApplicationName"/>Service()
        {
            InitializeComponent();
        }

        protected static bool CreateDataStore(out bool forceCreateSchema)
        {
            forceCreateSchema = false;
            try
            {
                if (!Directory.Exists(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService"))
                {
                    Directory.CreateDirectory(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService");
					forceCreateSchema = true;
                }				
			
                dataStoreSqLite = DevExpress.Xpo.XpoDefault.GetConnectionProvider(

				//TODO: Fix Database file name.
                DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(@"C:\<xsl:value-of select="$ApplicationName"/>DataStoreService", @"<xsl:value-of select="$ApplicationName"/>.db3")),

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
            Trace.WriteLine("Service is starting ...");
			bool forceCreateSchema = false;
            if (!CreateDataStore(out forceCreateSchema))
            {
                Trace.WriteLine("Service could not get started.");
                throw new InvalidOperationException("Failed to open datastore");
            }

            try
            {
                string IncludeExceptionDetailInFaults = ConfigurationManager.AppSettings.Get("IncludeExceptionDetailInFaults");
                string security_mode = ConfigurationManager.AppSettings.Get("DataStoreSecurityMode");
				
				if (security_mode == "Brokered_Auth") 
				{
					serviceHost = new ServiceHost(typeof(<xsl:value-of select="$ApplicationName"/>DataStore));
					
					if (IncludeExceptionDetailInFaults != null &amp;&amp; IncludeExceptionDetailInFaults.ToUpper() == "TRUE")
					{
						ServiceBehaviorAttribute sba = serviceHost.Description.Behaviors.Find&lt;ServiceBehaviorAttribute&gt;();
						sba.IncludeExceptionDetailInFaults = true;
					}
					
					serviceHost.Open();
					
					return;
				}

				string host = ConfigurationManager.AppSettings.Get("DataStoreHost");
                string port = ConfigurationManager.AppSettings.Get("DataStorePort");

                string CertLoc = ConfigurationManager.AppSettings.Get("CertLoc");
                string CertGroup = ConfigurationManager.AppSettings.Get("CertGroup");
                string Fingerprint = ConfigurationManager.AppSettings.Get("Fingerprint").Replace(" ", "");


                string auxPath = "net.tcp://" + host + ":" + port + "/<xsl:value-of select="$ApplicationName"/>Service";

                dataStore = new <xsl:value-of select="$ApplicationName"/>DataStore(dataStoreSqLite);
				
				if (forceCreateSchema) {
<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>

<xsl:if test="position()=1">
					XPDictionary dict = new ReflectionDictionary();
					DBTable[] tables = dict.GetDataStoreSchema(typeof(<xsl:value-of select="$ApplicationName"/>Common.XPO.<xsl:value-of select="$TableName"/>).Assembly); //get all persistent classes from the assembly
					dataStore.UpdateSchema(false, tables);
</xsl:if>

</xsl:for-each>
				}

				
                serviceHost = new ServiceHost(dataStore);

                if (IncludeExceptionDetailInFaults != null &amp;&amp; IncludeExceptionDetailInFaults.ToUpper() == "TRUE")
                {
                    ServiceBehaviorAttribute sba = serviceHost.Description.Behaviors.Find&lt;ServiceBehaviorAttribute&gt;();
                    sba.IncludeExceptionDetailInFaults = true;
                }

                NetTcpBinding binding;

                switch (security_mode)
                {
                    case "Transport":
                        binding = new NetTcpBinding(SecurityMode.Transport);
                        binding.Security.Transport.ProtectionLevel = System.Net.Security.ProtectionLevel.EncryptAndSign;
                        binding.Security.Transport.ClientCredentialType = TcpClientCredentialType.None;

                        binding.MaxReceivedMessageSize = Int32.MaxValue;
                        binding.ReaderQuotas.MaxArrayLength = Int32.MaxValue;
                        binding.ReaderQuotas.MaxDepth = Int32.MaxValue;
                        binding.ReaderQuotas.MaxBytesPerRead = Int32.MaxValue;
                        binding.ReaderQuotas.MaxStringContentLength = Int32.MaxValue;

                        StoreLocation sloc = StoreLocation.LocalMachine;
                        StoreName sname = StoreName.My;

                        switch (CertLoc)
                        {
                            case "LocalComputer":
                                sloc = StoreLocation.LocalMachine;
                                break;
                        }
                        switch (CertGroup)
                        {
                            case "My":
                                sname = StoreName.My;
                                break;
                            case "Root":
                                sname = StoreName.Root;
                                break;
                        }

                        serviceHost.Credentials.ServiceCertificate.SetCertificate(sloc, sname, X509FindType.FindByThumbprint, Fingerprint);
                        serviceHost.Credentials.ClientCertificate.Authentication.CertificateValidationMode = System.ServiceModel.Security.X509CertificateValidationMode.PeerTrust;



                        break;
                    case "None":
                        binding = new NetTcpBinding(SecurityMode.None);
                        break;
                    case "Message":
                        binding = new NetTcpBinding(SecurityMode.Message);
                        binding.Security.Transport.ProtectionLevel = System.Net.Security.ProtectionLevel.EncryptAndSign;
                        binding.Security.Message.ClientCredentialType = MessageCredentialType.None;
                        break;
                    default:
                        binding = new NetTcpBinding();
                        break;
                }

                binding.MaxReceivedMessageSize = Int32.MaxValue;
                serviceHost.AddServiceEndpoint(typeof(IDataStoreService), binding, auxPath);
                serviceHost.Open();
            }
            catch (Exception e)
            {
                Trace.WriteLine("Staring service failed: " + e.Message);
            }
        }

        protected override void OnStop()
        {
            if (serviceHost == null)
                return;
            if (serviceHost.State != CommunicationState.Opened)
                return;
            serviceHost.Close();
            serviceHost = null;
        }
    }
}
</xsl:template>
</xsl:stylesheet>