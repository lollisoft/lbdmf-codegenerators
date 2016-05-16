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

<xsl:template name="StsHostApp.config">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="SUPPORT_BROKERED_AUTH"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="ServiceCertFingerPrint"/>
<xsl:param name="STSCertFingerPrint"/>&lt;?xml version="1.0" encoding="utf-8" ?&gt;
&lt;configuration&gt;
  &lt;configSections&gt;
    &lt;section name="StsService" type="StsService.STSConfiguration, StsService"/&gt;
  &lt;/configSections&gt;

&lt;!-- 
The STS service will use the STSCertFingerPrint variable at all places.
No service, other than STS servive and STS management service is configured.
And the STS management service is located near the STS service and thus uses
the same certificate. (At least with my understanding)
--&gt;
  
  &lt;system.diagnostics&gt;
    &lt;sources&gt;
      &lt;source name="System.ServiceModel.MessageLogging" switchValue="Warning, ActivityTracing"&gt;
        &lt;listeners&gt;
          &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
          &lt;add name="ServiceModelMessageLoggingListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
      &lt;source name="System.ServiceModel" switchValue="Error,ActivityTracing"
					propagateActivity="true"&gt;
        &lt;listeners&gt;
          &lt;add type="System.Diagnostics.DefaultTraceListener" name="Default"/&gt;
          &lt;add name="ServiceModelTraceListener"/&gt;
        &lt;/listeners&gt;
      &lt;/source&gt;
      &lt;source name="StsService" switchValue="Information"&gt;
        &lt;listeners&gt;
          &lt;add name="ServiceModelTextTraceListener"/&gt;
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
    &lt;/sharedListeners&gt;
    &lt;trace autoflush="true" /&gt;
  &lt;/system.diagnostics&gt;

  &lt;system.serviceModel&gt;
    &lt;diagnostics&gt;
      &lt;messageLogging
				logMalformedMessages="true"
				logMessagesAtServiceLevel="true"
				logEntireMessage="true"
				logMessagesAtTransportLevel="true"/&gt;
    &lt;/diagnostics&gt;

    &lt;!--
http://weblogs.asp.net/cibrax/archive/2008/04/21/federation-over-tcp-with-wcf.aspx
https://github.com/thinktecture
http://stackoverflow.com/questions/6111754/possible-to-have-wcf-sts-with-username-password-and-client-certificate
http://msdn.microsoft.com/en-us/library/dd833059%28v=vs.95%29.aspx
http://cibrax.me/
http://msdn.microsoft.com/en-us/library/aa347793%28v=vs.110%29.aspx
http://www.hanselman.com/blog/BreakingAllTheRulesWithWCF.aspx
http://msdn.microsoft.com/en-us/library/system.servicemodel.configuration.authenticationmode%28v=vs.110%29.aspx
http://msdn.microsoft.com/en-us/library/aa749859%28v=vs.110%29.aspx
http://msdn.microsoft.com/en-us/library/aa355062%28v=vs.100%29.aspx
http://social.msdn.microsoft.com/Forums/en-US/eacae126-7539-4de4-81fe-4a1f923a3482/federation-over-tcp-part-2?forum=wcf
http://blog.tonysneed.com/2012/06/18/building-scalable-and-secure-wcf-services/
http://stackoverflow.com/questions/12828295/wcf-custom-username-authentication-using-http
http://social.msdn.microsoft.com/Forums/vstudio/en-US/dcf8dcb1-d9d8-44c0-9415-d985b2d19300/help-me-programmatically-create-a-custom-binding?forum=wcf
http://stackoverflow.com/questions/10978022/wcf-service-secured-by-sts-issuedtoken-configuration-issue
http://litwarehr.codeplex.com/SourceControl/latest#litware%20-%20May%202008/solution/LitwareHR/LitwareHR.Authentication.SvcHost/Web.config
http://social.msdn.microsoft.com/Forums/vstudio/en-US/1b99c331-9d38-447a-bb3b-64d7d5f04190/sts-with-custom-usernamepassword-validator-and-windows-integrated-authentication?forum=wcf
http://msdn.microsoft.com/en-us/library/aa354513.aspx
http://social.msdn.microsoft.com/Forums/vstudio/en-US/47cc69d3-c124-453f-a82c-746c95e3e526/how-to-store-soap-message-header-username-and-password-for-later-authentication-in-the-service?forum=wcf
http://stackoverflow.com/questions/3354361/wcf-customusernamepasswordvalidatortype
http://stackoverflow.com/questions/10144348/configuring-wcf-client-gives-the-error-the-message-could-not-be-processed-this

--&gt;

    &lt;services&gt;
      &lt;service behaviorConfiguration="PublicSampleService"
               name="StsService.UserProfileService"&gt;

        &lt;!-- Mutual X509 Endpoint --&gt;

        &lt;endpoint
					binding="customBinding"
					address=""
					bindingConfiguration="PublicSampleService"
					contract="StsServiceInterfaces.IUserProfileService"&gt;
        &lt;/endpoint&gt;

        &lt;host&gt;
          &lt;baseAddresses&gt;
            &lt;add baseAddress ="<xsl:value-of select="$StsBaseAddress"/>/userprofile" /&gt;
          &lt;/baseAddresses&gt;
        &lt;/host&gt;
      &lt;/service&gt;
      &lt;service behaviorConfiguration="ServiceBehaviorWithUserName"
							 name="StsService.SecurityTokenService"&gt;
        &lt;!-- Mutual X509 Endpoint --&gt;

        &lt;endpoint
					binding="customBinding"
					address=""
					bindingConfiguration="UsernameBinding"
					contract="StsService.ISecurityTokenService"&gt;
        &lt;/endpoint&gt;

        &lt;host&gt;
          &lt;baseAddresses&gt;
            &lt;add baseAddress ="<xsl:value-of select="$StsBaseAddress"/>/sts/" /&gt;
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
            &lt;secureConversationBootstrap
							authenticationMode="UserNameForSslNegotiated"/&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport maxReceivedMessageSize="2147483647" portSharingEnabled="true"/&gt;
        &lt;/binding&gt;

        &lt;binding name="MutualCertificateBinding"&gt;
          &lt;security authenticationMode="SecureConversation" requireSecurityContextCancellation="true"&gt;
            &lt;secureConversationBootstrap
							authenticationMode="MutualCertificate"/&gt;
          &lt;/security&gt;
          &lt;binaryMessageEncoding/&gt;
          &lt;tcpTransport /&gt;
        &lt;/binding&gt;
      &lt;/customBinding&gt;
    &lt;/bindings&gt;

    &lt;!--For debugging purposes set the includeExceptionDetailInFaults attribute to true--&gt;
    &lt;behaviors &gt;
      &lt;serviceBehaviors&gt;
        &lt;behavior name="PublicSampleService" returnUnknownExceptionsAsFaults="false"&gt;
          &lt;serviceCredentials&gt;
            &lt;serviceCertificate findValue="<xsl:value-of select="$STSCertFingerPrint"/>" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;
            &lt;!--
            http://social.msdn.microsoft.com/Forums/en-US/d5d0f452-f413-46fb-8308-a79a1ef68414/multiple-values-for-audience-uris
            http://msdn.microsoft.com/en-us/library/hh568638%28v=vs.110%29.aspx
            --&gt;
            &lt;issuedTokenAuthentication allowUntrustedRsaIssuers="true" audienceUriMode="Always" revocationMode="NoCheck" certificateValidationMode="None"&gt;
              &lt;knownCertificates&gt;
                &lt;add storeLocation="LocalMachine" storeName="My" findValue="<xsl:value-of select="$STSCertFingerPrint"/>" x509FindType="FindByThumbprint"/&gt;
              &lt;/knownCertificates&gt;

              &lt;allowedAudienceUris&gt;
                &lt;add allowedAudienceUri="<xsl:value-of select="$StsBaseAddress"/>/sts/"/&gt;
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
                &lt;add storeLocation="LocalMachine" storeName="My" findValue="<xsl:value-of select="$STSCertFingerPrint"/>" x509FindType="FindByThumbprint"/&gt;
              &lt;/knownCertificates&gt;

              &lt;allowedAudienceUris&gt;
                &lt;add allowedAudienceUri="<xsl:value-of select="$StsBaseAddress"/>/sts/"/&gt;
              &lt;/allowedAudienceUris&gt;

            &lt;/issuedTokenAuthentication&gt;
          &lt;/serviceCredentials&gt;
        &lt;/behavior&gt;
        &lt;behavior name="ServiceBehaviorWithUserName"&gt;
          &lt;serviceCredentials&gt;
            &lt;serviceCertificate findValue="<xsl:value-of select="$STSCertFingerPrint"/>" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;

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
            &lt;serviceCertificate findValue="<xsl:value-of select="$STSCertFingerPrint"/>" storeLocation="LocalMachine" storeName="My" x509FindType="FindByThumbprint"/&gt;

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
        &lt;add uri="http://schemas.xmlsoap.org/ws/2005/02/trust/RST/Issue" storeLocation="LocalMachine" storeName="My" findValue="<xsl:value-of select="$STSCertFingerPrint"/>" findType="FindByThumbprint"/&gt;
        &lt;!-- StsManagement service --&gt;
        &lt;add uri="<xsl:value-of select="$DataStoreBaseAddress"/>/StsManagementService" storeLocation="LocalMachine" storeName="My" findValue="<xsl:value-of select="$STSCertFingerPrint"/>" findType="FindByThumbprint"/&gt;	
      &lt;/serviceTokens&gt;
    &lt;/samlTokenIssuer&gt;
  &lt;/StsService&gt;

  &lt;appSettings&gt;
    &lt;!-- TODO: Set your email server values --&gt;
    &lt;add key="EMailAddress" value="lothar.behrens@lollisoft.de"/&gt;
    &lt;add key="EMailServer" value="jedi.behrens.de"/&gt;
    &lt;add key="EMailUser" value="lothar"/&gt;
    &lt;add key="EMailPass" value=""/&gt;
  &lt;/appSettings&gt;
 
  
&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>