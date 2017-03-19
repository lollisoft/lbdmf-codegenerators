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
<xsl:import href="../../../../exsl.xsl"/>

<xsl:template name="Table.XPLiteObject.Application.cs">
<xsl:param name="VSVersion"/>
<xsl:param name="VSVersionYear"/>
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="ToolsVersion"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

using System;
using DevExpress.Xpo;

namespace DatabaseLoggingCommon.XPO
{
	public class Application : XPLiteObject
	{
		public Application() : base()
		{
			// This constructor is used when an object is loaded from a persistent storage. 
			// Do not place any code here. 
		}
		
		public Application(Session session)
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
		/// The unique id of the Application.
		/// &lt;/summary&gt;
        [Key(true)]
        public int ID
        {
            get { return _id; }
            set { SetPropertyValue&lt;int&gt;("ID", ref _id, value); }
        }

		
		/// &lt;summary&gt;
		/// Name of Application.
		/// &lt;/summary&gt;
		
		[Persistent("Name")]
		[DisplayName("Name")]
		public string _Name { get; set; }
			
		/// &lt;summary&gt;
		/// ShortDescription of Application.
		/// &lt;/summary&gt;
		
		[Persistent("ShortDescription")]
		[DisplayName("ShortDescription")]
		public string _ShortDescription { get; set; }
			
		/// &lt;summary&gt;
		/// Description of Application.
		/// &lt;/summary&gt;
		
		[Persistent("Description")]
		[DisplayName("Description")]
		public string _Description { get; set; }
			

		// Relation definitions (collection side) Application
		[Association("Application-Application_Environment_Application")]
		[DisplayName("Application_Environment")]
		public XPCollection&lt;Application_Environment&gt; Application_Environment_Application { get { return GetCollection&lt;Application_Environment&gt;("Application_Environment_Application"); } }
		
		[Association("Application-LogEntry_Application")]
		[DisplayName("LogEntry")]
		public XPCollection&lt;LogEntry&gt; LogEntry_Application { get { return GetCollection&lt;LogEntry&gt;("LogEntry_Application"); } }
		

		// Relation definitions (single side)

	}
}
</xsl:template>
</xsl:stylesheet>