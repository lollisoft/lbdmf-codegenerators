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

<xsl:template name="LoggingServiceTracer.cs">
<xsl:param name="LoggingVendorName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="LastPublishVersion"/>
<xsl:param name="PublisherName"/>
<xsl:param name="SupportUrl"/>
<xsl:param name="ManifestCertificateThumbprint"/>
<xsl:param name="ManifestKeyFile"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/><xsl:param name="USE_XPO"/><xsl:param name="DB_ENGINE"/>using DatabaseLogging.Common.Logging.Interfaces;
using DatabaseLogging.Common.Logging.Trace;
using DatabaseLoggingSecurity;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.ObjectBuilder;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Runtime.InteropServices;
using System.Security;
using System.Security.Cryptography.X509Certificates;
using System.ServiceModel;
using System.ServiceModel.Description;
using System.ServiceModel.Security;
using System.Text;
using <xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.ServiceInterfaces;

namespace ShellCommon
{
    public class LoggingServiceTracer : ILoggingService, IDatabaseTracer
    {
        private readonly WorkItem workItem;

        [InjectionConstructor]
        public LoggingServiceTracer([ServiceDependency] WorkItem workItem)
        {
            this.workItem = workItem;

			// Use this to add trace forwarding to the backend. Otherwise only explicite calls to this instance get forwarded.
            //DatabaseTracerFactory.SetTracer(this);
        }

        protected string convertToUNSecureString(SecureString secstrPassword)
        {
            IntPtr unmanagedString = IntPtr.Zero;
            try
            {
                unmanagedString = Marshal.SecureStringToGlobalAllocUnicode(secstrPassword);
                return Marshal.PtrToStringUni(unmanagedString);
            }
            finally
            {
                Marshal.ZeroFreeGlobalAllocUnicode(unmanagedString);
            }
        }

        protected static X509CertificateValidationMode SetCertificateValidationMode(string X509CertificateValidationMode)
        {
            X509CertificateValidationMode mode = System.ServiceModel.Security.X509CertificateValidationMode.ChainTrust;

            switch (X509CertificateValidationMode)
            {
                case "None":
                    mode = System.ServiceModel.Security.X509CertificateValidationMode.None;
                    break;
                case "PeerTrust":
                    mode = System.ServiceModel.Security.X509CertificateValidationMode.PeerTrust;
                    break;
                case "PeerOrChainTrust":
                    mode = System.ServiceModel.Security.X509CertificateValidationMode.PeerOrChainTrust;
                    break;
                case "ChainTrust":
                    mode = System.ServiceModel.Security.X509CertificateValidationMode.ChainTrust;
                    break;
            }

            return mode;
        }

        private void SetupTokenAuthorization(ChannelFactory&lt;ILoggingService&gt; serviceFactory)
        {
            InMemoryIssuedTokenCache cache = new InMemoryIssuedTokenCache();

            DurableIssuedTokenClientCredentials durableCreds = new DurableIssuedTokenClientCredentials();
            durableCreds.IssuedTokenCache = cache;

            serviceFactory.Endpoint.Behaviors.Remove&lt;ClientCredentials&gt;();
            serviceFactory.Endpoint.Behaviors.Add(durableCreds);

            var credentialBehaviour = serviceFactory.Endpoint.Behaviors.Find&lt;ClientCredentials&gt;();
            string LocalMachine_My_BySubject_ClientCertificate = ConfigurationManager.AppSettings.Get("LocalMachine_My_BySubject_ClientCertificate");
            string LocalMachine_My_BySubject_ServerCertificate = ConfigurationManager.AppSettings.Get("LocalMachine_My_BySubject_ServerCertificate");
            string X509CertificateValidationMode = ConfigurationManager.AppSettings.Get("X509CertificateValidationMode");

            credentialBehaviour.ServiceCertificate.Authentication.CertificateValidationMode = SetCertificateValidationMode(X509CertificateValidationMode);
            if (LocalMachine_My_BySubject_ServerCertificate != null &amp;&amp; LocalMachine_My_BySubject_ServerCertificate != "")
                credentialBehaviour.ServiceCertificate.SetDefaultCertificate(StoreLocation.LocalMachine, StoreName.My, X509FindType.FindBySubjectName, LocalMachine_My_BySubject_ServerCertificate); //"cloud.lollisoft.de");
            if (LocalMachine_My_BySubject_ClientCertificate != null &amp;&amp; LocalMachine_My_BySubject_ClientCertificate != "")
                credentialBehaviour.ClientCertificate.SetCertificate(StoreLocation.LocalMachine, StoreName.My, X509FindType.FindBySubjectName, LocalMachine_My_BySubject_ClientCertificate); //"cloud.lollisoft.de");

            var cred = workItem.Services.Get&lt;ISecureCredentials&gt;(true);

            string password = convertToUNSecureString(cred.Password);

            serviceFactory.Credentials.UserName.UserName = cred.UserName;
            serviceFactory.Credentials.UserName.Password = password;
        }

        public LogMessageReply LogMessage(LogMessageRequest request)
        {
            using (var serviceFactory = new ChannelFactory&lt;ILoggingService&gt;("LoggingServiceEndpoint"))
            {
                try
                {
                    SetupTokenAuthorization(serviceFactory);

                    ILoggingService profileService = serviceFactory.CreateChannel();

                    var cred = workItem.Services.Get&lt;ISecureCredentials&gt;(true);

                    var reply = profileService.LogMessage(new LogMessageRequest
                    {
                        ApplicationId = request.ApplicationId,
                        DeploymentEnvironmentId = request.DeploymentEnvironmentId,
                        MachineId = request.MachineId,
                        Message = request.Message
                    });

                    serviceFactory.Close();

                    return reply;
                }
                catch (Exception e)
                {
                    //TODO: Caller must validate result. Here should only be some logs.
                    //XtraMessageBox.Show("Change password failed: " + e.Message, "Error");
                }
                finally
                {
                    // SOA with .NET &amp; Windows Azure - ISBN 0-13-158231-3, page 817
                    // Close may also throw, thus finally cleanup with Abort.
                    if (serviceFactory.State != CommunicationState.Closed)
                    {
                        serviceFactory.Abort();
                    }
                }

                return null;
            }
        }

        public void TraceMessage(string message)
        {
            LogMessageReply reply = LogMessage(new LogMessageRequest 
            {
                ApplicationId = 1,
                DeploymentEnvironmentId = 1,
                MachineId = 1,
                Message = message
            });

            if (reply == null) 
            {
                System.Diagnostics.TraceSource traceFailureTracer = new System.Diagnostics.TraceSource("TraceFailureTracer");

                traceFailureTracer.TraceEvent(System.Diagnostics.TraceEventType.Error, 1, "Failed to contact logging service. Message: " + message);
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>