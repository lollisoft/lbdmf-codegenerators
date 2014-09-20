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

<xsl:template name="StsSecurityUsers.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using DevExpress.Xpo;
using System;
using System.Collections.Generic;
using System.Linq;

namespace lbDMFManagerSecurity.Authentication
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

		/// &lt;summary&gt;
		/// The unique id of the SecurityUsers.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		
		/// &lt;summary&gt;
		/// name of SecurityUsers.
		/// &lt;/summary&gt;
		[Persistent("name")]
		[DisplayName("Name")]
		public string _name { get; set; }
			
		/// &lt;summary&gt;
		/// vorname of SecurityUsers.
		/// &lt;/summary&gt;
		[Persistent("vorname")]
		[DisplayName("Vorname")]
		public string _vorname { get; set; }

        /// &lt;summary&gt;
        /// userid of SecurityUsers.
        /// &lt;/summary&gt;
        [Persistent("userid")]
        [DisplayName("Userid")]
        public string _userid { get; set; }

        /// &lt;summary&gt;
        /// userid of SecurityUsers.
        /// &lt;/summary&gt;
        [Persistent("email")]
        [DisplayName("Email")]
        public string _email { get; set; }

        /// &lt;summary&gt;
        /// userid of SecurityUsers.
        /// &lt;/summary&gt;
        [Persistent("passwordreset")]
        [DisplayName("Passwordreset")]
        public DateTime _passwordreset
        {
            get;
            set;
        }

        /// &lt;summary&gt;
        /// userid of SecurityUsers.
        /// &lt;/summary&gt;
        [Persistent("passwordresettoken")]
        [DisplayName("Passwordresettoken")]
        public string _passwordresettoken
        {
            get;
            set;
        }

        /// &lt;summary&gt;
		/// passwort of SecurityUsers.
		/// &lt;/summary&gt;
		[Persistent("passwort")]
		[DisplayName("Passwort")]
		public string _passwort { get; set; }
			

		// Relation definitions (collection side) SecurityUsers
		[Association("SecurityUsers-SecurityUsers_ApprovedAudiences_SecurityUsers")]
		[DisplayName("SecurityUsers_ApprovedAudiences")]
		public XPCollection&lt;SecurityUsers_ApprovedAudiences&gt; SecurityUsers_ApprovedAudiences_SecurityUsers { get { return GetCollection&lt;SecurityUsers_ApprovedAudiences&gt;("SecurityUsers_ApprovedAudiences_SecurityUsers"); } }
		

		// Relation definitions (single side)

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
            return collusers[index];
            ;
        }

    }
}
</xsl:template>
</xsl:stylesheet>