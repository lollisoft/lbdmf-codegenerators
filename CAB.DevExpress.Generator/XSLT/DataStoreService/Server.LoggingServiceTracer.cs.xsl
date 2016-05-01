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

<xsl:template name="Server.LoggingServiceTracer.cs">
<xsl:param name="LoggingVendorName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using <xsl:value-of select="$LoggingVendorName"/>.Common.Logging.Interfaces;
using <xsl:value-of select="$LoggingVendorName"/>.Common.Logging.Trace;
using <xsl:value-of select="$LoggingVendorName"/>.DatabaseLogging.ServiceInterfaces;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.ServiceModel;
using System.Text;

namespace <xsl:value-of select="$ApplicationName"/>DataStoreService
{
    public class LoggingServiceTracer : IDatabaseTracer
    {
        public LoggingServiceTracer()
        {
            // Use this to add trace forwarding to the backend. Otherwise only explicite calls to this instance get forwarded.
            DatabaseTracerFactory.SetTracer(this);
        }

       
        public LogMessageReply LogMessage(LogMessageRequest request)
        {
            using (var serviceFactory = new ChannelFactory&lt;ILoggingService&gt;("LoggingServiceEndpoint"))
            {
                try
                {
                    ILoggingService profileService = serviceFactory.CreateChannel();

                    var reply = profileService.LogMessage(request);

                    serviceFactory.Close();

                    return reply;
                }
                catch (Exception e)
                {
                    //TODO: Caller must validate result. Here should only be some logs.
                    //XtraMessageBox.Show("Change password failed: " + e.Message, "Error");
                }
                finally
                {
                    // SOA with .NET &amp; Windows Azure - ISBN 0-13-158231-3, page 817
                    // Close may also throw, thus finally cleanup with Abort.
                    if (serviceFactory.State != CommunicationState.Closed)
                    {
                        serviceFactory.Abort();
                    }
                }

                return null;
            }
        }

        public void TraceMessage(string message)
        {
            TraceMessage(message, TraceEventType.Verbose);
        }

        public void TraceMessage(string message, TraceEventType eventType)
        {
            LogMessageReply reply = LogMessage(new LogMessageRequest
            {
                ApplicationId = 1,
                DeploymentEnvironmentId = 1,
                MachineId = 1,
                EventType = eventType,
                Message = message
            });

            if (reply == null)
            {
                System.Diagnostics.TraceSource traceFailureTracer = new System.Diagnostics.TraceSource("TraceFailureTracer");

                traceFailureTracer.TraceEvent(System.Diagnostics.TraceEventType.Error, 1, "Failed to contact logging service. Message: " + message);
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>