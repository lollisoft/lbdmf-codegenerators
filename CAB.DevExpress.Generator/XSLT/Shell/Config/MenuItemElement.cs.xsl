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

<xsl:template name="MenuItemElement.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
//===============================================================================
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
using System.Configuration;
using System.Drawing;
using System.Resources;
using System.Windows.Forms;
using DevExpress.XtraBars;

namespace <xsl:value-of select="$ApplicationName"/>Shell.Config
{
	class MenuItemElement : ConfigurationElement
	{
		[ConfigurationProperty("commandname", IsRequired = false)]
		public string CommandName
		{
			get { return (string) this["commandname"]; }
			set { this["commandname"] = value; }
		}

		[ConfigurationProperty("key", IsRequired = false)]
		public string Key
		{
			get { return (string) this["key"]; }
			set { this["key"] = value; }
		}

		[ConfigurationProperty("id", IsRequired = false, IsKey = true)]
		public int ID
		{
			get { return (int) this["id"]; }
			set { this["id"] = value; }
		}

		[ConfigurationProperty("label", IsRequired = true)]
		public string Label
		{
			get { return (string) this["label"]; }
			set { this["label"] = value; }
		}

		[ConfigurationProperty("site", IsRequired = true)]
		public string Site
		{
			get { return (string) this["site"]; }
			set { this["site"] = value; }
		}

		[ConfigurationProperty("register", IsRequired = false)]
		public bool Register
		{
			get { return (bool) this["register"]; }
			set { this["register"] = value; }
		}

		[ConfigurationProperty("registrationsite", IsRequired = false)]
		public string RegistrationSite
		{
			get { return (string) this["registrationsite"]; }
			set { this["registrationsite"] = value; }
		}

        [ConfigurationProperty("glyph", IsRequired = false)]
        public string Glyph
        {
            get { return (string)this["glyph"]; }
            set { this["glyph"] = value; }
        }

        [ConfigurationProperty("largeglyph", IsRequired = false)]
        public string LargeGlyph
        {
            get { return (string)this["largeglyph"]; }
            set { this["largeglyph"] = value; }
        }

        public BarItem ToMenuItem()
		{
			BarItem barItem;
			if (Register)
				barItem = new BarSubItem();
			else
				barItem = new BarButtonItem();

			barItem.Caption = Label;
            barItem.Hint = Label;

            if (!String.IsNullOrEmpty(Glyph))
                barItem.Glyph = GetGlyph(Glyph);
            if (!String.IsNullOrEmpty(LargeGlyph))
                barItem.LargeGlyph = GetGlyph(LargeGlyph);

			if (!String.IsNullOrEmpty(Key))
				barItem.ItemShortcut = new BarShortcut((Keys) Enum.Parse(typeof (Keys), Key));

			return barItem;
		}

        public static System.Drawing.Image GetGlyph(string glyphName)
        {
            // Since we are reading which resource to use from a config file, we
            // need to access the type-safe Properties.Resources in a non 
            // type-safe way. So create a resource manager pointing to 
            // Properties.Resources. Then grab the image from the glyphName.
            ResourceManager resourceMan = new ResourceManager(typeof(Properties.Resources));
            object obj = resourceMan.GetObject(glyphName);
            return (Bitmap)obj;
        }
	}
}
</xsl:template>
</xsl:stylesheet>