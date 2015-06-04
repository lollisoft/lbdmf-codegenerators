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
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="DXTremeClient.Shared.dxjsproj"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;Project DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003"&gt;
  &lt;PropertyGroup&gt;
    &lt;SchemaVersion&gt;2.0&lt;/SchemaVersion&gt;
    &lt;ProjectGuid&gt;fafc9cab-5321-44ce-878d-76d62aeddf01&lt;/ProjectGuid&gt;
    &lt;AutoAssignPort&gt;True&lt;/AutoAssignPort&gt;
    &lt;RunInSimulator&gt;True&lt;/RunInSimulator&gt;
    &lt;ApplicationPage&gt;app.html&lt;/ApplicationPage&gt;
    &lt;Name&gt;Shared&lt;/Name&gt;
    &lt;RootNamespace&gt;Shared&lt;/RootNamespace&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)' == 'Debug' "&gt;
    &lt;DebugSymbols&gt;true&lt;/DebugSymbols&gt;
    &lt;OutputPath&gt;bin\Debug\&lt;/OutputPath&gt;
  &lt;/PropertyGroup&gt;
  &lt;PropertyGroup Condition=" '$(Configuration)' == 'Release' "&gt;
    &lt;DebugSymbols&gt;false&lt;/DebugSymbols&gt;
    &lt;OutputPath&gt;bin\Release\&lt;/OutputPath&gt;
  &lt;/PropertyGroup&gt;
  &lt;ItemGroup&gt;
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
    &lt;Content Include="data\<xsl:value-of select="$FormularName"/>-view-model.js"&gt;
      &lt;SubType&gt;Content&lt;/SubType&gt;
    &lt;/Content&gt;
</xsl:for-each>
    &lt;Content Include="data\db.js" /&gt;
    &lt;Content Include="dxtremeclient.shared.config.js"&gt;
      &lt;SubType&gt;Content&lt;/SubType&gt;
    &lt;/Content&gt;
    &lt;Content Include="images\logo.png" /&gt;
    &lt;Content Include="js\globalize.js" /&gt;
    &lt;Content Include="js\jquery-1.10.2.min.js" /&gt;
    &lt;Content Include="js\knockout-3.0.0.js" /&gt;
    &lt;Content Include="views\about.html" /&gt;
  &lt;/ItemGroup&gt;
  &lt;ItemGroup&gt;
    &lt;Folder Include="data\" /&gt;
    &lt;Folder Include="images\" /&gt;
    &lt;Folder Include="js\" /&gt;
    &lt;Folder Include="views\" /&gt;
  &lt;/ItemGroup&gt;
  &lt;Import Project="$(MSBuildToolsPath)\Microsoft.Common.targets" /&gt;
  &lt;Target Name="Build"&gt;
    &lt;!--
    &lt;Message Text="'$(MSBuildToolsPath)'"&gt;&lt;/Message&gt;
    --&gt;
    &lt;Message Text="Build JSProject '$(MSBuildProjectFile)':" Importance="high"&gt;
    &lt;/Message&gt;
    &lt;Message Text="Copying refenecses to output dir..." Importance="high" /&gt;
    &lt;MSBuild Targets="Build" Projects="@(ProjectReference)" Properties="OutputPath=$([System.IO.Path]::GetFullPath('$(OutputPath)'))"&gt;
    &lt;/MSBuild&gt;
    &lt;Message Text="Copying files to output dir..." Importance="high" /&gt;
    &lt;Copy SourceFiles="@(Content)" DestinationFiles="@(Content-&gt;'$(OutputPath)%(RelativeDir)%(Filename)%(Extension)')" /&gt;
    &lt;Message Text="Finished Build JSProject '$(MSBuildProjectFile)'." Importance="high"&gt;
    &lt;/Message&gt;
  &lt;/Target&gt;
  &lt;Target Name="CreateManifestResourceNames" Condition="'@(ResxWithNoCulture)@(ResxWithCulture)@(NonResxWithNoCulture)@(NonResxWithCulture)'!=''" /&gt;
  &lt;Target Name="Rebuild" DependsOnTargets="Clean;Build"&gt;
  &lt;/Target&gt;
  &lt;Target Name="Clean"&gt;
    &lt;!--
    &lt;Message Text="Cleaning Output files..." Importance="high" /&gt;
    &lt;Delete Files="@([System.IO.Path]::GetFullPath('$(OutputPath)'))" /&gt;
    --&gt;
    &lt;Message Text="Cleaning Output dir ($([System.IO.Path]::GetFullPath('$(OutputPath)')))..." Importance="high" /&gt;
    &lt;RemoveDir Directories="$([System.IO.Path]::GetFullPath('$(OutputPath)'))" /&gt;
  &lt;/Target&gt;
&lt;/Project&gt;
</xsl:template>
</xsl:stylesheet>