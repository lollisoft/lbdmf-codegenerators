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
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI;
using lbDMFManager.Common;
using lbDMFManager.Services;

namespace lbDMFManager.Module.Views
{
    public partial class AnwendungenPerFormGridView : UserControl
    {
        bool dataChanged;

        private anwendungen _Anwendungen;
        private anwendungenService _anwendungenService;
        


        public anwendungen Anwendungen
        {
            get
            {
                return _Anwendungen;
            }
            set
            {
                _Anwendungen = value;
            }
        }

        private int position;

        public void Position(int _position)
        {
            position = _position;
        }

        // Make sure our required anwendungenService is available
        [ServiceDependency]
        public anwendungenService anwendungenService
        {
            set
            {
                _anwendungenService = value;
            }
        }

        private System.Windows.Forms.BindingSource anwendungenBindingSource = new System.Windows.Forms.BindingSource();


        public void Refresh()
        {
            anwendungenBindingSource.DataSource = _anwendungenService.Load();
            gridGroupingControl1.DataSource = anwendungenBindingSource;
            anwendungenBindingSource.Position = position;
            
            //gridAnwendungenView.SelectRow(gridAnwendungenView.GetRowHandle(position));

            //gridGroupingControl1.TableControl.Model.ColWidths.ResizeToFit(GridRangeInfo.Table());
        }

        public void EndEdit()
        {
            anwendungenBindingSource.EndEdit();
        }

        public AnwendungenPerFormGridView()
        {
            InitializeComponent();
        }

        private void AnwendungenPerFormGridView_Load(object sender, EventArgs e)
        {
            Refresh();
        }
    }
}
</xsl:template>
</xsl:stylesheet>