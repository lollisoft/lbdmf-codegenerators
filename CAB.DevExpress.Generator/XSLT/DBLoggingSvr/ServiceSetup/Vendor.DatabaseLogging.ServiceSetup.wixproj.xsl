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

<xsl:template name="Vendor.DatabaseLogging.ServiceSetup.wixproj">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="ProductVersion"/>
<xsl:param name="SUPPORT_BROKERED_AUTH"/>
<xsl:param name="StsBaseAddress"/>
<xsl:param name="DataStoreBaseAddress"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project ToolsVersion="4.0" DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003"&gt;
  &lt;PropertyGroup&gt;
    &lt;Configuration Condition=" '$(Configuration)' == '' "&gt;Debug&lt;/Configuration&gt;
    &lt;Platform Condition=" '$(Platform)' == '' "&gt;x86&lt;/Platform&gt;
    &lt;ProductVersion&gt;3.6&lt;/ProductVersion&gt;
    &lt;ProjectGuid&gt;2ddac4a9-a8b4-4242-8efc-3d5bb444ee50&lt;/ProjectGuid&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;OutputName&gt;<xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceSetup.<xsl:value-of select="$ProductVersion"/>&lt;/OutputName&gt;
    &lt;OutputType&gt;Package&lt;/OutputType&gt;
    &lt;WixTargetsPath Condition=" '$(WixTargetsPath)' == '' AND '$(MSBuildExtensionsPath32)' != '' "&gt;$(MSBuildExtensionsPath32)\Microsoft\WiX\v3.x\Wix.targets&lt;/WixTargetsPath&gt;
    &lt;WixTargetsPath Condition=" '$(WixTargetsPath)' == '' "&gt;$(MSBuildExtensionsPath)\Microsoft\WiX\v3.x\Wix.targets&lt;/WixTargetsPath&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|x86' "&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;IntermediateOutputPath&gt;obj\$(Configuration)\&lt;/IntermediateOutputPath&gt;
    &lt;DefineConstants&gt;Debug&lt;/DefineConstants&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|x86' "&gt;
    &lt;OutputPath&gt;..\bin\&lt;/OutputPath&gt;
    &lt;IntermediateOutputPath&gt;obj\$(Configuration)\&lt;/IntermediateOutputPath&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Compile Include="Product.wxs" /&gt;
  &lt;/ItemGroup&gt;
  &lt;Import Project="$(WixTargetsPath)" /&gt;
  &lt;!--
	To modify your build process, add your task inside one of the targets below and uncomment it.
	Other similar extension points exist, see Wix.targets.
	&lt;Target Name="BeforeBuild"&gt;
	&lt;/Target&gt;
	&lt;Target Name="AfterBuild"&gt;
	&lt;/Target&gt;
	--&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>