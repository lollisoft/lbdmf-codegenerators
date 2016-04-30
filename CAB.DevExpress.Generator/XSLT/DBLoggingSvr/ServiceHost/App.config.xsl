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

<xsl:template name="Vendor.DatabaseLogging.ServiceHost.App.config">
<xsl:param name="LoggingVendorName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="SUPPORT_BROKERED_AUTH"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="ServiceCertFingerPrint"/>&lt;?xml version="1.0"?&gt;
&lt;configuration&gt;
  &lt;configSections&gt;
    &lt;section name="StsService" type="StsService.STSConfiguration, StsService"/&gt;
  &lt;/configSections&gt;
  
  &lt;system.diagnostics&gt;
    &lt;sources&gt;
      &lt;source name="System.ServiceModel.MessageLogging" switchValue="Warning, ActivityTracing"&gt;
        &lt;listeners&gt;
          &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
          &lt;add name="ServiceModelMessageLoggingListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
      &lt;source name="System.ServiceModel" switchValue="Error,ActivityTracing" propagateActivity="true"&gt;
        &lt;listeners&gt;
          &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
          &lt;add name="ServiceModelTraceListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
      &lt;source name="<xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.Service" switchValue="Information"&gt;
        &lt;listeners&gt;
          &lt;add name="ServiceModelTextTraceListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
    &lt;/sources&gt;
    &lt;sharedListeners&gt;
      &lt;add initializeData="sts_messages.svclog" type="System.Diagnostics.XmlWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089" name="ServiceModelMessageLoggingListener" traceOutputOptions="Timestamp"&gt;
        &lt;filter type=""/&gt;
      &lt;/add&gt;
      &lt;add initializeData="sts_tracelog.svclog" type="System.Diagnostics.XmlWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089" name="ServiceModelTraceListener" traceOutputOptions="Timestamp"&gt;
        &lt;filter type=""/&gt;
      &lt;/add&gt;
      &lt;add initializeData="stsAuth.log" type="System.Diagnostics.TextWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089" name="ServiceModelTextTraceListener" traceOutputOptions="DateTime"&gt;
        &lt;filter type=""/&gt;
      &lt;/add&gt;
    &lt;/sharedListeners&gt;
    &lt;trace autoflush="true"/&gt;
  &lt;/system.diagnostics&gt;

  &lt;system.serviceModel&gt;
    &lt;diagnostics&gt;
      &lt;messageLogging logMalformedMessages="true" logMessagesAtServiceLevel="true" logEntireMessage="true" logMessagesAtTransportLevel="true"/&gt;
    &lt;/diagnostics&gt;

    

    &lt;services&gt;
      &lt;service behaviorConfiguration="PublicSampleService" name="<xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.Service.LoggingService"&gt;

        &lt;!-- Mutual X509 Endpoint --&gt;

        &lt;endpoint binding="customBinding" address="" bindingConfiguration="PublicSampleService" contract="<xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.ServiceInterfaces.ILoggingService"&gt;
        &lt;/endpoint&gt;

        &lt;host&gt;
          &lt;baseAddresses&gt;
            &lt;add baseAddress="net.tcp://cloud.lollisoft.de:8001/logging"/&gt;
          &lt;/baseAddresses&gt;
        &lt;/host&gt;
      &lt;/service&gt;      
    &lt;/services&gt;

    &lt;bindings&gt;
      &lt;customBinding&gt;
        &lt;binding name="PublicSampleService"&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="AnonymousForSslNegotiated"&gt;
              &lt;!-- secureConversationBootstrap UserNameForCertificate --&gt;
              &lt;issuedTokenParameters tokenType="http://docs.oasis-open.org/wss/oasis-wss-saml-token-profile-1.1#SAMLV1.1"&gt;

                &lt;claimTypeRequirements&gt;
                  &lt;add claimType="http://schemas.microsoft.com/ws/2005/05/identity/claims/UserName" isOptional="false"/&gt;
                  &lt;add claimType="http://schemas.microsoft.com/ws/2005/05/identity/claims/Role" isOptional="false"/&gt;
                  &lt;add claimType="MyClaimType" isOptional="false"/&gt;
                &lt;/claimTypeRequirements&gt;

              &lt;/issuedTokenParameters&gt;
            &lt;/secureConversationBootstrap&gt;

          &lt;/security&gt;
          &lt;binaryMessageEncoding&gt;
            &lt;readerQuotas maxDepth="64" maxStringContentLength="2147483647" maxArrayLength="2147483647" maxBytesPerRead="2147483647" maxNameTableCharCount="2147483647"/&gt;
          &lt;/binaryMessageEncoding&gt;
		  &lt;!-- 
		  Warning: Think twice about port sharing, but if you can only use one port, it will be possible. Configure Net.Tcp-Portsharing service to startup on demand at least.
		  sc.exe config NetTcpPortSharing start= demand
		  
		  Note: I have encountered a wrong setting how the service logs on. (http://msdn.microsoft.com/en-us/library/ms733925%28v=vs.100%29.aspx)
		  --&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647" portSharingEnabled="true"/&gt;
        &lt;/binding&gt;
        &lt;binding name="SampleService"&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="IssuedToken"&gt;
              &lt;!-- secureConversationBootstrap UserNameForCertificate --&gt;
              &lt;issuedTokenParameters tokenType="http://docs.oasis-open.org/wss/oasis-wss-saml-token-profile-1.1#SAMLV1.1"&gt;

                &lt;claimTypeRequirements&gt;
                  &lt;add claimType="http://schemas.microsoft.com/ws/2005/05/identity/claims/UserName" isOptional="false"/&gt;
                  &lt;add claimType="http://schemas.microsoft.com/ws/2005/05/identity/claims/Role" isOptional="false"/&gt;
                  &lt;add claimType="MyClaimType" isOptional="false"/&gt;
                &lt;/claimTypeRequirements&gt;

              &lt;/issuedTokenParameters&gt;
            &lt;/secureConversationBootstrap&gt;

          &lt;/security&gt;
          &lt;binaryMessageEncoding&gt;
            &lt;readerQuotas maxDepth="64" maxStringContentLength="2147483647" maxArrayLength="2147483647" maxBytesPerRead="2147483647" maxNameTableCharCount="2147483647"/&gt;
          &lt;/binaryMessageEncoding&gt;
		  &lt;!-- 
		  Warning: Think twice about port sharing, but if you can only use one port, it will be possible. Configure Net.Tcp-Portsharing service to startup on demand at least.
		  sc.exe config NetTcpPortSharing start= demand
		  
		  Note: I have encountered a wrong setting how the service logs on. (http://msdn.microsoft.com/en-us/library/ms733925%28v=vs.100%29.aspx)
		  --&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647" portSharingEnabled="true"/&gt;
        &lt;/binding&gt;
        &lt;binding name="UsernameBinding"&gt;
          &lt;!-- TransactionFlow, ReliableSession, Security, CompositeDuplex, OneWay, StreamSecurity, MessageEncoding, Transport. --&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="UserNameForSslNegotiated"/&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647" portSharingEnabled="true"/&gt;
        &lt;/binding&gt;

        &lt;binding name="MutualCertificateBinding"&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="MutualCertificate"/&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport/&gt;
        &lt;/binding&gt;
      &lt;/customBinding&gt;
    &lt;/bindings&gt;

    &lt;!--For debugging purposes set the includeExceptionDetailInFaults attribute to true--&gt;
    &lt;behaviors&gt;
      &lt;serviceBehaviors&gt;
        &lt;behavior name="PublicSampleService" returnUnknownExceptionsAsFaults="false"&gt;
          &lt;serviceCredentials&gt;
            &lt;serviceCertificate findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;
            &lt;!--
            http://social.msdn.microsoft.com/Forums/en-US/d5d0f452-f413-46fb-8308-a79a1ef68414/multiple-values-for-audience-uris
            http://msdn.microsoft.com/en-us/library/hh568638%28v=vs.110%29.aspx
            --&gt;
            &lt;issuedTokenAuthentication allowUntrustedRsaIssuers="true" audienceUriMode="Always" revocationMode="NoCheck" certificateValidationMode="None"&gt;
              &lt;knownCertificates&gt;
                &lt;add storeLocation="LocalMachine" storeName="My" findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" x509FindType="FindByThumbprint"/&gt;
              &lt;/knownCertificates&gt;

              &lt;allowedAudienceUris&gt;
                &lt;add allowedAudienceUri="net.tcp://cloud.lollisoft.de:8000/sts/"/&gt;
              &lt;/allowedAudienceUris&gt;

            &lt;/issuedTokenAuthentication&gt;
          &lt;/serviceCredentials&gt;
        &lt;/behavior&gt;
        &lt;behavior name="SampleService" returnUnknownExceptionsAsFaults="false"&gt;
          &lt;serviceAuthorization principalPermissionMode="Custom" serviceAuthorizationManagerType="StsService.StsServiceAuthorizationManager, StsService"&gt;

          &lt;/serviceAuthorization&gt;
          &lt;serviceCredentials&gt;
            &lt;!--
            http://social.msdn.microsoft.com/Forums/en-US/d5d0f452-f413-46fb-8308-a79a1ef68414/multiple-values-for-audience-uris
            http://msdn.microsoft.com/en-us/library/hh568638%28v=vs.110%29.aspx
            --&gt;
            &lt;issuedTokenAuthentication allowUntrustedRsaIssuers="true" audienceUriMode="Always" revocationMode="NoCheck" certificateValidationMode="None"&gt;
              &lt;knownCertificates&gt;
                &lt;add storeLocation="LocalMachine" storeName="My" findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" x509FindType="FindByThumbprint"/&gt;
              &lt;/knownCertificates&gt;

              &lt;allowedAudienceUris&gt;
                &lt;add allowedAudienceUri="net.tcp://cloud.lollisoft.de:8000/sts/"/&gt;
              &lt;/allowedAudienceUris&gt;

            &lt;/issuedTokenAuthentication&gt;
          &lt;/serviceCredentials&gt;
        &lt;/behavior&gt;
        &lt;behavior name="ServiceBehaviorWithUserName"&gt;
          &lt;serviceCredentials&gt;
            &lt;serviceCertificate findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;

            &lt;userNameAuthentication userNamePasswordValidationMode="Custom" customUserNamePasswordValidatorType="StsService.STSUserNameValidator, StsService"/&gt;

            &lt;!-- Only for Mutual Certificate --&gt;
            &lt;clientCertificate&gt;
              &lt;authentication revocationMode="NoCheck"/&gt;
            &lt;/clientCertificate&gt;

          &lt;/serviceCredentials&gt;

          &lt;!--&lt;serviceAuthorization principalPermissionMode="Custom" &gt;
            &lt;authorizationPolicies&gt;
              &lt;add policyType="Samples.Security.STS.STSAuthorizationPolicy, Samples.Security.STS"/&gt;
            &lt;/authorizationPolicies&gt;
          &lt;/serviceAuthorization&gt;--&gt;

          &lt;serviceDebug includeExceptionDetailInFaults="true"/&gt;
        &lt;/behavior&gt;

        &lt;behavior name="ServiceBehavior"&gt;
          &lt;serviceCredentials&gt;
            &lt;serviceCertificate findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;

            &lt;!-- Only for Mutual Certificate --&gt;
            &lt;clientCertificate&gt;
              &lt;authentication revocationMode="NoCheck"/&gt;
            &lt;/clientCertificate&gt;

          &lt;/serviceCredentials&gt;

          &lt;serviceDebug includeExceptionDetailInFaults="true"/&gt;
        &lt;/behavior&gt;
      &lt;/serviceBehaviors&gt;
    &lt;/behaviors&gt;

  &lt;/system.serviceModel&gt;


  &lt;StsService&gt;
    &lt;samlTokenIssuer ttlInSeconds="300"&gt;
      &lt;!-- the config for the saml token issuer, this is the only config we use. This token is used to sign the SAML token --&gt;
      &lt;serviceTokens&gt;
        &lt;!-- SAML Authority certificate --&gt;
        &lt;add uri="http://schemas.xmlsoap.org/ws/2005/02/trust/RST/Issue" storeLocation="LocalMachine" storeName="My" findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" findType="FindByThumbprint"/&gt;
        &lt;!-- StsManagement service --&gt;
        &lt;add uri="net.tcp://cloud.lollisoft.de:49381/StsManagementService" storeLocation="LocalMachine" storeName="My" findValue="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55" findType="FindByThumbprint"/&gt;	
      &lt;/serviceTokens&gt;
    &lt;/samlTokenIssuer&gt;
  &lt;/StsService&gt;

  &lt;appSettings&gt;
    &lt;!-- TODO: Set your email server values --&gt;
    &lt;add key="EMailAddress" value="lothar.behrens@lollisoft.de"/&gt;
    &lt;add key="EMailServer" value="jedi.behrens.de"/&gt;
    &lt;add key="EMailUser" value="lothar"/&gt;
    &lt;add key="EMailPass" value=""/&gt;
  
    &lt;add key="DataStoreSecurityMode" value="Brokered_Auth"/&gt;
    &lt;add key="DataStoreHost" value="localhost"/&gt;
    &lt;add key="DataStorePort" value="49381"/&gt;
    &lt;add key="IncludeExceptionDetailInFaults" value="false"/&gt;
    &lt;add key="CertLoc" value="LocalComputer"/&gt;
    &lt;add key="CertGroup" value="My"/&gt;
    &lt;add key="Fingerprint" value="8f b4 3c 14 75 e8 ca dd 1d 20 46 c4 46 2e 19 ee d3 91 b1 55"/&gt;

  &lt;/appSettings&gt;
 
  
&lt;startup&gt;&lt;supportedRuntime version="v4.0" sku=".NETFramework,Version=v4.0"/&gt;&lt;/startup&gt;&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>