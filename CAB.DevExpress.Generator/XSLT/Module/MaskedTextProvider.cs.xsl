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

<xsl:template name="MaskedTextProvider.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="USE_XPO"/>
using System;

namespace <xsl:value-of select="$ApplicationName"/>Module
{
	/// &lt;summary&gt;
	/// Provider for various custom types. This class must be extended per type used in UML.
	/// Sample: Create a type PhoneNumber in your UML model and add here the formatting information.
	/// Add custom XSLT template code per type as like those for int, string and others.
	/// &lt;/summary&gt;
 	public class MaskedTextProvider
	{
        private const string _STR_EnUS = "en-US";

        public static string STR_EnUS
        {
            get { return _STR_EnUS; }
        } 

		/// &lt;summary&gt;
        /// The phone number is dependent on the address and thus the country based format.
        /// &lt;/summary&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public static string GetPhoneNumberFormat(string culture) 
        {
            switch (culture)
            {
                case MaskedTextProvider._STR_EnUS:
                    return "(\\d?\\d?\\d?)\\d\\d\\d-\\d\\d\\d\\d";
            }
            return "";
        }

        public static DevExpress.XtraEditors.Mask.MaskType GetPhoneNumberMaskType(string culture) 
        {
            switch (culture)
            {
                case MaskedTextProvider._STR_EnUS:
                    return DevExpress.XtraEditors.Mask.MaskType.Regular;
            }
            return DevExpress.XtraEditors.Mask.MaskType.None;
        }
	}
}
</xsl:template>
</xsl:stylesheet>