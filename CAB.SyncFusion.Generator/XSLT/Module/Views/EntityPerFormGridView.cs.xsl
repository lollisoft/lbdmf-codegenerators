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

<xsl:template name="EntityPerFormGridView.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI;
using <xsl:value-of select="$ApplicationName"/>.Common;
using <xsl:value-of select="$ApplicationName"/>.Services;

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>.Module.Views
{
    public partial class <xsl:value-of select="$FormularName"/>PerFormGridView : UserControl
    {
        bool dataChanged;

        private <xsl:value-of select="$TableName"/> _<xsl:value-of select="$FormularName"/>;
        private <xsl:value-of select="$TableName"/>Service _<xsl:value-of select="$TableName"/>Service;
        


        public <xsl:value-of select="$TableName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>
        {
            get
            {
                return _<xsl:value-of select="$FormularName"/>;
            }
            set
            {
                _<xsl:value-of select="$FormularName"/> = value;
            }
        }

        private int position;

        public void Position(int _position)
        {
            position = _position;
        }

        // Make sure our required <xsl:value-of select="$TableName"/>Service is available
        [ServiceDependency]
        public <xsl:value-of select="$TableName"/>Service <xsl:value-of select="$TableName"/>Service
        {
            set
            {
                _<xsl:value-of select="$TableName"/>Service = value;
            }
        }

        private System.Windows.Forms.BindingSource <xsl:value-of select="$TableName"/>BindingSource = new System.Windows.Forms.BindingSource();


        public void Refresh()
        {
            <xsl:value-of select="$TableName"/>BindingSource.DataSource = _<xsl:value-of select="$TableName"/>Service.Load();
            gridGroupingControl1.DataSource = <xsl:value-of select="$TableName"/>BindingSource;
            <xsl:value-of select="$TableName"/>BindingSource.Position = position;
            
            //grid<xsl:value-of select="$FormularName"/>View.SelectRow(grid<xsl:value-of select="$FormularName"/>View.GetRowHandle(position));

            //gridGroupingControl1.TableControl.Model.ColWidths.ResizeToFit(GridRangeInfo.Table());
        }

        public void EndEdit()
        {
            <xsl:value-of select="$TableName"/>BindingSource.EndEdit();
        }

        public <xsl:value-of select="$FormularName"/>PerFormGridView()
        {
            InitializeComponent();
        }

        private void <xsl:value-of select="$FormularName"/>PerFormGridView_Load(object sender, EventArgs e)
        {
            Refresh();
        }
    }
}
</xsl:template>
</xsl:stylesheet>