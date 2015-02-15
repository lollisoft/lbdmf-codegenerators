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

<xsl:template name="Entity.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace lbDMFManager.Common
{
    public class anwendungen : NotifyPropertyChangedBase
    {
        private int _idField;

        private string _nameField;

        private string _titelField;

        private string _modulenameField;

        private string _functorField;

        private string _interfaceField;

        private string _requirementsField;

        private string _backgroundField;

        private bool _model_completeField;

        public anwendungen()
        {
        }

        public virtual int _id
        {
            get { return _idField; }
            set { SetField(ref _idField, value, "_idField"); }
        }

        public virtual string _name
        {
            get { return _nameField; }
            set { SetField(ref _nameField, value, "_nameField"); }
        }

        public virtual string _titel
        {
            get { return _titelField; }
            set { SetField(ref _titelField, value, "_titelField"); }
        }

        public virtual string _modulename
        {
            get { return _modulenameField; }
            set { SetField(ref _modulenameField, value, "_modulenameField"); }
        }

        public virtual string _functor
        {
            get { return _functorField; }
            set { SetField(ref _functorField, value, "_functorField"); }
        }

        public virtual string _interface
        {
            get { return _interfaceField; }
            set { SetField(ref _interfaceField, value, "_interfaceField"); }
        }

        public virtual string _requirements
        {
            get { return _requirementsField; }
            set { SetField(ref _requirementsField, value, "_requirementsField"); }
        }

        public virtual string _background
        {
            get { return _backgroundField; }
            set { SetField(ref _backgroundField, value, "_backgroundField"); }
        }

        public virtual bool _model_complete
        {
            get { return _model_completeField; }
            set { SetField(ref _model_completeField, value, "_model_completeField"); }
        }


    }
}
</xsl:template>
</xsl:stylesheet>