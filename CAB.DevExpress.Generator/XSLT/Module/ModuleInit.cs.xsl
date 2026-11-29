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

<xsl:template name="ModuleInit.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="USE_XPO"/>
<!-- Auth pattern to be implemented -->
<xsl:param name="SUPPORT_BROKERED_AUTH"/>

<!-- WCF Based communication to a server -->
<xsl:param name="USE_DATASTORECLIENT"/>
<xsl:param name="DATASTORECLIENT_BINDING"/>
<xsl:param name="DATASTORECLIENT_SECURITY_MODE"/>
<xsl:param name="DB_ENGINE"/>
//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

using System;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using DevExpress.XtraEditors;
using DevExpress.XtraBars;
using DevExpress.XtraBars.Ribbon;
using <xsl:value-of select="$ApplicationName"/>Module.Properties;
using System.Drawing;
using System.IO;
using Microsoft.Practices.CompositeUI.Commands;
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
using Microsoft.Practices.EnterpriseLibrary.Security;
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
//using Microsoft.Practices.EnterpriseLibrary.Security;
</xsl:if>					
using System.Security.Principal;
using System.Threading;
using System.Configuration;
using System.ServiceModel;
using System.ServiceModel.Channels;
using System.ServiceModel.Security;
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
using System.Security.Cryptography.X509Certificates;
using <xsl:value-of select="$ApplicationName"/>Security;
using System.Security;
using System.Runtime.InteropServices;
using System.ServiceModel.Description;
using System.Collections.Generic;
using Microsoft.Practices.CompositeUI.Services;
</xsl:if>					
//TODO: Performance measurement at the right place?
<xsl:if test="$USE_DATASTORECLIENT!='yes'">
using <xsl:value-of select="$ApplicationName"/>Common;
using <xsl:value-of select="$ApplicationName"/>Security;
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
using System.Security;
using System.Runtime.InteropServices;
</xsl:if>					
using ShellCommon;

using System.Net;
using System.Net.Sockets;

namespace <xsl:value-of select="$ApplicationName"/>Module
{
	// This is the initialization class for the Module. Any classes in the assembly that
	// derive from Microsoft.Practices.CompositeUI.ModuleInit will automatically
	// be created and called for initialization.

	public class <xsl:value-of select="$ApplicationName"/>ModuleInit : ModuleInit
	{
<xsl:if test="$USE_DATASTORECLIENT='yes'">
        IAuthorizationProvider authorizationProvider = null;
</xsl:if>					
<xsl:if test="$USE_DATASTORECLIENT!='yes'">
        //IAuthorizationProvider authorizationProvider = null;
</xsl:if>					
        IPrincipal principal = null;

		protected static bool _DALInitialized = false;
		
		protected static Binding CreateBinding(string security_mode)
        {
            Binding _binding;

            switch (security_mode)
            {
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
                case "Brokered_Auth":
                    CustomBinding bindingBA = new CustomBinding("UsernameBinding"); // Use the configuration
                    _binding = bindingBA;
                    break;
</xsl:if>					
                case "Transport":
                    NetTcpBinding bindingT = new NetTcpBinding(SecurityMode.Transport);
                    bindingT.Security.Transport.ProtectionLevel = System.Net.Security.ProtectionLevel.EncryptAndSign;
                    bindingT.Security.Transport.ClientCredentialType = TcpClientCredentialType.None;

                    bindingT.MaxReceivedMessageSize = Int32.MaxValue;
                    bindingT.ReaderQuotas.MaxArrayLength = Int32.MaxValue;
                    bindingT.ReaderQuotas.MaxDepth = Int32.MaxValue;
                    bindingT.ReaderQuotas.MaxBytesPerRead = Int32.MaxValue;
                    bindingT.ReaderQuotas.MaxStringContentLength = Int32.MaxValue;
                    _binding = bindingT;

                    break;
                case "Message":
                    NetTcpBinding bindingM = new NetTcpBinding(SecurityMode.Message);
                    bindingM.Security.Transport.ProtectionLevel = System.Net.Security.ProtectionLevel.EncryptAndSign;
                    bindingM.Security.Message.ClientCredentialType = MessageCredentialType.None;
                    _binding = bindingM;
                    break;
                case "None":
                    NetTcpBinding bindingN = new NetTcpBinding(SecurityMode.None);
                    _binding = bindingN;

                    break;
                default:
                    NetTcpBinding bindingD = new NetTcpBinding();
                    _binding = bindingD;
                    break;
            }
            
            return _binding;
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

        public static DateTime GetNetworkTime()
        {
            const string ntpServer = "pool.ntp.org";
            var ntpData = new byte[48];
            ntpData[0] = 0x1B; //LeapIndicator = 0 (no warning), VersionNum = 3 (IPv4 only), Mode = 3 (Client Mode)

            var addresses = Dns.GetHostEntry(ntpServer).AddressList;

            foreach (var address in addresses) 
            {
                try
                {
                    var ipEndPoint = new IPEndPoint(address, 123);
                    var socket = new Socket(AddressFamily.InterNetwork, SocketType.Dgram, ProtocolType.Udp);

                    socket.ReceiveTimeout = 3000;
                    socket.Connect(ipEndPoint);
                    socket.Send(ntpData);
                    socket.Receive(ntpData);
                    socket.Close();

                    ulong intPart = (ulong)ntpData[40] &lt;&lt; 24 | (ulong)ntpData[41] &lt;&lt; 16 | (ulong)ntpData[42] &lt;&lt; 8 | (ulong)ntpData[43];
                    ulong fractPart = (ulong)ntpData[44] &lt;&lt; 24 | (ulong)ntpData[45] &lt;&lt; 16 | (ulong)ntpData[46] &lt;&lt; 8 | (ulong)ntpData[47];

                    var milliseconds = (intPart * 1000) + ((fractPart * 1000) / 0x100000000L);
                    var networkDateTime = (new DateTime(1900, 1, 1)).AddMilliseconds((long)milliseconds);

                    return networkDateTime;
                }
                catch (Exception e) 
                {
                }
            }

            throw new InvalidDataException("Can't get network time from any server.");
        }
        private bool CheckTimeDiff()
        {
            try
            {
                DateTime serverTime = GetNetworkTime().ToLocalTime();
                DateTime clientTime = DateTime.Now;
                double totalMinutes = (clientTime - serverTime).TotalMinutes;
                return Math.Abs(totalMinutes) > 5.0;
            }
            catch (Exception e) 
            {
                return false;
            }
        }

        public bool InitDAL(string user, SecureString pass)
        {
			if (_DALInitialized)
				return true;
							
			try 
			{
<xsl:if test="$USE_DATASTORECLIENT='yes'">
                string host = ConfigurationManager.AppSettings.Get("DataStoreHost");
                string port = ConfigurationManager.AppSettings.Get("DataStorePort");
                string security_mode = ConfigurationManager.AppSettings.Get("DataStoreSecurityMode");
                string X509CertificateValidationMode = ConfigurationManager.AppSettings.Get("X509CertificateValidationMode");
                string LocalMachine_My_BySubject_ClientCertificate = ConfigurationManager.AppSettings.Get("LocalMachine_My_BySubject_ClientCertificate");
                string LocalMachine_My_BySubject_ServerCertificate = ConfigurationManager.AppSettings.Get("LocalMachine_My_BySubject_ServerCertificate");
                string DnsIdentity = ConfigurationManager.AppSettings.Get("DnsIdentity");

                string auxPath = "net.tcp://" + host + ":" + port + "/<xsl:value-of select="$ApplicationName"/>Service";

				// Security mode tells also when to use brokered auth, if supported.
				
                Binding binding = CreateBinding(security_mode);

                EndpointAddress addr;

                if (DnsIdentity != null &amp;&amp; DnsIdentity != "")
                {
                    addr = new EndpointAddress(new Uri(auxPath), EndpointIdentity.CreateDnsIdentity(DnsIdentity));
                }
                else
                {
                    addr = new EndpointAddress(new Uri(auxPath));
                }

                DevExpress.Xpo.DB.DataStoreClient dataLayer;

                // Auth with STS
                if (security_mode == "Brokered_Auth")
                {
                    dataLayer = new DevExpress.Xpo.DB.DataStoreClient("<xsl:value-of select="$ApplicationName"/>Endpoint");
                }
                else
                {
                    dataLayer = new DevExpress.Xpo.DB.DataStoreClient(binding, addr);
                }

				string password = convertToUNSecureString(pass);

                InMemoryIssuedTokenCache cache = new InMemoryIssuedTokenCache();

                dataLayer.ClientCredentials.ServiceCertificate.Authentication.CertificateValidationMode = SetCertificateValidationMode(X509CertificateValidationMode);
				
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
                // Auth with STS
				if (security_mode == "Brokered_Auth") {
					
					DurableIssuedTokenClientCredentials durableCreds = new DurableIssuedTokenClientCredentials();
                    durableCreds.IssuedTokenCache = cache;

                    dataLayer.ChannelFactory.Endpoint.Behaviors.Remove&lt;ClientCredentials&gt;();
                    dataLayer.ChannelFactory.Endpoint.Behaviors.Add(durableCreds);

                    dataLayer.ClientCredentials.ServiceCertificate.Authentication.CertificateValidationMode = SetCertificateValidationMode(X509CertificateValidationMode);
                    if (LocalMachine_My_BySubject_ServerCertificate != null &amp;&amp; LocalMachine_My_BySubject_ServerCertificate != "")
                        dataLayer.ClientCredentials.ServiceCertificate.SetDefaultCertificate(StoreLocation.LocalMachine, StoreName.My, X509FindType.FindBySubjectName, LocalMachine_My_BySubject_ServerCertificate); //"cloud.lollisoft.de");
                    if (LocalMachine_My_BySubject_ClientCertificate != null &amp;&amp; LocalMachine_My_BySubject_ClientCertificate != "")
                        dataLayer.ClientCredentials.ClientCertificate.SetCertificate(StoreLocation.LocalMachine, StoreName.My, X509FindType.FindBySubjectName, LocalMachine_My_BySubject_ClientCertificate); //"cloud.lollisoft.de");

					dataLayer.ChannelFactory.Credentials.UserName.UserName = user;
					dataLayer.ChannelFactory.Credentials.UserName.Password = password;
				}
</xsl:if>					

				// Performance measurement
				string measurement = ConfigurationManager.AppSettings.Get("EnablePerformanceMeasurement");
				if (measurement != null &amp;&amp; measurement.ToUpper() == "TRUE") dataLayer.Endpoint.Behaviors.Add(new MessagePerformanceMonitoring());

                DevExpress.Xpo.SimpleDataLayer dtLayer = new DevExpress.Xpo.SimpleDataLayer(dataLayer);
                DevExpress.Xpo.XpoDefault.DataLayer = dtLayer;
				
				if (security_mode == "Brokered_Auth")
                {
                    try
                    {
						// Make a server roundtrip to test login credentials are working.
						// This enables a retry without using specific select statements.
                        DevExpress.Xpo.UnitOfWork uow = new DevExpress.Xpo.UnitOfWork();

                        uow.ExplicitBeginTransaction();
                        uow.ExplicitRollbackTransaction();

                        password = "";
					}
                    catch (MessageSecurityException secex)
                    {
                        if (secex.InnerException != null)
                        {
                            if (CheckTimeDiff()) 
                            {
                                XtraMessageBox.Show("Please check your local time. It may be not in sync with the server. This probably causes the following error:\n\n" + secex.InnerException.Message, "Error");
                                return false;
                            }
                            XtraMessageBox.Show("Something went wrong while connecting to the database '<xsl:value-of select="$ApplicationName"/>': " + secex.InnerException.Message, "Error");
                            return false;
                        }
                    }
                }
</xsl:if>			
<xsl:if test="$USE_DATASTORECLIENT!='yes'">
			
<xsl:if test="$USE_XPO='yes'">
                DevExpress.Xpo.XpoDefault.DataLayer = new DevExpress.Xpo.SimpleDataLayer(DataStoreFactory.CreateDataStore());
</xsl:if>

<xsl:if test="$USE_XPO='no'">
				//TODO: Implement your datastore
</xsl:if>

</xsl:if>			
			}
			catch (Exception e)
			{
				XtraMessageBox.Show("Something went wrong while connecting to the database '<xsl:value-of select="$ApplicationName"/>': " + e.Message, "Error");
				return false;
			}
			
			_DALInitialized = true;
			return true;
        }

		private readonly WorkItem workItem;
		
		[InjectionConstructor]
		public <xsl:value-of select="$ApplicationName"/>ModuleInit([ServiceDependency] WorkItem workItem)
		{
			this.workItem = workItem;
			
			ISecureCredentials cred = workItem.Services.Get&lt;ISecureCredentials&gt;(true);

            int retry = 3;

            while (!InitDAL(cred.UserName, cred.Password))
            {
                if (retry == 0)
                {
                    return;
                }

                retry--;
				
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
                IAuthenticationService login = workItem.Services.Get&lt;IAuthenticationService&gt;(true);
                login.Authenticate();
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
                //TODO: Check if this is only needed for brokered auth or not
				//IAuthenticationService login = workItem.Services.Get&lt;IAuthenticationService&gt;(true);
                //login.Authenticate();
</xsl:if>					
            }

            if (retry == 0 &amp;&amp; !InitDAL(cred.UserName, cred.Password))

            try
            {
                // Create a principal to use for new threads.
                IIdentity identity = new GenericIdentity(cred.UserName);
                IPrincipal principal = new GenericPrincipal(identity, null);
                AppDomain.CurrentDomain.SetThreadPrincipal(principal);
                Thread.CurrentPrincipal = principal;

<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
                authorizationProvider = AuthorizationFactory.GetAuthorizationProvider("Custom Authorization Provider");
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
                //TODO: Check if this is only needed for brokered auth or not
                //authorizationProvider = AuthorizationFactory.GetAuthorizationProvider("Custom Authorization Provider");
</xsl:if>					
            }
            catch (Exception e)
            {

            }
            finally
            {
                principal = new GenericPrincipal(Thread.CurrentPrincipal.Identity, new string[] { "Manager" });
            }
		}

		private BarButtonItem editMenuItemSave;
        private BarButtonItem editMenuItemNew;
        private BarButtonItem editMenuItemDelete;
        private BarButtonItem editMenuItemFirst;
        private BarButtonItem editMenuItemPrevious;
        private BarButtonItem editMenuItemNext;
        private BarButtonItem editMenuItemLast;

        private BarButtonItem editMenuItemSimpleMode;
        private BarButtonItem editMenuItemDesignableMode;
        private BarButtonItem editMenuItemGenericDataLayoutMode;
        private BarButtonItem editMenuItemGridMode;
        private BarButtonItem editMenuItemRefreshReportList;
		
        private BarButtonItem editMenuItemChangePassword;

		// Create report
        private BarSubItem editMenuItemCreateReport;

		// Preview report
        private BarSubItem editMenuItemPreviewReport;
		
        private string <xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup;

<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
		private BarButtonItem createReport<xsl:value-of select="$FormularName"/>;
</xsl:for-each>

		
		public override void Load()
		{
			AddCustomerMenuItem();

            AddModuleRibbonPage();

			//Retrieve well known workspaces
			IWorkspace navbarWorkspace = workItem.Workspaces[WorkspaceNames.ShellNavBarWorkspace];
			IWorkspace contentWorkspace = workItem.Workspaces[WorkspaceNames.ShellContentWorkspace];

            <xsl:value-of select="$ApplicationName"/>WorkItem <xsl:value-of select="$ApplicationName"/>WorkItem = workItem.WorkItems.AddNew&lt;<xsl:value-of select="$ApplicationName"/>WorkItem&gt;();
            <xsl:value-of select="$ApplicationName"/>WorkItem.Show(navbarWorkspace, contentWorkspace);

			IWorkspace dockWorkspace = workItem.Workspaces[WorkspaceNames.DockManagerWorkspace];
			<xsl:value-of select="$ApplicationName"/>WorkItem.Show(dockWorkspace);
		}
		
        private void AddModuleRibbonPage()
        {
            //RibbonPage ribbonPage = new RibbonPage(ExtensionSiteNames.RibbonLookAndFeel);
            string <xsl:value-of select="$ApplicationName"/>Ribbon = "<xsl:value-of select="$ApplicationName"/>";
            string <xsl:value-of select="$ApplicationName"/>RibbonGroup = "<xsl:value-of select="$ApplicationName"/> Group";
            string <xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup = "<xsl:value-of select="$ApplicationName"/> CRUD Group";
            string <xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup = "<xsl:value-of select="$ApplicationName"/> Window Group";
            <xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup = "<xsl:value-of select="$ApplicationName"/> Report Group";

            try
            {
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>

<xsl:variable name="RibbonPageName"><xsl:call-template name="GetRibbonPageName"><xsl:with-param name="FormularID"><xsl:value-of select="$FormularID"/></xsl:with-param></xsl:call-template></xsl:variable>
<xsl:variable name="RibbonGroupName"><xsl:call-template name="GetRibbonGroupName"><xsl:with-param name="FormularID"><xsl:value-of select="$FormularID"/></xsl:with-param></xsl:call-template></xsl:variable>

                //<xsl:value-of select="$FormularName"/>
                const string <xsl:value-of select="$FormularName"/> = "<xsl:value-of select="@menuname"/>";
				var btn<xsl:value-of select="$FormularName"/> = new BarButtonItem
				{
					Caption = <xsl:value-of select="$FormularName"/>,
					Hint = "<xsl:value-of select="@menuhilfe"/>",
					Glyph = Resources.<xsl:value-of select="$FormularName"/>,
					LargeGlyph = Resources.<xsl:value-of select="$FormularName"/>,
					//ItemShortcut = new BarShortcut(Keys.Control | Keys.A)
				};

<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
				//TODO: Check if non brokered auth also needs auth and when
				createCommandButton(<xsl:value-of select="$ApplicationName"/>RibbonGroup, <xsl:value-of select="$FormularName"/>, btn<xsl:value-of select="$FormularName"/>, "<xsl:value-of select="$RibbonPageName"/>", "<xsl:value-of select="$RibbonGroupName"/>");
</xsl:if>

<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
                if (authorizationProvider != null &amp;&amp; authorizationProvider.Authorize(principal, <xsl:value-of select="$FormularName"/>)) 
                {
					createCommandButton(<xsl:value-of select="$ApplicationName"/>RibbonGroup, <xsl:value-of select="$FormularName"/>, btn<xsl:value-of select="$FormularName"/>, "<xsl:value-of select="$RibbonPageName"/>", "<xsl:value-of select="$RibbonGroupName"/>");
				} else 
				{
					// Fallback bis es geht
					if (authorizationProvider == null) 
					{
						createCommandButton(<xsl:value-of select="$ApplicationName"/>RibbonGroup, <xsl:value-of select="$FormularName"/>, btn<xsl:value-of select="$FormularName"/>, "<xsl:value-of select="$RibbonPageName"/>", "<xsl:value-of select="$RibbonGroupName"/>");
					}
				}
</xsl:if>
</xsl:for-each>

            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "Save", Resources.CommitRow, ref editMenuItemSave, "Home", "File");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "Delete", Resources.DeleteRow, ref editMenuItemDelete, "Home", "File");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "New", Resources.NewRow, ref editMenuItemNew, "Home", "File");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "First", Resources.FirstRow, ref editMenuItemFirst, "Home", "Navigation");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "Previous", Resources.PreviousRow, ref editMenuItemPrevious, "Home", "Navigation");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "Next", Resources.NextRow, ref editMenuItemNext, "Home", "Navigation");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDGroup, "Last", Resources.LastRow, ref editMenuItemLast, "Home", "Navigation");

            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, "ViewGrid", Resources.ViewGrid, ref editMenuItemGridMode, "Settings", "View");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, "ViewFixedForm", Resources.ViewFixedForm, ref editMenuItemSimpleMode, "Settings", "View");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, "ViewDesignableForm", Resources.ViewDesignableForm, ref editMenuItemDesignableMode, "Settings", "View");
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, "ViewGenericDataLayoutForm", Resources.ViewDesignableForm, ref editMenuItemGenericDataLayoutMode, "Settings", "View");
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, CommandNames.ChangePassword, Resources.Edit32, ref editMenuItemChangePassword, "Settings", "Usersettings");
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
			//TODO: Check if this is only needed for broketed auth
            //CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDWindowGroup, CommandNames.ChangePassword, Resources.Edit32, ref editMenuItemChangePassword, "Settings", "Usersettings");
</xsl:if>					

            CreateBarMenuItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup, "Create report", Resources.ViewGrid, ref editMenuItemCreateReport, "Home", "Reports");

            CreateBarMenuItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup, "Preview report", Resources.ViewGrid, ref editMenuItemPreviewReport, "Home", "Reports");

            CreateBarButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup, "Refresh report menu", Resources.ViewDesignableForm, ref editMenuItemRefreshReportList, "Home", "Reports");
			
			
			
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
                //<xsl:value-of select="$FormularName"/>
                const string txtcreateReport<xsl:value-of select="$FormularName"/> = "For <xsl:value-of select="$FormularName"/>";
                var createReport<xsl:value-of select="$FormularName"/> = new BarButtonItem
                {
                    Caption = txtcreateReport<xsl:value-of select="$FormularName"/>,
                    Hint = "Report erstellen fuer <xsl:value-of select="$FormularName"/>",
                    Glyph = Resources.<xsl:value-of select="$FormularName"/>,
                    LargeGlyph = Resources.<xsl:value-of select="$FormularName"/>,
                    //ItemShortcut = new BarShortcut(Keys.Control | Keys.A)
                };
				editMenuItemCreateReport.AddItem(createReport<xsl:value-of select="$FormularName"/>);
				createBarSubButtonItem(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup, "Create Report For <xsl:value-of select="$FormularName"/>", createReport<xsl:value-of select="$FormularName"/>);
</xsl:for-each>
				LoadReportMenu(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup);
            }
            catch (Exception e)
            {
                XtraMessageBox.Show("Failed to init module ribbon page: " + e.Message, "Error");
            }
        }

        [CommandHandler("Refresh report menu")]
        public void OnPreviewReport(object sender, EventArgs e)
        {
			LoadReportMenu(<xsl:value-of select="$ApplicationName"/>RibbonCRUDReportGroup);
		}
		
        Image MapToolBarImage(string name)
        {
            switch (name)
            {
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
                case "<xsl:value-of select="$FormularName"/>":
                    return Resources.<xsl:value-of select="$FormularName"/>;
                    break;
</xsl:for-each>            
			}
            return null;
        }
		
		private void LoadReportMenu(string ribbongroup)
		{
            editMenuItemPreviewReport.ClearLinks();
            string path = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), "<xsl:value-of select="$ApplicationName"/>");
			
            if (!Directory.Exists(path))
                Directory.CreateDirectory(path);

			foreach(string f in Directory.GetFiles(path, "*.repx"))
			{
				FileInfo fi = new FileInfo(f);
                string txtcreateReport = "For " + fi.Name.Replace(fi.Extension, "");
                var createReport = new BarButtonItem
                {
                    Caption = txtcreateReport,
                    Hint = "Report erstellen fuer " + f,
                    Glyph = MapToolBarImage(fi.Name.Replace(fi.Extension, "")),
                    LargeGlyph = MapToolBarImage(fi.Name.Replace(fi.Extension, "")),
					Tag = f
                };
				editMenuItemPreviewReport.AddItem(createReport);
                createBarSubButtonItem(ribbongroup, "Preview Report", createReport);

                createReport.ItemClick += new ItemClickEventHandler(createReport_ItemClick);
			}
		}

        void createReport_ItemClick(object sender, ItemClickEventArgs e)
        {
            BarButtonItem item = e.Item as BarButtonItem;

            if (item != null)
            {
                workItem.RootWorkItem.State["Preview Report Tag"] = item.Tag;
                workItem.Commands["Preview Report"].Execute();
            }

        }
		
        private void CreateBarMenuItem(string CRMRibbonGroup, string Caption, Bitmap icon, ref BarSubItem item, string ribbonPageName, string ribbonGroupName)
        {
            if (item == null)
            {
                item = new BarSubItem
                {
                    Caption = Caption,
                    Hint = Caption,
                    Glyph = icon,
                    LargeGlyph = icon
                };
                createBarSubItem(CRMRibbonGroup, Caption, item, ribbonPageName, ribbonGroupName);
            }
        }

        private void createBarSubButtonItem(string CRMRibbonGroup, string acceptCustomerCaption, BarButtonItem command1)
        {
            workItem.Commands[acceptCustomerCaption].AddInvoker(command1, "ItemClick");
        }

        private void createBarSubItem(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string acceptCustomerCaption, BarSubItem command1, string ribbonPageName, string ribbonGroupName)
        {
#if UseRibbonForm
            if (ribbonGroupName == null || ribbonGroupName.Trim() == "")
            {
                ribbonPageName = "Application";
                ribbonGroupName = <xsl:value-of select="$ApplicationName"/>RibbonGroup;
            }

            string pageTitle = ribbonPageName;
            string groupTitle = ribbonGroupName;

            ribbonPageName = "Page_" + ribbonPageName;
            ribbonGroupName = ribbonPageName + "_Group_" + ribbonGroupName;

            if (!workItem.UIExtensionSites.Contains(ribbonGroupName))
            {
                if (ribbonPageName != null &amp;&amp; ribbonPageName.Trim() != "")
                {
                    CreateRibbonPage(ribbonPageName, pageTitle);
                }
                CreateRibbonGroup(ribbonPageName, ribbonGroupName, groupTitle);
            }

            workItem.UIExtensionSites[ribbonGroupName].Add(command1);
#else
            string extensionSite;
            extensionSite = ExtensionSiteNames.File;
            queueItem = new BarSubItem { Caption = "Queue" };

			workItem.UIExtensionSites[ExtensionSiteNames.File].Add(queueItem);
			workItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.Queue, queueItem);
			extensionSite = ExtensionSiteNames.Queue;
			workItem.UIExtensionSites[ExtensionSiteNames.ToolBar].Add(command1);
#endif
            workItem.Commands[acceptCustomerCaption].AddInvoker(command1, "ItemClick");
        }

        private void CreateRibbonGroup(string pageName, string groupName, string groupTitle)
        {
            if (!workItem.UIExtensionSites.Contains(groupName))
            {
                RibbonPageGroup ribbonGroup = new RibbonPageGroup(groupTitle);
                workItem.UIExtensionSites[pageName].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
                workItem.UIExtensionSites.RegisterSite(groupName, ribbonGroup);
            }
        }

        private void CreateRibbonPage(string pageName, string pageTitle)
        {
            if (!workItem.UIExtensionSites.Contains(pageName))
            {
                RibbonPage ribbonPage = new RibbonPage(pageTitle);
                workItem.UIExtensionSites[ExtensionSiteNames.Ribbon].Add&lt;RibbonPage&gt;(ribbonPage);
                workItem.UIExtensionSites.RegisterSite(pageName, ribbonPage);
            }
        }

        private void createCommandButton(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string acceptCustomerCaption, BarButtonItem command1, string ribbonPageName, string ribbonGroupName)
        {
#if UseRibbonForm

            if (ribbonGroupName == null || ribbonGroupName.Trim() == "")
            {
                ribbonPageName = "Application";
                ribbonGroupName = <xsl:value-of select="$ApplicationName"/>RibbonGroup;
            }
			
			string pageTitle = ribbonPageName;
            string groupTitle = ribbonGroupName;

            ribbonPageName = "Page_" + ribbonPageName;
            ribbonGroupName = ribbonPageName + "_Group_" + ribbonGroupName;

            if (!workItem.UIExtensionSites.Contains(ribbonGroupName))
            {
                if (ribbonPageName != null &amp;&amp; ribbonPageName.Trim() != "")
                {
                    CreateRibbonPage(ribbonPageName, pageTitle);
                }
                CreateRibbonGroup(ribbonPageName, ribbonGroupName, groupTitle);
            }

            workItem.UIExtensionSites[ribbonGroupName].Add(command1);

#else
            string extensionSite;
            extensionSite = ExtensionSiteNames.File;
            queueItem = new BarSubItem { Caption = "Queue" };

			workItem.UIExtensionSites[ExtensionSiteNames.File].Add(queueItem);
			workItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.Queue, queueItem);
			extensionSite = ExtensionSiteNames.Queue;
			workItem.UIExtensionSites[ExtensionSiteNames.ToolBar].Add(command1);
#endif
            workItem.Commands[acceptCustomerCaption].AddInvoker(command1, "ItemClick");
        }

        private void CreateBarButtonItem(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string Caption, Bitmap icon, ref BarButtonItem item, string ribbonPageName, string ribbonGroupName)
        {
            if (item == null)
            {
                item = new BarButtonItem
                {
                    Caption = Caption,
                    Hint = Caption,
                    Glyph = icon,
                    LargeGlyph = icon
                };
                //UIExtensionSites[ExtensionSiteNames.File].Add(item);
				createCommandButton(<xsl:value-of select="$ApplicationName"/>RibbonGroup, Caption, item, ribbonPageName, ribbonGroupName);
            }
        }

		private void AddCustomerMenuItem()
		{
#if !UseRibbonForm
			BarItem customerItem = new BarSubItem();
            customerItem.Caption = "Customer";
			workItem.UIExtensionSites[ExtensionSiteNames.File].Add(customerItem);
			workItem.UIExtensionSites.RegisterSite(Resources.CustomerMenuExtensionSite, customerItem);
#endif
		}
	}
}
</xsl:template>

<xsl:template name="GetRibbonPageName"><xsl:param name="FormularID"/><xsl:value-of select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name='RibbonPageName']/@value"/></xsl:template>
<xsl:template name="GetRibbonGroupName"><xsl:param name="FormularID"/><xsl:value-of select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name='RibbonGroupName']/@value"/></xsl:template>

</xsl:stylesheet>