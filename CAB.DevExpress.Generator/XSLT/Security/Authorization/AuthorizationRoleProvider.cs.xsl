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

<xsl:template name="AuthorizationRoleProvider.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using Microsoft.Practices.EnterpriseLibrary.Common.Configuration;
using Microsoft.Practices.EnterpriseLibrary.Security;
using Microsoft.Practices.EnterpriseLibrary.Security.Configuration;
using System.Collections.Specialized;
using lbDMFManagerModule.Services;

namespace <xsl:value-of select="$ApplicationName"/>Security.Authorization
{
	[ConfigurationElementType(typeof(CustomAuthorizationProviderData))]
	public class <xsl:value-of select="$ApplicationName"/>Authorization : AuthorizationProvider
	{
        usersService usersService;
        user_anwendungenService user_anwendungenService;

        public lbDMFManagerAuthorization(NameValueCollection attributes) 
        {
            usersService = new usersService();
            user_anwendungenService = new user_anwendungenService();

            usersService.Load();
            user_anwendungenService.Load();
        }
		
        public override bool Authorize(System.Security.Principal.IPrincipal principal, string context)
        {
            bool authorized = false;
            string name = principal.Identity.Name;
            int count = usersService.Count();

            for (int i = 0; i &lt; count; i++)
            {
				// Domain user must exist in users
				if (usersService.GetByIndex(i)._userid == name) 
                {
                    int uacount = user_anwendungenService.Count();

					// If user is connected to the application, full access is granted
                    for (int ii = 0; ii &lt; uacount; ii++)
                    {
                        if (user_anwendungenService.GetByIndex(ii).userid.ID == usersService.GetByIndex(i).ID) 
                        {
							// No further role management is implemented.
                            return true;
                        }
                    }

					// Initially only the user management is allowed, thus the domain user must at least exist.
                    if (context == "Benutzer verwalten")
                        return true;

                    if (context == "AnwendungenBenutzer verwalten")
                        return true;
                }
            }

			return authorized;
        }
	}

}
</xsl:template>
</xsl:stylesheet>