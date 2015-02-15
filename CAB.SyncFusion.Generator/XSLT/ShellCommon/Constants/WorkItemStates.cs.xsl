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

<xsl:template name="WorkItemStates.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ShellCommon.Constants
{
    public class WorkItemStates
    {

        public const string Anwendungen = "AnwendungenState";

        public const string Formulare = "FormulareState";

        public const string FormularFields = "FormularFieldsState";

        public const string Benutzer = "BenutzerState";

        public const string DBType = "DBTypeState";

        public const string Formular_Parameter = "Formular_ParameterState";

        public const string AnwendungenBenutzer = "AnwendungenBenutzerState";

        public const string FormulareAnwendung = "FormulareAnwendungState";

        public const string Aktionen = "AktionenState";

        public const string Uebersetzungen = "UebersetzungenState";

        public const string Formularaktionenzuordnen = "FormularaktionenzuordnenState";

        public const string Anwendungsparameter = "AnwendungsparameterState";

        public const string Aktionsschrittezuordnen = "AktionsschrittezuordnenState";

        public const string Reportdefinitionen = "ReportdefinitionenState";

        public const string Reportparameter = "ReportparameterState";

        public const string FormularTypen = "FormularTypenState";

        public const string Tables = "TablesState";

        public const string Columns = "ColumnsState";

        public const string PrimaryKeys = "PrimaryKeysState";

        public const string ForeignKeys = "ForeignKeysState";

        public const string TableParameter = "TableParameterState";

    }
}
</xsl:template>
</xsl:stylesheet>