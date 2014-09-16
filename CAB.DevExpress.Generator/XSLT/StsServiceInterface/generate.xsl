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

<xsl:import href="StsServiceInterfaces.csproj.xsl"/>
<xsl:import href="IUserProfileService.cs.xsl"/>

<xsl:import href="ChangePasswordRequest.cs.xsl"/>
<xsl:import href="ChangePasswordReply.cs.xsl"/>

<xsl:import href="RequestAccountRequest.cs.xsl"/>
<xsl:import href="RequestAccountReply.cs.xsl"/>

<xsl:import href="ResetPasswordRequest.cs.xsl"/>
<xsl:import href="ResetPasswordReply.cs.xsl"/>

<xsl:template name="generate.sts.service.interfaces">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="DataStoreBaseAddress"/><xsl:param name="StsBaseAddress"/><xsl:param name="ServiceNamespace"/>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="StsAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/Properties/Resources.Designer.cs" method="text">
<xsl:call-template name="StsResources.Designer.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/Properties/Resources.resx" method="text">
<xsl:call-template name="StsResources.resx">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/IUserProfileService.cs" method="text">
<xsl:call-template name="StsIUserProfileService.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="ServiceNamespace" select="$ServiceNamespace"/>	
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/RequestAccountRequest.cs" method="text">
<xsl:call-template name="RequestAccountRequest.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/RequestAccountReply.cs" method="text">
<xsl:call-template name="RequestAccountReply.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/ResetPasswordRequest.cs" method="text">
<xsl:call-template name="ResetPasswordRequest.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/ResetPasswordReply.cs" method="text">
<xsl:call-template name="ResetPasswordReply.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/ChangePasswordRequest.cs" method="text">
<xsl:call-template name="ChangePasswordRequest.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/ChangePasswordReply.cs" method="text">
<xsl:call-template name="ChangePasswordReply.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceInterfaces/StsServiceInterfaces.csproj" method="text">
<xsl:call-template name="StsServiceInterfaces.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

</xsl:template>
</xsl:stylesheet>