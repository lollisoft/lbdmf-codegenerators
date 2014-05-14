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

<xsl:template name="ServiceApp.config">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>&lt;?xml version="1.0" encoding="utf-8" ?&gt;
&lt;configuration&gt;
  
&lt;system.diagnostics&gt;
  &lt;trace autoflush="true" indentsize="4"&gt;
    &lt;listeners&gt;
      &lt;add name="<xsl:value-of select="$ApplicationName"/>ServiceListener" type="System.Diagnostics.TextWriterTraceListener" initializeData="Service.log" /&gt;
      &lt;remove name="Default" /&gt;
    &lt;/listeners&gt;
  &lt;/trace&gt;
&lt;/system.diagnostics&gt;

  &lt;appSettings&gt;
    &lt;add key="DataStoreSecurityMode" value="Transport"/&gt;
    &lt;add key="DataStoreHost" value="localhost"/&gt;
    &lt;add key="DataStorePort" value="49381"/&gt;
    &lt;add key="IncludeExceptionDetailInFaults" value="false"/&gt;
    &lt;add key="CertLoc" value="LocalComputer"/&gt;
    &lt;add key="CertGroup" value="My"/&gt;
    &lt;add key="Fingerprint" value="25 48 30 8a 11 01 e2 77 7b 5e f2 77 83 53 51 6a 72 2d d6 4e"/&gt;
  &lt;/appSettings&gt;

  &lt;startup useLegacyV2RuntimeActivationPolicy="true"&gt;
    &lt;supportedRuntime version="v4.0"/&gt;
  &lt;/startup&gt;

&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>