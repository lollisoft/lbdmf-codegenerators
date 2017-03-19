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

<!-- 48dc066c-97cc-4512-8fa3-52bbe195e075 -->

<xsl:template name="DataStoreServiceProduct.wxs">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="ProductCode"/>
<xsl:param name="ProductVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="UpgradeCode"/>&lt;?xml version="1.0" encoding="UTF-8"?&gt;
&lt;Wix xmlns="http://schemas.microsoft.com/wix/2006/wi"&gt;
	&lt;!-- 
	Please specify application parameters for the Product Id (ProductCode), UpgradeCode (UpgradeCode) and Version (ProductVersion).
	Values in brackets are the parameter names. Do never change the UpgradeCode! If you increase the version, please create a new
	ProductCode.
	--&gt;
	&lt;Product Id="<xsl:value-of select="$ProductCode"/>" Name="<xsl:value-of select="$ApplicationName"/>Service" Language="1033" Version="<xsl:value-of select="$ProductVersion"/>" Manufacturer="Lollisoft Software Development" UpgradeCode="<xsl:value-of select="$UpgradeCode"/>"&gt;
		&lt;Package InstallerVersion="200" Compressed="yes" InstallScope="perMachine" /&gt;

		&lt;MajorUpgrade DowngradeErrorMessage="A newer version of [ProductName] is already installed." /&gt;
		&lt;MediaTemplate EmbedCab="yes" /&gt;

		&lt;Feature Id="ProductFeature" Title="<xsl:value-of select="$ApplicationName"/>Service" Level="1"&gt;
			&lt;ComponentGroupRef Id="ProductComponents" /&gt;
		&lt;/Feature&gt;
	&lt;/Product&gt;

	&lt;Fragment&gt;
		&lt;Directory Id="TARGETDIR" Name="SourceDir"&gt;
			&lt;Directory Id="ProgramFilesFolder"&gt;
				&lt;Directory Id="INSTALLFOLDER" Name="<xsl:value-of select="$ApplicationName"/>Service" /&gt;
			&lt;/Directory&gt;
		&lt;/Directory&gt;
	&lt;/Fragment&gt;

	&lt;Fragment&gt;
		&lt;ComponentGroup Id="ProductComponents" Directory="INSTALLFOLDER"&gt;			
			&lt;Component Id="ProductComponent" Guid="{D5D256B4-9D03-4DDF-94EC-E984C3B13009}"&gt;
				&lt;!--&lt;File Id="Insert dll name" Name="Insert dll name again" Source="Insert path to dll" Vital="yes" KeyPath="no" DiskId="1"/&gt;--&gt;
        &lt;File Id="<xsl:value-of select="$ApplicationName"/>DataStoreService.exe" Name="<xsl:value-of select="$ApplicationName"/>DataStoreService.exe" Source="..\bin\<xsl:value-of select="$ApplicationName"/>DataStoreService.exe" Vital="yes" KeyPath="yes"/&gt;
        &lt;File Id="<xsl:value-of select="$ApplicationName"/>Common.dll" Name="<xsl:value-of select="$ApplicationName"/>Common.dll" Source="..\bin\<xsl:value-of select="$ApplicationName"/>Common.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.dll" Name="<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.dll" Source="..\bin\<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.dll" Name="<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.dll" Source="..\bin\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="Microsoft.Practices.CompositeUI.dll" Name="Microsoft.Practices.CompositeUI.dll" Source="..\bin\Microsoft.Practices.CompositeUI.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="Microsoft.Practices.ObjectBuilder.dll" Name="Microsoft.Practices.ObjectBuilder.dll" Source="..\bin\Microsoft.Practices.ObjectBuilder.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="<xsl:value-of select="$ApplicationName"/>DataStoreService.exe.config" Name="<xsl:value-of select="$ApplicationName"/>DataStoreService.exe.config" Source="..\bin\<xsl:value-of select="$ApplicationName"/>DataStoreService.exe.config" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Name="DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Source="..\bin\DevExpress.Data.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Name="DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Source="..\bin\DevExpress.Xpo.<xsl:value-of select="$DevExpressFileVersion"/>.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="Microsoft.IdentityModel.dll" Name="Microsoft.IdentityModel.dll" Source="..\..\..\Lib\Microsoft.IdentityModel.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="System.Data.SQLite" Name="System.Data.SQLite.dll" Source="..\..\..\Lib\System.Data.SQLite.32Bit.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="System.Data.SQLite.32Bit" Name="System.Data.SQLite.32Bit.dll" Source="..\..\..\Lib\System.Data.SQLite.32Bit.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;File Id="System.Data.SQLite.64Bit" Name="System.Data.SQLite.64Bit.dll" Source="..\..\..\Lib\System.Data.SQLite.64Bit.dll" Vital="yes" KeyPath="no"/&gt;
        &lt;ServiceInstall
					Id="ServiceInstaller"
					Type="ownProcess"
					Vital="yes"
					Name="<xsl:value-of select="$ApplicationName"/>Service"
					DisplayName="<xsl:value-of select="$ApplicationName"/>Service"
					Description="This datastore service provides the <xsl:value-of select="$ApplicationName"/> application data"
					Start="auto"
					Account="LocalSystem"
					ErrorControl="ignore"
					Interactive="no"
              &gt;
				&lt;/ServiceInstall&gt;
				&lt;ServiceControl Id="StartService" Start="install" Stop="both" Remove="uninstall" Name="<xsl:value-of select="$ApplicationName"/>Service" Wait="yes" /&gt;
			&lt;/Component&gt;

		&lt;/ComponentGroup&gt;
	&lt;/Fragment&gt;
&lt;/Wix&gt;
</xsl:template>
</xsl:stylesheet>