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

<xsl:template name="StsUserProfileService.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using StsService.Properties;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Configuration;
using System.Globalization;
using System.IdentityModel.Selectors;
using System.IdentityModel.Tokens;
using System.Linq;
using System.Runtime.Serialization;
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using System.Security.Principal;
using System.ServiceModel;
using System.ServiceModel.Channels;
using System.ServiceModel.Security;
using System.ServiceModel.Security.Tokens;
using System.Text;
using System.Xml;
using lbDMFManagerSecurity.Authentication;
using StsServiceInterfaces;
using System.Threading;
using System.IdentityModel.Policy;
using System.IdentityModel.Claims;

namespace StsService
{
    /// &lt;summary&gt;
    /// This service provides basic user self service functionality, such as changing the password and
	/// editing the profile data.
    /// &lt;/summary&gt;
    public class UserProfileService : IUserProfileService
    {
        /// &lt;summary&gt;
        /// Default Constructor
        /// &lt;/summary&gt;
        public UserProfileService()
        {
        }

        #region IUserProfileService Members

        /// &lt;summary&gt;
        /// Change the password for the given user by providing the old password for authorizing the change.
        /// &lt;/summary&gt;
        /// &lt;param name="request"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ChangePasswordReply ChangePassword(ChangePasswordRequest request)
        {
            try
            {
                var reply = new ChangePasswordReply();

                usersService usersService = new usersService();

                var users = usersService.Load();

                if (users.Any(u =&gt; u._userid == request.UserId &amp;&amp; u._passwort == request.OldPassword))
                {
                    var user = users.FirstOrDefault(u =&gt; u._userid == request.UserId &amp;&amp; u._passwort == request.OldPassword);

                    if (user != null)
                    {
                        user._passwort = request.NewPassword;
                        user.Save();
                        reply.PasswordChanged = true;
                    }
                }

                return reply;
            }
            catch (Exception ex)
            {
                // Do exception sanity check

                throw new FaultException("Failed to change the password.");
            }
        }
		
        public RequestAccountReply RequestAccount(RequestAccountRequest request)
        {
            RequestAccountReply reply = new RequestAccountReply();

            return reply;
        }

        public ResetPasswordReply ResetPassword(ResetPasswordRequest request)
        {
            ResetPasswordReply reply = new ResetPasswordReply();

            return reply;
        }

        #endregion
    }
	
	public class StsServiceAuthorizationManager : ServiceAuthorizationManager
    {
        // Override AccessCheck to enforce access control requirements.
        public override bool CheckAccess(OperationContext operationContext)
        {
            AuthorizationContext authContext =
            operationContext.ServiceSecurityContext.AuthorizationContext;
            if (authContext.ClaimSets == null)
                return false;
            //if (authContext.ClaimSets.Count != 1)
            //    return false;
            ClaimSet myClaimSet = authContext.ClaimSets[1];
            //if (!IssuedBySTS_A(myClaimSet))
            //    return false;
            if (myClaimSet.Count != 4)
                return false;

            bool rolesFound = false;
            bool customFound = false;

            // Check for generally required claims
            foreach (var myClaim in myClaimSet)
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

                operationContext.ServiceSecurityContext.AuthorizationContext.Properties["Principal"] = Thread.CurrentPrincipal;

                return true;
            }

            return false;
        }
    }

}
</xsl:template>
</xsl:stylesheet>