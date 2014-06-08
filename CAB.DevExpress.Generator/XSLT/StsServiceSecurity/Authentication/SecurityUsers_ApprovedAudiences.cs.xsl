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

<xsl:template name="SecurityUsers_ApprovedAudiences.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using System;
using DevExpress.Xpo;

namespace lbDMFManagerSecurity.Authentication
{
	public class SecurityUsers_ApprovedAudiences : XPLiteObject
	{
		public SecurityUsers_ApprovedAudiences() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public SecurityUsers_ApprovedAudiences(Session session)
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
		/// The unique id of the SecurityUsers_ApprovedAudiences.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		
		/// &lt;summary&gt;
		/// name of SecurityUsers_ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("name")]
		[DisplayName("Name")]
		public string _name { get; set; }
			

		// Relation definitions (collection side) SecurityUsers_ApprovedAudiences

		// Relation definitions (single side)

		private SecurityUsers _SecurityUsers;
		[Association("SecurityUsers-SecurityUsers_ApprovedAudiences_SecurityUsers")]
		[DisplayName("SecurityUsers")]
		public SecurityUsers SecurityUsers {
		get { return _SecurityUsers; }
		set { SetPropertyValue("SecurityUsers", ref _SecurityUsers, value); }
		}
	
		private ApprovedAudiences _ApprovedAudiences;
		[Association("ApprovedAudiences-SecurityUsers_ApprovedAudiences_ApprovedAudiences")]
		[DisplayName("ApprovedAudiences")]
		public ApprovedAudiences ApprovedAudiences {
		get { return _ApprovedAudiences; }
		set { SetPropertyValue("ApprovedAudiences", ref _ApprovedAudiences, value); }
		}
	
	}
}
</xsl:template>
</xsl:stylesheet>
