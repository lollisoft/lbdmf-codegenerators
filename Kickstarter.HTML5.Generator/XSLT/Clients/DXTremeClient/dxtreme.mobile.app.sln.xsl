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


<xsl:template name="dxtreme.mobile.app.sln">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>

Microsoft Visual Studio Solution File, Format Version <xsl:value-of select="$VSVersion"/>
# Visual Studio <xsl:value-of select="$VSVersionYear"/>
Project("{1B19158F-E398-40A6-8E3B-350508E125F1}") = "DXTremeClient.Shared", "DXTremeClient.Shared\DXTremeClient.Shared.dxjsproj", "{FAFC9CAB-5321-44CE-878D-76D62AEDDF01}"
EndProject
Project("{1B19158F-E398-40A6-8E3B-350508E125F1}") = "DXTremeClient.Mobile", "DXTremeClient.Mobile\DXTremeClient.Mobile.dxjsproj", "{C8C7E3F8-44E2-491C-A245-813A1CB1B281}"
EndProject
Global
	GlobalSection(SolutionConfigurationPlatforms) = preSolution
		Debug|x86 = Debug|x86
		Release|x86 = Release|x86
	EndGlobalSection
	GlobalSection(ProjectConfigurationPlatforms) = postSolution
		{FAFC9CAB-5321-44CE-878D-76D62AEDDF01}.Debug|x86.ActiveCfg = Debug|x86
		{FAFC9CAB-5321-44CE-878D-76D62AEDDF01}.Debug|x86.Build.0 = Debug|x86
		{FAFC9CAB-5321-44CE-878D-76D62AEDDF01}.Release|x86.ActiveCfg = Release|x86
		{FAFC9CAB-5321-44CE-878D-76D62AEDDF01}.Release|x86.Build.0 = Release|x86
		{C8C7E3F8-44E2-491C-A245-813A1CB1B281}.Debug|x86.ActiveCfg = Debug|x86
		{C8C7E3F8-44E2-491C-A245-813A1CB1B281}.Debug|x86.Build.0 = Debug|x86
		{C8C7E3F8-44E2-491C-A245-813A1CB1B281}.Release|x86.ActiveCfg = Release|x86
		{C8C7E3F8-44E2-491C-A245-813A1CB1B281}.Release|x86.Build.0 = Release|x86
	EndGlobalSection
	GlobalSection(SolutionProperties) = preSolution
		HideSolutionNode = FALSE
	EndGlobalSection
EndGlobal
</xsl:template>
</xsl:stylesheet>
