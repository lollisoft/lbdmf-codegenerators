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
<xsl:import href="exsl.xsl"/>

<xsl:template name="SyncFusionSmartClient.sln">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>

Microsoft Visual Studio Solution File, Format Version 12.00
# Visual Studio 2012
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "Shell", "Shell\Shell.csproj", "{9FB887FE-51D1-4FC5-8EBF-A0AA1ECA8EBA}"
	ProjectSection(ProjectDependencies) = postProject
		{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5} = {F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}
	EndProjectSection
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "Syncfusion.CAB.WinForms_2012", "..\..\Blocks\Syncfusion.CAB.WinForms\Syncfusion.CAB.WinForms_2012.csproj", "{F90DF0E6-DBF9-49D7-9E52-41D895DEE1C5}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "ShellCommon", "ShellCommon\ShellCommon.csproj", "{68DFD63F-8052-4A7D-BCC5-D442CBEFAF05}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$ApplicationName"/>.Module", "<xsl:value-of select="$ApplicationName"/>.Module\<xsl:value-of select="$ApplicationName"/>.Module.csproj", "{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$ApplicationName"/>.Common", "<xsl:value-of select="$ApplicationName"/>.Common\<xsl:value-of select="$ApplicationName"/>.Common.csproj", "{94E49FF0-4973-482E-9956-4D163090AE90}"
EndProject
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$ApplicationName"/>.Service", "<xsl:value-of select="$ApplicationName"/>.Service\<xsl:value-of select="$ApplicationName"/>.Service.csproj", "{81A0BA84-D20A-4786-8B5C-ACE9BE5E6EFE}"
EndProject
Global
	GlobalSection(SolutionConfigurationPlatforms) = preSolution
		Debug|Any CPU = Debug|Any CPU
		Release|Any CPU = Release|Any CPU
	EndGlobalSection
	GlobalSection(ProjectConfigurationPlatforms) = postSolution
		{9FB887FE-51D1-4FC5-8EBF-A0AA1ECA8EBA}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{9FB887FE-51D1-4FC5-8EBF-A0AA1ECA8EBA}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{9FB887FE-51D1-4FC5-8EBF-A0AA1ECA8EBA}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{9FB887FE-51D1-4FC5-8EBF-A0AA1ECA8EBA}.Release|Any CPU.Build.0 = Release|Any CPU
		{F90DF0E6-DBF9-49D7-9E52-41D895DEE1C5}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{F90DF0E6-DBF9-49D7-9E52-41D895DEE1C5}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{F90DF0E6-DBF9-49D7-9E52-41D895DEE1C5}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{F90DF0E6-DBF9-49D7-9E52-41D895DEE1C5}.Release|Any CPU.Build.0 = Release|Any CPU
		{68DFD63F-8052-4A7D-BCC5-D442CBEFAF05}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{68DFD63F-8052-4A7D-BCC5-D442CBEFAF05}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{68DFD63F-8052-4A7D-BCC5-D442CBEFAF05}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{68DFD63F-8052-4A7D-BCC5-D442CBEFAF05}.Release|Any CPU.Build.0 = Release|Any CPU
		{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{F0556DE5-6176-4CCE-A4F9-C55C6CCDC6C5}.Release|Any CPU.Build.0 = Release|Any CPU
		{94E49FF0-4973-482E-9956-4D163090AE90}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{94E49FF0-4973-482E-9956-4D163090AE90}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{94E49FF0-4973-482E-9956-4D163090AE90}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{94E49FF0-4973-482E-9956-4D163090AE90}.Release|Any CPU.Build.0 = Release|Any CPU
		{81A0BA84-D20A-4786-8B5C-ACE9BE5E6EFE}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{81A0BA84-D20A-4786-8B5C-ACE9BE5E6EFE}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{81A0BA84-D20A-4786-8B5C-ACE9BE5E6EFE}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{81A0BA84-D20A-4786-8B5C-ACE9BE5E6EFE}.Release|Any CPU.Build.0 = Release|Any CPU
	EndGlobalSection
	GlobalSection(SolutionProperties) = preSolution
		HideSolutionNode = FALSE
	EndGlobalSection
EndGlobal

</xsl:template>
</xsl:stylesheet>