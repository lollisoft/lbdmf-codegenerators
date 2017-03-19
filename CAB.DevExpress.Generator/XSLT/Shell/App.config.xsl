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

<xsl:template name="ShellApp.config">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="SUPPORT_BROKERED_AUTH"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="LoggingBaseAddress"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="ServiceCertFingerPrint"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;configuration&gt;
	&lt;configSections&gt;
		&lt;section name="securityConfiguration" type="Microsoft.Practices.EnterpriseLibrary.Security.Configuration.SecuritySettings, Microsoft.Practices.EnterpriseLibrary.Security, Version=3.1.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" /&gt;
		&lt;section name="shellitems" type="<xsl:value-of select="$ApplicationName"/>Shell.ShellItemsSection, <xsl:value-of select="$ApplicationName"/>Shell" /&gt;
		&lt;section name="CompositeUI" type="Microsoft.Practices.CompositeUI.Configuration.SettingsSection, Microsoft.Practices.CompositeUI" allowExeDefinition="MachineToLocalUser" /&gt;
	&lt;/configSections&gt;
	&lt;securityConfiguration defaultAuthorizationInstance="" defaultSecurityCacheInstance=""&gt;
		&lt;authorizationProviders&gt;
		&lt;add type="<xsl:value-of select="$ApplicationName"/>Security.Authorization.<xsl:value-of select="$ApplicationName"/>Authorization, <xsl:value-of select="$ApplicationName"/>Security, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null"
        name="Custom Authorization Provider" /&gt;
		&lt;/authorizationProviders&gt;
	&lt;/securityConfiguration&gt;
	&lt;CompositeUI&gt;
		&lt;!--&lt;visualizer&gt;
			&lt;add type="SampleVisualizations.WorkItemVisualization, SampleVisualizations" /&gt;
		&lt;/visualizer&gt;--&gt;
		&lt;services&gt;
			&lt;add serviceType="Microsoft.Practices.CompositeUI.Services.IStatePersistenceService, Microsoft.Practices.CompositeUI" instanceType="Microsoft.Practices.CompositeUI.Services.IsolatedStorageStatePersistenceService, Microsoft.Practices.CompositeUI" /&gt;
		&lt;/services&gt;
	&lt;/CompositeUI&gt;
	&lt;shellitems&gt;
		&lt;menuitems&gt;
			&lt;!--&lt;add id="1" site="MainMenu" label="&amp;amp;Help" register="true" registrationsite="Help" /&gt;--&gt;
			&lt;add id="2" site="ToolBar;Help;RibbonPageHeader;RibbonAppMenuBottomPane=SimpleButton" label="&amp;amp;About" glyph="About16" largeglyph="About32" commandname="HelpAboutCommand" key="F1" /&gt;
			&lt;add id="3" site="Page_Home_Group_File;RibbonAppMenuBottomPane=SimpleButton" label="E&amp;amp;xit" glyph="Exit16" largeglyph="Exit32" commandname="ExitCommand" key="Alt, F4" /&gt;
		&lt;/menuitems&gt;
	&lt;/shellitems&gt;

    &lt;system.web&gt;
        &lt;httpModules&gt;
            &lt;add name="ASPxHttpHandlerModule" type="DevExpress.Web.ASPxClasses.ASPxHttpHandlerModule, DevExpress.Web.v11.1, Version=11.1.7.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
        &lt;/httpModules&gt;
    &lt;/system.web&gt;

    &lt;system.webServer&gt;
        &lt;modules&gt;
            &lt;add name="ASPxHttpHandlerModule" type="DevExpress.Web.ASPxClasses.ASPxHttpHandlerModule, DevExpress.Web.v11.1, Version=11.1.7.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
        &lt;/modules&gt;
    &lt;/system.webServer&gt;

	&lt;appSettings&gt;
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
      &lt;add key="DataStoreSecurityMode" value="Transport"/&gt;
</xsl:if>					
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
      &lt;add key="DataStoreSecurityMode" value="Brokered_Auth"/&gt;
</xsl:if>					
		
      &lt;!-- To enable performance measurements, set the value to true. --&gt;
      &lt;!-- Inspect ShellCommon.MessagePerformanceMonitor class for collected values (PerformanceMeasures). --&gt;
      &lt;!-- TODO: Implement grid view to display and export the values. --&gt;
      &lt;add key="EnablePerformanceMeasurement" value="false"/&gt;

      &lt;add key="DataStoreHost" value="cloud.lollisoft.de"/&gt;
      &lt;add key="DataStorePort" value="49381"/&gt;
      &lt;!--add key="X509CertificateValidationMode" value="None"/--&gt;
      &lt;!--add key="DnsIdentity" value="cloud.lollisoft.de"/--&gt;

      &lt;add key="LogApplicationId" value="1"/&gt;
      &lt;add key="LogDeploymentEnvironmentId" value="1"/&gt;
      &lt;add key="LogMachineId" value="1"/&gt;

  &lt;/appSettings>

<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
  &lt;system.serviceModel&gt;
    &lt;diagnostics&gt;
      &lt;messageLogging
				logMalformedMessages="false"
				logMessagesAtServiceLevel="false"
				logEntireMessage="false"
				logMessagesAtTransportLevel="false"/&gt;
    &lt;/diagnostics&gt;

    &lt;client&gt;
      &lt;endpoint name="<xsl:value-of select="$ApplicationName"/>Endpoint" address="<xsl:value-of select="$DataStoreBaseAddress"/>/<xsl:value-of select="$ApplicationName"/>Service"
				binding="customBinding"
				contract="DevExpress.Xpo.DB.IDataStoreWarpService"
				behaviorConfiguration="ServiceBehavior"
				bindingConfiguration="ServiceBinding"&gt;
      &lt;/endpoint&gt;

      &lt;endpoint name="UserProfileEndpoint" address="<xsl:value-of select="$StsBaseAddress"/>/userprofile"
				binding="customBinding"
				contract="StsServiceInterfaces.IUserProfileService"
				behaviorConfiguration="ServiceBehavior"
				bindingConfiguration="PublicServiceBinding"&gt;
      &lt;/endpoint&gt;

      &lt;endpoint name="LoggingServiceEndpoint" address="<xsl:value-of select="$LoggingBaseAddress"/>/logging"
				binding="customBinding"
				contract="<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.ILoggingService"
				behaviorConfiguration="ServiceBehavior"
				bindingConfiguration="PublicServiceBinding"&gt;
      &lt;/endpoint&gt;
	  
	  
	  
    &lt;/client&gt;

    &lt;bindings&gt;
      &lt;customBinding&gt;

        &lt;binding name="UsernameBinding"&gt;
          &lt;security authenticationMode="SecureConversation"  requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="UserNameForSslNegotiated" /&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport/&gt;
        &lt;/binding&gt;

        &lt;binding name="MutalCertificateBinding"&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap
              authenticationMode="MutualCertificate"/&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport /&gt;
        &lt;/binding&gt;

        &lt;binding name="ServiceBinding"&gt;
          &lt;security authenticationMode="SecureConversation"&gt;
            &lt;secureConversationBootstrap authenticationMode="IssuedToken"&gt;
              &lt;issuedTokenParameters tokenType="http://docs.oasis-open.org/wss/oasis-wss-saml-token-profile-1.1#SAMLV1.1"&gt;
                &lt;issuer address="<xsl:value-of select="$StsBaseAddress"/>/sts" bindingConfiguration="UsernameBinding" binding="customBinding"&gt;
                  &lt;!--identity&gt;
                    &lt;dns value="cloud.lollisoft.de"/&gt;
                  &lt;/identity--&gt;
                &lt;/issuer&gt;
              &lt;/issuedTokenParameters&gt;
            &lt;/secureConversationBootstrap&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding&gt;
            &lt;readerQuotas maxDepth="64" maxStringContentLength="2147483647" maxArrayLength="2147483647" maxBytesPerRead="2147483647" maxNameTableCharCount="2147483647"/&gt;
          &lt;/binaryMessageEncoding&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647"/&gt;
        &lt;/binding&gt;
		
        &lt;binding name="PublicServiceBinding"&gt;
          &lt;security authenticationMode="SecureConversation"&gt;
            &lt;secureConversationBootstrap authenticationMode="AnonymousForSslNegotiated"&gt;
              &lt;issuedTokenParameters tokenType="http://docs.oasis-open.org/wss/oasis-wss-saml-token-profile-1.1#SAMLV1.1"&gt;
                &lt;issuer address="<xsl:value-of select="$StsBaseAddress"/>/sts" bindingConfiguration="UsernameBinding" binding="customBinding"&gt;
                  &lt;!--identity&gt;
                    &lt;dns value="cloud.lollisoft.de"/&gt;
                  &lt;/identity--&gt;
                &lt;/issuer&gt;
              &lt;/issuedTokenParameters&gt;
            &lt;/secureConversationBootstrap&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding&gt;
            &lt;readerQuotas maxDepth="64" maxStringContentLength="2147483647" maxArrayLength="2147483647" maxBytesPerRead="2147483647" maxNameTableCharCount="2147483647"/&gt;
          &lt;/binaryMessageEncoding&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647"/&gt;
        &lt;/binding&gt;
		
      &lt;/customBinding&gt;
    &lt;/bindings&gt;

    &lt;behaviors&gt;
      &lt;endpointBehaviors&gt;
        &lt;behavior name="ServiceBehavior"&gt;
          &lt;!--clientCredentials&gt;
            &lt;clientCertificate findValue="<xsl:value-of select="$ServiceCertFingerPrint"/>" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;
            &lt;serviceCertificate&gt;
              &lt;defaultCertificate findValue="<xsl:value-of select="$ServiceCertFingerPrint"/>" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;
              &lt;authentication revocationMode="NoCheck" certificateValidationMode="None"&gt;&lt;/authentication&gt;
            &lt;/serviceCertificate&gt;
          &lt;/clientCredentials--&gt;
        &lt;/behavior&gt;
      &lt;/endpointBehaviors&gt;
    &lt;/behaviors&gt;
  &lt;/system.serviceModel&gt;
</xsl:if>					

&lt;system.diagnostics&gt;
    &lt;sources&gt;
      &lt;source name="<xsl:value-of select="$ApplicationName"/>Shell" switchValue="Information"&gt;
        &lt;listeners&gt;
          &lt;add name="DBTraceListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
      &lt;source name="<xsl:value-of select="$ApplicationName"/>Module.Services" switchValue="Information"&gt;
        &lt;listeners&gt;
          &lt;add name="DBTraceListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
    &lt;/sources&gt;
    &lt;trace autoflush="true" indentsize="4"&gt;
      &lt;listeners&gt;
        &lt;add name="DBTraceListener" type="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Trace.DatabaseListener, <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging"/&gt;
        &lt;remove name="Default" /&gt;
      &lt;/listeners&gt;
    &lt;/trace&gt;
  &lt;/system.diagnostics&gt;

	
&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>