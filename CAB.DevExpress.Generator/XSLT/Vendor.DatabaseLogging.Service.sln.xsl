<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
 - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of .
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
<xsl:import href="exsl.xsl"/>

<xsl:template name="Vendor.DatabaseLogging.Service.sln">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="LoggingService"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>Microsoft Visual Studio Solution File, Format Version <xsl:value-of select="$VSVersion"/>
# Visual Studio <xsl:value-of select="$VSVersionYear"/><xsl:if test="$LoggingService='generate'">
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceHost", "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceHost\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceHost.csproj", "{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Common", "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Common\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Common.csproj", "{5461523C-4DCE-4672-BC72-7F0C99501F43}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Service", "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Service\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Service.csproj", "{3D1741E0-1390-4E3A-B253-B09A291D5429}"
	ProjectSection(ProjectDependencies) = postProject
		{5461523C-4DCE-4672-BC72-7F0C99501F43} = {5461523C-4DCE-4672-BC72-7F0C99501F43}
	EndProjectSection
EndProject
Project("{930C7802-8A8C-48F9-8165-68863BCCD9DD}") = "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceSetup", "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceSetup\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceSetup.wixproj", "{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}"
	ProjectSection(ProjectDependencies) = postProject
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5} = {D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}
		{5461523C-4DCE-4672-BC72-7F0C99501F43} = {5461523C-4DCE-4672-BC72-7F0C99501F43}
		{3D1741E0-1390-4E3A-B253-B09A291D5429} = {3D1741E0-1390-4E3A-B253-B09A291D5429}
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6} = {B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}
	EndProjectSection
EndProject
</xsl:if>
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces", "<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces\<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces.csproj", "{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}"
EndProject
Global
	GlobalSection(SolutionConfigurationPlatforms) = preSolution
		Debug|Any CPU = Debug|Any CPU
		Debug|Mixed Platforms = Debug|Mixed Platforms
		Debug|x86 = Debug|x86
		Release|Any CPU = Release|Any CPU
		Release|Mixed Platforms = Release|Mixed Platforms
		Release|x86 = Release|x86
	EndGlobalSection
	GlobalSection(ProjectConfigurationPlatforms) = postSolution
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Debug|Mixed Platforms.ActiveCfg = Debug|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Debug|Mixed Platforms.Build.0 = Debug|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Debug|x86.ActiveCfg = Debug|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Release|Any CPU.Build.0 = Release|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Release|Mixed Platforms.ActiveCfg = Release|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Release|Mixed Platforms.Build.0 = Release|Any CPU
		{B88254EB-B64E-4DE4-9A63-60B5FA5B69E6}.Release|x86.ActiveCfg = Release|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Debug|Mixed Platforms.ActiveCfg = Debug|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Debug|Mixed Platforms.Build.0 = Debug|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Debug|x86.ActiveCfg = Debug|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Release|Any CPU.Build.0 = Release|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Release|Mixed Platforms.ActiveCfg = Release|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Release|Mixed Platforms.Build.0 = Release|Any CPU
		{5461523C-4DCE-4672-BC72-7F0C99501F43}.Release|x86.ActiveCfg = Release|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Debug|Mixed Platforms.ActiveCfg = Debug|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Debug|Mixed Platforms.Build.0 = Debug|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Debug|x86.ActiveCfg = Debug|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Release|Any CPU.Build.0 = Release|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Release|Mixed Platforms.ActiveCfg = Release|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Release|Mixed Platforms.Build.0 = Release|Any CPU
		{D4E85C0C-1F75-4DD3-B502-8BE5D9F454B5}.Release|x86.ActiveCfg = Release|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Debug|Mixed Platforms.ActiveCfg = Debug|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Debug|Mixed Platforms.Build.0 = Debug|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Debug|x86.ActiveCfg = Debug|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Release|Any CPU.Build.0 = Release|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Release|Mixed Platforms.ActiveCfg = Release|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Release|Mixed Platforms.Build.0 = Release|Any CPU
		{3D1741E0-1390-4E3A-B253-B09A291D5429}.Release|x86.ActiveCfg = Release|Any CPU
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Debug|Any CPU.ActiveCfg = Debug|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Debug|Mixed Platforms.ActiveCfg = Debug|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Debug|Mixed Platforms.Build.0 = Debug|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Debug|x86.ActiveCfg = Debug|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Debug|x86.Build.0 = Debug|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Release|Any CPU.ActiveCfg = Release|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Release|Mixed Platforms.ActiveCfg = Release|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Release|Mixed Platforms.Build.0 = Release|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Release|x86.ActiveCfg = Release|x86
		{2DDAC4A9-A8B4-4242-8EFC-3D5BB444EE50}.Release|x86.Build.0 = Release|x86
	EndGlobalSection
	GlobalSection(SolutionProperties) = preSolution
		HideSolutionNode = FALSE
	EndGlobalSection
EndGlobal
</xsl:template>
</xsl:stylesheet>