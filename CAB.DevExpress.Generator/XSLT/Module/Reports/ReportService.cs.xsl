<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="ReportService.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/>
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
using DevExpress.Xpo;
using DevExpress.XtraReports.UserDesigner;
using System.IO;

namespace <xsl:value-of select="$ApplicationName"/>Module.Reports
{
    public class <xsl:value-of select="$FormularName"/>ReportService : ReportTypeService
    {
		private static int _counter = 0;
        #region ReportTypeService Member

        public DevExpress.XtraReports.UI.XtraReport GetDefaultReport()
        {
			_counter++;
			<xsl:value-of select="$FormularName"/>Report r = new <xsl:value-of select="$FormularName"/>Report();
            string path = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), "<xsl:value-of select="$ApplicationName"/>");
			r.Name = string.Format(Path.Combine(path, "<xsl:value-of select="$FormularName"/>Report{0}"), _counter);
			r.DisplayName = r.Name;
			r.LoadDataSource();
			
			return r;
		}

        public Type GetType(Type reportType)
        {
            return reportType;
        }

        #endregion
    }
}
</xsl:template>
</xsl:stylesheet>
