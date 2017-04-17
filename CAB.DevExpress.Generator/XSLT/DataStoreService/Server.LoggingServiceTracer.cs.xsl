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

<xsl:template name="Server.LoggingServiceTracer.cs">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Interfaces;
using <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Trace;
using <xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces;
using Microsoft.IdentityModel.Protocols.WSTrust;
using Microsoft.IdentityModel.Claims;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IdentityModel.Claims;
using System.IdentityModel.Tokens;
using System.Linq;
using System.ServiceModel;
using System.Text;
using System.Threading;
using System.ServiceModel.Description;
using System.Configuration;
using System.ServiceModel.Security;
using System.Security.Cryptography.X509Certificates;
using System.Collections.Concurrent;
using System.ServiceModel.Channels;

namespace <xsl:value-of select="$ApplicationName"/>DataStoreService
{
    public class LoggingServiceTracer : IDatabaseTracer
	{
        System.Timers.Timer flushTraceBuffer;

        string tokenLock = "";
        SecurityToken token;

        ConcurrentQueue&lt;LogMessage&gt; logBuffer = new ConcurrentQueue&lt;LogMessage&gt;();

		int _applicationId;
		int _deploymentEnvironmentId;
		int _machineId;
        int _logInterval;

        public LoggingServiceTracer()
        {
            flushTraceBuffer = new System.Timers.Timer();

			int.TryParse(ConfigurationManager.AppSettings.Get("LogApplicationId"), out _applicationId);
			int.TryParse(ConfigurationManager.AppSettings.Get("LogDeploymentEnvironmentId"), out _deploymentEnvironmentId);
			int.TryParse(ConfigurationManager.AppSettings.Get("LogMachineId"), out _machineId);
            int.TryParse(ConfigurationManager.AppSettings.Get("LogInterval"), out _logInterval);

            if (_logInterval &lt; 1000) _logInterval = 1000;

            flushTraceBuffer.Interval = _logInterval;

            flushTraceBuffer.Enabled = true;

            flushTraceBuffer.Elapsed += flushTraceBuffer_Elapsed;

            // Use this to add trace forwarding to the backend. Otherwise only explicite calls to this instance get forwarded.
            DatabaseTracerFactory.SetTracer(this);
        }

        public bool FlushMessage(SecurityToken bootstrapToken, LogMessageRequest request)
        {
            string LoggingServiceEndpoint = ConfigurationManager.AppSettings.Get("LoggingServiceEndpoint");

            using (var serviceFactory = new ChannelFactory&lt;ILoggingService&gt;(LoggingServiceEndpoint))
            {
                try
                {
					string LoggingServiceUser = ConfigurationManager.AppSettings.Get("LoggingServiceUser");
					string LoggingServicePass = ConfigurationManager.AppSettings.Get("LoggingServicePass");

					SetupTokenAuthorization(serviceFactory, LoggingServiceUser, LoggingServicePass);

                    //ILoggingService profileService = serviceFactory.CreateChannel();

                    //// http://southworks.com/blog/2008/12/14/managing-the-lifecycle-of-security-tokens-geneva-sts-wcf/
                    //ChannelFactoryOperations.ConfigureChannelFactory(serviceFactory);

                    serviceFactory.ConfigureChannelFactory();
                    serviceFactory.Credentials.SupportInteractive = false;

                    ILoggingService profileService = serviceFactory.CreateChannel();
                    
                    // Both are not working. An Act As capable STS is requiered.
                    // Also for the logging, a technical account is reasonably good.
                    //ILoggingService profileService = serviceFactory.CreateChannelActingAs(new EndpointAddress("net.tcp://cloud.lollisoft.de:8001/stsactingas"), bootstrapToken);
                    //ILoggingService profileService = serviceFactory.CreateChannelWithIssuedToken(bootstrapToken);

                    profileService.LogMessage(request);

                    serviceFactory.Close();

                    return true;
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

                return false;
            }
        }

        void flushTraceBuffer_Elapsed(object sender, System.Timers.ElapsedEventArgs e)
        {
            LogMessage logMessage;
            LogMessageRequest logMessageRequest = new LogMessageRequest
            {
                ApplicationId = _applicationId,
                DeploymentEnvironmentId = _deploymentEnvironmentId,
                MachineId = _machineId,
                Messages = new List&lt;LogMessage&gt;()
            };

            while (logBuffer.TryDequeue(out logMessage))
            {
                logMessageRequest.Messages.Add(logMessage);
            }

            lock (tokenLock)
            {
                if (logMessageRequest.Messages.Count &gt; 0)
                {
                    if (!FlushMessage(token, logMessageRequest)) 
                    {
                        foreach (var msg in logMessageRequest.Messages) 
                        {
                            logBuffer.Enqueue(msg);
                        }
                    }
                }
            }
        }
		
        IClaimsIdentity GetClaimsIdentity(OperationContext operationContext)
        {
            ServiceSecurityContext securityContext = operationContext.ServiceSecurityContext;

            var identity = operationContext.ServiceSecurityContext.PrimaryIdentity as IClaimsIdentity;
            if (identity == null)
            {
                // If there is more than 1 identity, for example if there is also a certificate then PrimaryIdentity will be null.
                if (securityContext.AuthorizationContext.Properties.ContainsKey("Principal"))
                {
                    var principal = securityContext.AuthorizationContext.Properties["Principal"] as IClaimsPrincipal;
                    if (principal != null)
                    {
                        identity = principal.Identity as IClaimsIdentity;
                    }
                }

                if (identity == null)
                {
                    //throw new InvalidOperationException("PrimaryIdentity identity is not an IClaimsIdentity");
                }
            }

            return identity;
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

        private void SetupTokenAuthorization(ChannelFactory&lt;ILoggingService&gt; serviceFactory, string username = null, string password = null)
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

            if (!string.IsNullOrEmpty(username) &amp;&amp; !string.IsNullOrEmpty(password))
            {
                serviceFactory.Credentials.UserName.UserName = username;
                serviceFactory.Credentials.UserName.Password = password;
            }
        }
		
        public void LogMessage(LogMessage logMessage)
        {
            SecurityToken bootstrapToken = null;

            OperationContext context = OperationContext.Current;

            if (context == null)
                return;

            IClaimsIdentity identity = GetClaimsIdentity(context);
            if (identity != null)
            {
                bootstrapToken = identity.BootstrapToken;
            }

            lock (tokenLock)
            {
                token = bootstrapToken;
            }

            logBuffer.Enqueue(logMessage);
        }

        public void TraceMessage(string message)
        {
            TraceMessage(message, TraceEventType.Verbose);
        }

        public void TraceMessage(string message, TraceEventType eventType)
        {
			string address = "Undefined";
			
            OperationContext context = OperationContext.Current;
            
			if (context != null)
			{
				MessageProperties properties = context.IncomingMessageProperties;
				RemoteEndpointMessageProperty endpoint = properties[RemoteEndpointMessageProperty.Name] as RemoteEndpointMessageProperty;
				address = endpoint.Address;
			}
			
            LogMessage(new LogMessage
            {
				ClientTimestamp = DateTime.Now,
                EventType = eventType,
                Message = message,
                IPAddress = address
            });
        }
    }
}
</xsl:template>
</xsl:stylesheet>