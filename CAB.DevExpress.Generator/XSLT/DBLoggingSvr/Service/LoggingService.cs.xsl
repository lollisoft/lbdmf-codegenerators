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
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>using DatabaseLoggingCommon.XPO;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using Microsoft.IdentityModel.Tokens;
using Microsoft.IdentityModel.Claims;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.ServiceModel;
using System.Text;
using System.Threading.Tasks;
using <xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces;

namespace <xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.Service
{
    public class LoggingService : ILoggingService
    {
        public void LogMessage(LogMessageRequest request)
        {
            try
            {
                using (DevExpress.Xpo.UnitOfWork uow = new DevExpress.Xpo.UnitOfWork()) 
                {
                    XPCollection&lt;Application&gt; collApps = new XPCollection&lt;Application&gt;(uow);

                    Application app = collApps.FirstOrDefault(a =&gt; a.ID == request.ApplicationId);

                    if (app == null)
                        return;

                    XPCollection&lt;Machine&gt; collHost = new XPCollection&lt;Machine&gt;(uow);

                    Machine host = collHost.FirstOrDefault(a =&gt; a.ID == request.MachineId);

                    if (host == null)
                        return;

					foreach (var message in request.Messages)
					{
						LogEntry entry = new LogEntry(uow);

	                    XPCollection&lt;IPAddress&gt; collIPAddress = new XPCollection&lt;IPAddress&gt;(uow);

						// Backward compatibility
						if (string.IsNullOrEmpty(message.IPAddress)) message.IPAddress = "Undefined";
						
						IPAddress ipaddress = collIPAddress.FirstOrDefault(a =&gt; a._Value == message.IPAddress); 

						if (ipaddress == null)
						{
							ipaddress = new IPAddress();
							ipaddress._Name = message.IPAddress; // Lookup host name
							ipaddress._Value = message.IPAddress;
						}
						
						entry._Severity = (int)message.EventType;
						entry._When = message.ClientTimestamp;
						entry.Application = app;
						entry.Machine = host;
						entry._Message = message.Message;
						entry.IPAddress = ipaddress;
						entry.Save();
					}

                    uow.CommitChanges();
                }

                return;
            }
            catch (Exception ex)
            {
                Trace.TraceError("Failed to log the message.", ex);
            }
        }
    }

    public class <xsl:value-of select="$ApplicationName"/>DataStoreClaimsAuthorizationManager : ClaimsAuthorizationManager
    {
        public <xsl:value-of select="$ApplicationName"/>DataStoreClaimsAuthorizationManager()
        {

        }

        public override bool CheckAccess(Microsoft.IdentityModel.Claims.AuthorizationContext context)
        {
            return base.CheckAccess(context);
        }
    }

    public class <xsl:value-of select="$ApplicationName"/>DataStoreServiceAuthorizationManager : IdentityModelServiceAuthorizationManager
    {
        IClaimsIdentity GetClaimsIdentity(OperationContext operationContext)
        {
            ServiceSecurityContext securityContext = operationContext.ServiceSecurityContext;

            var identity = operationContext.ServiceSecurityContext.PrimaryIdentity as IClaimsIdentity;
            if (identity == null)
            {
                // If there is more than 1 identity, for example if there is also a certificate then PrimaryIdentity will be null.
                if (securityContext.AuthorizationContext.Properties.ContainsKey("Principal"))
                {
                    var principal = securityContext.AuthorizationContext.Properties["Principal"] as IClaimsPrincipal;
                    if (principal != null)
                    {
                        identity = principal.Identity as IClaimsIdentity;
                    }
                }

                if (identity == null)
                {
                    //throw new InvalidOperationException("PrimaryIdentity identity is not an IClaimsIdentity");
                }
            }

            return identity;
        }

        // Override AccessCheck to enforce access control requirements.
        public override bool CheckAccess(OperationContext operationContext)
        {
            System.IdentityModel.Policy.AuthorizationContext authContext =
            operationContext.ServiceSecurityContext.AuthorizationContext;

            //ClaimsPrincipalPermission.CheckAccess("foo", "bar");

            var identity = GetClaimsIdentity(operationContext);

            if (identity.Claims == null)
                return false;

            // Doesn't make sense
            //if (identity.Claims.Count != 4)
            //    return false;

            // Because checks for specific claims are made
            bool rolesFound = false;
            bool customFound = false;

            // Check for generally required claims
            foreach (var myClaim in identity.Claims)
            {
                if (myClaim.ClaimType == "http://schemas.microsoft.com/xsi/2005/05/role_meins/role")
                {
                    rolesFound = true;
                }

                //if (myClaim.ClaimType == "MyClaimType")
                //{
                customFound = true;
                //}
            }

            if (rolesFound &amp;&amp; customFound)
            {
                //TODO: Map actions against roles to be required from a database.
                string action = operationContext.IncomingMessageHeaders.Action;

                //operationContext.ServiceSecurityContext.AuthorizationContext.Properties["Principal"] = Thread.CurrentPrincipal;

                return true;
            }

            return false;
        }
    }
}
</xsl:template>
</xsl:stylesheet>