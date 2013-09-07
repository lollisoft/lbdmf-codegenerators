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
using DevExpress.Xpo;

namespace <xsl:value-of select="$ApplicationName"/>Security.Authorization
{
	public class SecurityUsers : XPLiteObject
	{
		public SecurityUsers() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public SecurityUsers(Session session)
			: base(session)
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}

	    public override void AfterConstruction()
		{
			base.AfterConstruction();
			// Place here your initialization code. 
		}

        int _id;

        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		[Persistent("name")]
		[DisplayName("Name")]
		public string _name { get; set; }
			
		[Persistent("vorname")]
		[DisplayName("Vorname")]
		public string _vorname { get; set; }
			
		[Persistent("userid")]
		[DisplayName("Userid")]
		public string _userid { get; set; }
			
		[Persistent("passwort")]
		[DisplayName("Passwort")]
		public string _passwort { get; set; }
	}

	public class usersService
	{
		XPCollection&lt;SecurityUsers&gt; collusers = new XPCollection&lt;SecurityUsers&gt;();
		public XPCollection&lt;SecurityUsers&gt; Load()
		{
			int AccountIDValue = 1;

			collusers.DeleteObjectOnRemove = true;
            collusers.Reload();
		
            if (collusers.Count == 0)
			{
				SecurityUsers defaultAdminUser = new SecurityUsers();
				defaultAdminUser._name = "System";
				defaultAdminUser._vorname = "Administrator";
				defaultAdminUser._userid = "admin";
				//TODO: Define your products secret default password.
				defaultAdminUser._passwort = "";
				
				defaultAdminUser.Save();
				
                collusers.Reload();
                collusers.Load();
			}

			return collusers;
		}

		public usersService()
		{
			int AccountIDValue = 1;

            collusers.Load();
		}

		public int Count()
		{
            return collusers.Count;
		}
		
		public SecurityUsers GetByIndex(int index)
		{
            return collusers[index];;
		}

	}

	[ConfigurationElementType(typeof(CustomAuthorizationProviderData))]
	public class <xsl:value-of select="$ApplicationName"/>Authorization : AuthorizationProvider
	{
        usersService usersService;

        public <xsl:value-of select="$ApplicationName"/>Authorization(NameValueCollection attributes) 
        {
            usersService = new usersService();

            usersService.Load();
        }
		
        public override bool Authorize(System.Security.Principal.IPrincipal principal, string context)
        {
            bool authorized = false;
            string name = principal.Identity.Name;
            int count = usersService.Count();

            for (int i = 0; i &lt; count; i++)
            {
				SecurityUsers user = usersService.GetByIndex(i);
				// Domain user must exist in users
				if (user._userid == name) 
                {
                    return true;
                }
            }

			return authorized;
        }
	}

}
</xsl:template>
</xsl:stylesheet>