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

<xsl:template name="MessagePerformanceMonitor.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="LastPublishVersion"/>
<xsl:param name="PublisherName"/>
<xsl:param name="SupportUrl"/>
<xsl:param name="ManifestCertificateThumbprint"/>
<xsl:param name="ManifestKeyFile"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/><xsl:param name="USE_XPO"/><xsl:param name="DB_ENGINE"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.ServiceModel;
using System.ServiceModel.Channels;
using System.ServiceModel.Description;
using System.ServiceModel.Dispatcher;
using System.Diagnostics;
using System.Collections.Concurrent;

namespace ShellCommon
{
    public class MessagePerformanceMonitor : IDispatchMessageInspector, IClientMessageInspector
    {
        Stopwatch sw = new Stopwatch();

        private ConcurrentDictionary&lt;Guid, PerformanceMeasurePoint&gt; PerformanceMeasures = new ConcurrentDictionary&lt;Guid, PerformanceMeasurePoint&gt;();
   
        #region IDispatchMessageInspector Members

        public object AfterReceiveRequest(ref Message request, IClientChannel channel,
            InstanceContext instanceContext)
        {
            //request = TraceMessage(request.CreateBufferedCopy(int.MaxValue));
            return null;
        }

        public void BeforeSendReply(ref Message reply, object correlationState)
        {
            //reply = TraceMessage(reply.CreateBufferedCopy(int.MaxValue));
        }

        #endregion

        #region IClientMessageInspector Members

        public void AfterReceiveReply(ref Message reply, object correlationState)
        {
            //reply = TraceMessage(reply.CreateBufferedCopy(int.MaxValue));

            TimeSpan operationElapsed = sw.Elapsed;

            if (correlationState != null &amp;&amp; correlationState is Guid)
            {
                Guid perfCorrelation = (Guid)correlationState;

                PerformanceMeasurePoint pm = null;

                if (PerformanceMeasures.TryGetValue(perfCorrelation, out pm))
                {
                    pm.OperationEnd = operationElapsed;
                    pm.OperationDuration = pm.OperationEnd - pm.OperationStart;
                }
            }
        }

        public object BeforeSendRequest(ref Message request, IClientChannel channel)
        {
            //request = TraceMessage(request.CreateBufferedCopy(int.MaxValue));

            Guid correlationId = Guid.NewGuid();

            PerformanceMeasurePoint pm = new PerformanceMeasurePoint();

            pm.OperationName = request.Headers.Action;

            PerformanceMeasures.TryAdd(correlationId, pm);

            pm.CorrelationId = correlationId;

            MessageHeader perfHeader = MessageHeader.CreateHeader("PerformanceCorrelation", "lbDMFManager", correlationId);

            request.Headers.Add(perfHeader);

            if (!sw.IsRunning)
                sw.Start();

            pm.OperationStart = sw.Elapsed;

            MessageHeader perfHeaderElapsed = MessageHeader.CreateHeader("PerformanceElapsedValue", "lbDMFManager", pm.OperationStart);

            request.Headers.Add(perfHeaderElapsed);

            return correlationId;
        }

        #endregion
    }

    public class MessagePerformanceMonitoring : Attribute, IEndpointBehavior, IServiceBehavior
    {
        #region IEndpointBehavior Members

        void IEndpointBehavior.AddBindingParameters(ServiceEndpoint endpoint, BindingParameterCollection bindingParameters)
        {
        }

        void IEndpointBehavior.ApplyClientBehavior(ServiceEndpoint endpoint, ClientRuntime clientRuntime)
        {
            clientRuntime.MessageInspectors.Add(new MessagePerformanceMonitor());
        }

        void IEndpointBehavior.ApplyDispatchBehavior(ServiceEndpoint endpoint, EndpointDispatcher endpointDispatcher)
        {
            endpointDispatcher.DispatchRuntime.MessageInspectors.Add(new MessagePerformanceMonitor());
        }

        void IEndpointBehavior.Validate(ServiceEndpoint endpoint)
        {
        }

        #endregion

        #region IServiceBehavior Members

        void IServiceBehavior.AddBindingParameters(ServiceDescription serviceDescription, System.ServiceModel.ServiceHostBase serviceHostBase, System.Collections.ObjectModel.Collection&lt;ServiceEndpoint&gt; endpoints, BindingParameterCollection bindingParameters)
        {
        }

        void IServiceBehavior.ApplyDispatchBehavior(ServiceDescription serviceDescription, System.ServiceModel.ServiceHostBase serviceHostBase)
        {
            foreach (ChannelDispatcher cDispatcher in serviceHostBase.ChannelDispatchers)
                foreach (EndpointDispatcher endpointDispatcher in cDispatcher.Endpoints)
                    endpointDispatcher.DispatchRuntime.MessageInspectors.Add(
                        new MessagePerformanceMonitor());
        }

        void IServiceBehavior.Validate(ServiceDescription serviceDescription, System.ServiceModel.ServiceHostBase serviceHostBase)
        {
        }

        #endregion
    }

}
</xsl:template>
</xsl:stylesheet>