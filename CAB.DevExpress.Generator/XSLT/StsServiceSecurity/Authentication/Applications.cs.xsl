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

<xsl:template name="StsApplications.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using System;
using DevExpress.Xpo;

namespace lbDMFManagerSecurity.Authentication
{
	public class Applications : XPLiteObject
	{
		public Applications() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public Applications(Session session)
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
		/// The unique id of the Applications.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		
		/// &lt;summary&gt;
		/// name of Applications.
		/// &lt;/summary&gt;
		[Persistent("name")]
		[DisplayName("Name")]
		public string _name { get; set; }
			
		/// &lt;summary&gt;
		/// applicationid of Applications.
		/// &lt;/summary&gt;
		[Persistent("applicationid")]
		[DisplayName("Applicationid")]
		public string _applicationid { get; set; }
			
		/// &lt;summary&gt;
		/// enablerequestaccount of Applications.
		/// &lt;/summary&gt;
		[Persistent("enablerequestaccount")]
		[DisplayName("Enablerequestaccount")]
		public bool _enablerequestaccount { get; set; }
			

		// Relation definitions (collection side) Applications
		[Association("Applications-Applications_ApprovedAudiences_Applications")]
		[DisplayName("Applications_ApprovedAudiences")]
		public XPCollection&lt;Applications_ApprovedAudiences&gt; Applications_ApprovedAudiences_Applications { get { return GetCollection&lt;Applications_ApprovedAudiences&gt;("Applications_ApprovedAudiences_Applications"); } }
		

		// Relation definitions (single side)

	}
	
	public class ApplicationsService
    {

        XPCollection&lt;Applications&gt; collApplications = new XPCollection&lt;Applications&gt;();
        public XPCollection&lt;Applications&gt; Load()
        {
            int AccountIDValue = 1;

            collApplications.DeleteObjectOnRemove = true;
            collApplications.Reload();

            if (collApplications.Count == 0)
            {
                //CreateMockData();
                collApplications.Reload();
                collApplications.Load();
            }

            return collApplications;
        }



        public ApplicationsService()
        {
            int AccountIDValue = 1;


            //collApplications.Load();
            //if (collApplications.Count == 0)
            //{

            //CreateMockData();

            //}

        }

        public void Add(Applications newApplications)
        {

        }

        public void Delete(Applications newApplications)
        {

        }

        public void Save(Applications newApplications)
        {

        }

        public int Count()
        {

            return collApplications.Count;

        }

        public Applications GetByIndex(int index)
        {

            return collApplications[index];
            ;

        }


    }

}
</xsl:template>
</xsl:stylesheet>