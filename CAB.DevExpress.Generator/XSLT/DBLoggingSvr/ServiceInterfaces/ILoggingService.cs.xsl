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
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="ILoggingService.cs">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="W3CNamespaceURI"/><!-- Taken from Web Service Contract Design and Versioning (p.94)-->
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.ServiceModel;
using System.Text;
using System.Threading.Tasks;

namespace <xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces
{
    /// &lt;summary&gt;
    /// This service provides basic user self service functionality, such as changing the password and
    /// editing the profile data.
    /// &lt;/summary&gt;
    [ServiceContract(Namespace = "<xsl:value-of select="$W3CNamespaceURI"/>")]
    public interface ILoggingService
    {
        [OperationContract(Action = "LogMessageRequest", IsOneWay=true)]
        void LogMessage(LogMessageRequest request);
    }
}
</xsl:template>
</xsl:stylesheet>