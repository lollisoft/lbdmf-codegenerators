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
<xsl:import href="Authentication/Applications.cs.xsl"/>
<xsl:import href="Authentication/Applications_ApprovedAudiences.cs.xsl"/>
<xsl:import href="Authentication/SecurityUsers.cs.xsl"/>
<xsl:import href="Authentication/SecurityUsers_ApprovedAudiences.cs.xsl"/>
<xsl:import href="Authentication/ApprovedAudiences.cs.xsl"/>
<xsl:import href="StsSecurity.csproj.xsl"/>

<xsl:template name="generate.sts.servicesecurity">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DataStoreBaseAddress"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Properties/AssemblyInfo.cs" method="text">
<xsl:call-template name="StsSecurityAssemblyInfo.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/StsSecurity.csproj" method="text">
<xsl:call-template name="StsSecurity.csproj">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
		<xsl:with-param name="DataStoreBaseAddress" select="$DataStoreBaseAddress"/>
		<xsl:with-param name="StsBaseAddress" select="$StsBaseAddress"/>
		<xsl:with-param name="DevExpressVersion" select="$DEVExpressVersion"/>
		<xsl:with-param name="DevExpressFileVersion" select="$DEVExpressFileVersion"/>
</xsl:call-template>
</exsl:document>




<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Authentication/Applications.cs" method="text">
<xsl:call-template name="StsApplications.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>

<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Authentication/Applications_ApprovedAudiences.cs" method="text">
<xsl:call-template name="StsApplications_ApprovedAudiences.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>




<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Authentication/SecurityUsers.cs" method="text">
<xsl:call-template name="StsSecurityUsers.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Authentication/SecurityUsers_ApprovedAudiences.cs" method="text">
<xsl:call-template name="SecurityUsers_ApprovedAudiences.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


<exsl:document href="DevExpressSmartClient/{$ApplicationName}/StsServiceSecurity/Authentication/ApprovedAudiences.cs" method="text">
<xsl:call-template name="ApprovedAudiences.cs">
		<xsl:with-param name="ApplicationID" select="//lbDMF/@applicationid"/>
		<xsl:with-param name="ApplicationName" select="$ApplicationName"/>
</xsl:call-template>
</exsl:document>


</xsl:template>
</xsl:stylesheet>