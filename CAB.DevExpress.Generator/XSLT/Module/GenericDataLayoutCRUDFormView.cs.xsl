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

<xsl:template name="GenericDataLayoutCRUDFormView.cs"><xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Text;
using System.Windows.Forms;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI;
using DevExpress.Xpo;

namespace <xsl:value-of select="$ApplicationName"/>Module.Forms
{
    [SmartPart]
    public partial class GenericDataLayoutCRUDFormView&lt;T&gt; : DevExpress.XtraEditors.XtraUserControl where T : XPLiteObject
    {
		private int position;
		
		public void Position(int _position) {
			position = _position;
		}

        // The T state is stored in our parent work item
        private T _TItem;

        [State]
        public T TItem
        {
            set
            {
                if (_TItem != null)
                {
                    _TItem.Save();
                }

                _TItem = value;

                if (_TItem == null)
                {
                    TItemBindingSource.DataSource = Activator.CreateInstance&lt;T&gt;();
                    dataLayoutControl1.BeginUpdate();
                    dataLayoutControl1.ForceInitialize();
                    dataLayoutControl1.RetrieveFields();
                    dataLayoutControl1.EndUpdate();
                }
                else 
                {
                    TItemBindingSource.DataSource = _TItem;
                } 
            }
            get
            {
                return _TItem;
            }
        }

        public GenericDataLayoutCRUDFormView()
        {
            InitializeComponent();

            TItemBindingSource = new BindingSource() { 
                DataSource = typeof(T) 
            };

            dataLayoutControl1.DataSource = TItemBindingSource;
        }


        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);

            Refresh();
        }

        public void Refresh()
        {
            if (_TItem != null)
            {
                TItemBindingSource.DataSource = _TItem;
                dataLayoutControl1.BeginUpdate();
                dataLayoutControl1.ForceInitialize();
                dataLayoutControl1.RetrieveFields();
                dataLayoutControl1.EndUpdate();
            }
        }

		public void EndEdit()
        {
            TItemBindingSource.EndEdit();
        }

        private void FormulareDataLayoutCRUDFormView_Load(object sender, EventArgs e)
        {
            if (!DesignMode)
            {
                TItemBindingSource.DataSource = _TItem;
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>
