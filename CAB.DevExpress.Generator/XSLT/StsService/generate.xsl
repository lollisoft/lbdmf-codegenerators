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

<xsl:import href="Properties/AssemblyInfo.cs.xsl"/>
<xsl:import href="Properties/Resources.Designer.cs.xsl"/>
<xsl:import href="Properties/Resources.resx.xsl"/>

<xsl:import href="ServiceTokenCollection.cs.xsl"/>
<xsl:import href="ServiceTokenConfiguration.cs.xsl"/>
<xsl:import href="STSConfiguration.cs.xsl"/>
<xsl:import href="STSTokenIssuerConfiguration.cs.xsl"/>
<xsl:import href="STSUserNameValidator.cs.xsl"/>
<xsl:import href="Constants.cs.xsl"/>
<xsl:import href="ISecurityTokenService.cs.xsl"/>
<xsl:import href="StsService.csproj.xsl"/>
<xsl:import href="RequestSecurityToken.cs.xsl"/>
<xsl:import href="RequestSecurityTokenBase.cs.xsl"/>
<xsl:import href="RequestSecurityTokenResponse.cs.xsl"/>
<xsl:import href="SecurityTokenService.cs.xsl"/>
<xsl:import href="UserProfileService.cs.xsl"/>

<xsl:import href="PasswordHash.cs.xsl"/>

<xsl:template name="generate.sts.service">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="StsAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="StsResources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/Properties/Resources.resx" method="text">
<xsl:call-template name="StsResources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/Constants.cs" method="text">
<xsl:call-template name="StsConstants.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/ISecurityTokenService.cs" method="text">
<xsl:call-template name="StsISecurityTokenService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/RequestSecurityToken.cs" method="text">
<xsl:call-template name="StsRequestSecurityToken.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/RequestSecurityTokenBase.cs" method="text">
<xsl:call-template name="StsRequestSecurityTokenBase.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/RequestSecurityTokenResponse.cs" method="text">
<xsl:call-template name="StsRequestSecurityTokenResponse.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/SecurityTokenService.cs" method="text">
<xsl:call-template name="StsSecurityTokenService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/UserProfileService.cs" method="text">
<xsl:call-template name="StsUserProfileService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/PasswordHash.cs" method="text">
<xsl:call-template name="StsPasswordHash.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/ServiceTokenCollection.cs" method="text">
<xsl:call-template name="StsServiceTokenCollection.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/ServiceTokenConfiguration.cs" method="text">
<xsl:call-template name="StsServiceTokenConfiguration.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/STSConfiguration.cs" method="text">
<xsl:call-template name="StsSTSConfiguration.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/StsService.csproj" method="text">
<xsl:call-template name="StsService.csproj">
		<xsl:with-param name="LoggingNamespaceName" select="$LoggingNamespaceName"/>
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/STSTokenIssuerConfiguration.cs" method="text">
<xsl:call-template name="StsSTSTokenIssuerConfiguration.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsService/STSUserNameValidator.cs" method="text">
<xsl:call-template name="StsSTSUserNameValidator.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

</xsl:template>
</xsl:stylesheet>