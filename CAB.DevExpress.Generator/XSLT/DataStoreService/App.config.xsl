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

<xsl:template name="ServiceApp.config">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="LoggingBaseAddress"/>
<xsl:param name="ServiceCertFingerPrint"/>
<xsl:param name="STSCertFingerPrint"/>&lt;?xml version="1.0" encoding="utf-8" ?&gt;
&lt;configuration&gt;
 
  &lt;configSections&gt;
    &lt;section name="microsoft.identityModel" type="Microsoft.IdentityModel.Configuration.MicrosoftIdentityModelSection, Microsoft.IdentityModel, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"/&gt;
  &lt;/configSections&gt;

  &lt;microsoft.identityModel&gt;
    &lt;service name="<xsl:value-of select="$ApplicationName"/>DataStoreService.<xsl:value-of select="$ApplicationName"/>DataStore" saveBootstrapTokens="true"&gt;
      &lt;claimsAuthorizationManager type="<xsl:value-of select="$ApplicationName"/>DataStoreService.<xsl:value-of select="$ApplicationName"/>DataStoreClaimsAuthorizationManager, <xsl:value-of select="$ApplicationName"/>DataStoreService"/&gt;
      &lt;audienceUris&gt;
        &lt;add value="<xsl:value-of select="$StsBaseAddress"/>/sts/"/&gt;
        &lt;add value="<xsl:value-of select="$DataStoreBaseAddress"/>/<xsl:value-of select="$ApplicationName"/>Service"/&gt;
      &lt;/audienceUris&gt;
      &lt;issuerNameRegistry type="Microsoft.IdentityModel.Tokens.ConfigurationBasedIssuerNameRegistry, Microsoft.IdentityModel, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"&gt;
        &lt;trustedIssuers&gt;
&lt;!-- 
This is the STS service's own token that may be trusted to. The service
implementation will trust to an STS. The trusted STS token must be exported
from the hosting machine of the STS service - without the private key.

Here you reference the token for the STS service you trust.
--&gt;
          &lt;add thumbprint="<xsl:value-of select="$STSCertFingerPrint"/>" name="<xsl:value-of select="$StsBaseAddress"/>/sts/"/&gt;
        &lt;/trustedIssuers&gt;
      &lt;/issuerNameRegistry&gt;
      &lt;serviceCertificate&gt;
&lt;!--
This token will be configured in the STS Management app per ApprovedAudience entry.
It is used in the certificateReference element of the serviceCertificate node within
the identityModel and is the sercice's own certificate.

To make the STS service work with this certificate, you must also export the public
part of that certificate from the service implementation machine. (At least from one).

TODO: How to automate this installation step?

--&gt;
        &lt;certificateReference
                    x509FindType="FindByThumbprint"
                    findValue="<xsl:value-of select="$ServiceCertFingerPrint"/>"
                    storeLocation="LocalMachine"
                    storeName="My" /&gt;
      &lt;/serviceCertificate&gt;
    &lt;/service&gt;
  &lt;/microsoft.identityModel&gt;
 
  
&lt;system.diagnostics&gt;
  &lt;sources&gt;
    &lt;source name="System.ServiceModel.MessageLogging" switchValue="Error"&gt;
      &lt;listeners&gt;
        &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
        &lt;add name="ServiceModelMessageLoggingListener"/&gt;
      &lt;/listeners&gt;
    &lt;/source&gt;
    &lt;source name="System.ServiceModel" switchValue="Error"
        propagateActivity="true"&gt;
      &lt;listeners&gt;
        &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
        &lt;add name="ServiceModelTraceListener"/&gt;
      &lt;/listeners&gt;
    &lt;/source&gt;
    &lt;source name="<xsl:value-of select="$ApplicationName"/>DataStoreService" switchValue="Information"&gt;
      &lt;listeners&gt;
        &lt;add name="ServiceModelTextTraceListener"/&gt;
      &lt;/listeners&gt;
    &lt;/source&gt;
    &lt;source name="<xsl:value-of select="$ApplicationName"/>DataStoreService" switchValue="Information"&gt;
      &lt;listeners&gt;
        &lt;add name="DBTraceListener"/&gt;
      &lt;/listeners&gt;
    &lt;/source&gt;
  &lt;/sources&gt;
  &lt;sharedListeners&gt;
    &lt;add initializeData="sts_messages.svclog"
        type="System.Diagnostics.XmlWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089"
        name="ServiceModelMessageLoggingListener" traceOutputOptions="Timestamp"&gt;
      &lt;filter type="" /&gt;
    &lt;/add&gt;
    &lt;add initializeData="sts_tracelog.svclog"
        type="System.Diagnostics.XmlWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089"
        name="ServiceModelTraceListener" traceOutputOptions="Timestamp"&gt;
      &lt;filter type="" /&gt;
    &lt;/add&gt;
    &lt;add initializeData="stsAuth.log"
		type="System.Diagnostics.TextWriterTraceListener, System, Version=2.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089"
		name="ServiceModelTextTraceListener" traceOutputOptions="DateTime"&gt;
      &lt;filter type="" /&gt;
    &lt;/add&gt;
    &lt;add name="DBTraceListener" type="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Trace.DatabaseListener, <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging"/&gt;
  &lt;/sharedListeners&gt;
  &lt;trace autoflush="true" indentsize="4"&gt;
    &lt;listeners&gt;
      &lt;add name="<xsl:value-of select="$ApplicationName"/>ServiceListener" type="System.Diagnostics.TextWriterTraceListener" initializeData="Service.log" /&gt;
      &lt;add name="DBTraceListener" type="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Trace.DatabaseListener, <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging"/&gt;
      &lt;remove name="Default" /&gt;
    &lt;/listeners&gt;
  &lt;/trace&gt;
&lt;/system.diagnostics&gt;

  &lt;appSettings&gt;
    &lt;add key="DataStoreSecurityMode" value="Brokered_Auth"/&gt;
    &lt;add key="DataStoreHost" value="localhost"/&gt;
    &lt;add key="DataStorePort" value="49381"/&gt;
    &lt;add key="IncludeExceptionDetailInFaults" value="false"/&gt;
    &lt;add key="CertLoc" value="LocalComputer"/&gt;
    &lt;add key="CertGroup" value="My"/&gt;
	&lt;!-- Not used in the Brokered_Auth setup --&gt;
    &lt;add key="Fingerprint" value="<xsl:value-of select="$ServiceCertFingerPrint"/>"/&gt;
    &lt;add key="LoggingServiceEndpoint" value="LoggingServiceEndpoint"/&gt;

	&lt;!-- Both username and password parameters must not be empty to get accepted and passed --&gt;

	&lt;!-- create an account used for logging --&gt;
    &lt;add key="LoggingServiceUser" value=""/&gt;
	&lt;!-- put your password here --&gt;
    &lt;add key="LoggingServicePass" value=""/&gt;
	&lt;!-- 
	Interval for log shipping. The service will buffer logs for the amount of milliseconds.
	A minimal value of 1000 is enforced to avoid overload by contacting the logging service.
	--&gt;
    &lt;add key="LogInterval" value="5000"/&gt;
	
    &lt;!-- put your application id here --&gt;
    &lt;add key="LogApplicationId" value="0"/&gt;
    &lt;!-- put your environment id here --&gt;
    &lt;add key="LogDeploymentEnvironmentId" value="0"/&gt;
    &lt;!-- put your machine id here --&gt;
    &lt;add key="LogMachineId" value="0"/&gt;
  &lt;/appSettings&gt;

  &lt;startup useLegacyV2RuntimeActivationPolicy="true"&gt;
    &lt;supportedRuntime version="v4.0"/&gt;
  &lt;/startup&gt;

  &lt;system.serviceModel&gt;
    &lt;diagnostics&gt;
      &lt;messageLogging
				logMalformedMessages="true"
				logMessagesAtServiceLevel="false"
				logEntireMessage="false"
				logMessagesAtTransportLevel="false"/&gt;
    &lt;/diagnostics&gt;
	
    &lt;client&gt;
      &lt;endpoint name="LoggingServiceEndpoint" address="<xsl:value-of select="$LoggingBaseAddress"/>/logging"
				binding="customBinding"
				contract="<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.ILoggingService"
				behaviorConfiguration="ServiceBehavior"
				bindingConfiguration="LoggingServiceBinding"&gt;
      &lt;/endpoint&gt;
    &lt;/client&gt;
	
    &lt;services&gt;
      &lt;service name="<xsl:value-of select="$ApplicationName"/>DataStoreService.<xsl:value-of select="$ApplicationName"/>DataStore" behaviorConfiguration="SampleService"&gt;
        &lt;endpoint address="" binding="customBinding" bindingConfiguration="SampleService" contract="DevExpress.Xpo.DB.IDataStoreWarpService"/&gt;

        &lt;host&gt;
          &lt;baseAddresses&gt;
            &lt;add baseAddress="<xsl:value-of select="$DataStoreBaseAddress"/>/<xsl:value-of select="$ApplicationName"/>Service"/&gt;
          &lt;/baseAddresses&gt;
        &lt;/host&gt;
      &lt;/service&gt;
    &lt;/services&gt;
    &lt;bindings&gt;
      &lt;customBinding&gt;
	  
        &lt;binding name="UsernameBinding"&gt;
          &lt;security authenticationMode="SecureConversation"  requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap authenticationMode="UserNameForSslNegotiated" /&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport/&gt;
        &lt;/binding&gt;

        &lt;binding name="LoggingServiceBinding"&gt;
          &lt;security authenticationMode="SecureConversation"&gt;
            &lt;secureConversationBootstrap authenticationMode="IssuedToken"&gt;
              &lt;issuedTokenParameters tokenType="http://docs.oasis-open.org/wss/oasis-wss-saml-token-profile-1.1#SAMLV1.1"&gt;
                &lt;issuer address="net.tcp://cloud.lollisoft.de:8000/sts" bindingConfiguration="UsernameBinding" binding="customBinding"&gt;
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
      &lt;serviceBehaviors&gt;
        &lt;behavior name="SampleService" returnUnknownExceptionsAsFaults="false"&gt;
          &lt;serviceAuthorization principalPermissionMode="Custom" serviceAuthorizationManagerType="<xsl:value-of select="$ApplicationName"/>DataStoreService.<xsl:value-of select="$ApplicationName"/>DataStoreServiceAuthorizationManager, <xsl:value-of select="$ApplicationName"/>DataStoreService"&gt;

          &lt;/serviceAuthorization&gt;
          &lt;serviceCredentials&gt;
            &lt;!--
            http://social.msdn.microsoft.com/Forums/en-US/d5d0f452-f413-46fb-8308-a79a1ef68414/multiple-values-for-audience-uris
            http://msdn.microsoft.com/en-us/library/hh568638%28v=vs.110%29.aspx
            --&gt;
            &lt;issuedTokenAuthentication allowUntrustedRsaIssuers="true" audienceUriMode="Always" revocationMode="NoCheck" certificateValidationMode="None"&gt;
              &lt;knownCertificates&gt;
&lt;!-- 
This is the STS service's own token that may be trusted to. The service
implementation will trust to an STS. The trusted STS token must be exported
from the hosting machine of the STS service - without the private key.
The storeLocation, storeName must match the place you chose for the public
certificate you import.

TODO: How to automate this installation step?

Here you define, where the certificate can be found.
--&gt;
                &lt;add storeLocation="LocalMachine" storeName="My" findValue="<xsl:value-of select="$STSCertFingerPrint"/>" x509FindType="FindByThumbprint"/&gt;
              &lt;/knownCertificates&gt;

              &lt;allowedAudienceUris&gt;
                &lt;add allowedAudienceUri="<xsl:value-of select="$StsBaseAddress"/>/sts"/&gt;
              &lt;/allowedAudienceUris&gt;

            &lt;/issuedTokenAuthentication&gt;
          &lt;/serviceCredentials&gt;
        &lt;/behavior&gt;
      &lt;/serviceBehaviors&gt;
	  
      &lt;endpointBehaviors&gt;
        &lt;behavior name="ServiceBehavior"&gt;
        &lt;/behavior&gt;
      &lt;/endpointBehaviors&gt;
	  
    &lt;/behaviors&gt;
  &lt;/system.serviceModel&gt;
  
&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>