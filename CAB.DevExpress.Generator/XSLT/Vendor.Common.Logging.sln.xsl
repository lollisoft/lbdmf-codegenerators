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

<xsl:template name="Vendor.Common.Logging.sln">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>Microsoft Visual Studio Solution File, Format Version <xsl:value-of select="$VSVersion"/>
# Visual Studio <xsl:value-of select="$VSVersionYear"/>
Project("{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}") = "<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging", "<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging\<xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.csproj", "{3651825F-57E9-4679-96D1-DBE5C1B99651}"
EndProject
Global
	GlobalSection(SolutionConfigurationPlatforms) = preSolution
		Debug|Any CPU = Debug|Any CPU
		Release|Any CPU = Release|Any CPU
	EndGlobalSection
	GlobalSection(ProjectConfigurationPlatforms) = postSolution
		{3651825F-57E9-4679-96D1-DBE5C1B99651}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
		{3651825F-57E9-4679-96D1-DBE5C1B99651}.Debug|Any CPU.Build.0 = Debug|Any CPU
		{3651825F-57E9-4679-96D1-DBE5C1B99651}.Release|Any CPU.ActiveCfg = Release|Any CPU
		{3651825F-57E9-4679-96D1-DBE5C1B99651}.Release|Any CPU.Build.0 = Release|Any CPU
	EndGlobalSection
	GlobalSection(SolutionProperties) = preSolution
		HideSolutionNode = FALSE
	EndGlobalSection
EndGlobal
</xsl:template>
</xsl:stylesheet>