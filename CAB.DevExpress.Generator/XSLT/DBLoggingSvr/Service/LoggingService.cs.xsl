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

<xsl:template name="LoggingService.cs">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingVendorName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using DatabaseLoggingCommon.XPO;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using System;
using System.Collections.Generic;
using System.Linq;
using System.ServiceModel;
using System.Text;
using System.Threading.Tasks;
using <xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.ServiceInterfaces;

namespace <xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.Service
{
    public class LoggingService : ILoggingService
    {
        public LogMessageReply LogMessage(LogMessageRequest request)
        {
            try
            {
                var reply = new LogMessageReply();

                XPCollection&lt;Application&gt; collApps = new XPCollection&lt;Application&gt;();

                Application app = collApps.FirstOrDefault(a =&gt; a.ID == request.ApplicationId);

                if (app == null)
                    return reply;

                XPCollection&lt;Machine&gt; collHost = new XPCollection&lt;Machine&gt;();

                Machine host = collHost.FirstOrDefault(a =&gt; a.ID == request.MachineId);

                if (host == null)
                    return reply;

                LogEntry entry = new LogEntry();

                entry._Severity = (int) request.EventType;
                entry._When = DateTime.Now;
                entry.Application = app;
                entry.Machine = host;
                entry._Message = request.Message;
                entry.Save();


                return reply;
            }
            catch (Exception ex)
            {
                throw new FaultException("Failed to log the message.");
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>