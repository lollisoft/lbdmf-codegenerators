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

<xsl:template name="ApprovedAudiences.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using System;
using DevExpress.Xpo;

namespace lbDMFManagerSecurity.Authentication
{
	public class ApprovedAudiences : XPLiteObject
	{
		public ApprovedAudiences() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public ApprovedAudiences(Session session)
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
		/// The unique id of the ApprovedAudiences.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		
		/// &lt;summary&gt;
		/// uri of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("uri")]
		[DisplayName("Uri")]
		public string _uri { get; set; }
			
		/// &lt;summary&gt;
		/// description of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("description")]
		[DisplayName("Description")]
		public string _description { get; set; }
			
		/// &lt;summary&gt;
		/// certificate_store_name of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("certificate_store_name")]
		[DisplayName("Certificate_store_name")]
		public string _certificate_store_name { get; set; }
			
		/// &lt;summary&gt;
		/// certificate_store_location of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("certificate_store_location")]
		[DisplayName("Certificate_store_location")]
		public string _certificate_store_location { get; set; }
			
		/// &lt;summary&gt;
		/// certificate_find_type of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("certificate_find_type")]
		[DisplayName("Certificate_find_type")]
		public string _certificate_find_type { get; set; }
			
		/// &lt;summary&gt;
		/// certificate_find_value of ApprovedAudiences.
		/// &lt;/summary&gt;
		[Persistent("certificate_find_value")]
		[DisplayName("Certificate_find_value")]
		public string _certificate_find_value { get; set; }
			

		// Relation definitions (collection side) ApprovedAudiences
		[Association("ApprovedAudiences-SecurityUsers_ApprovedAudiences_ApprovedAudiences")]
		[DisplayName("SecurityUsers_ApprovedAudiences")]
		public XPCollection&lt;SecurityUsers_ApprovedAudiences&gt; SecurityUsers_ApprovedAudiences_ApprovedAudiences { get { return GetCollection&lt;SecurityUsers_ApprovedAudiences&gt;("SecurityUsers_ApprovedAudiences_ApprovedAudiences"); } }
		
		[Association("ApprovedAudiences-Applications_ApprovedAudiences_ApprovedAudiences")]
		[DisplayName("Applications_ApprovedAudiences")]
		public XPCollection&lt;Applications_ApprovedAudiences&gt; Applications_ApprovedAudiences_ApprovedAudiences { get { return GetCollection&lt;Applications_ApprovedAudiences&gt;("Applications_ApprovedAudiences_ApprovedAudiences"); } }
		

		// Relation definitions (single side)

	}
}
</xsl:template>
</xsl:stylesheet>