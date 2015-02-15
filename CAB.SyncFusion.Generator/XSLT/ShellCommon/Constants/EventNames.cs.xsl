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

<xsl:template name="EventNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ShellCommon.Constants
{
    public class EventNames
    {
        public const string StatusUpdate = "topic://BankShell/StatusUpdate";
        public const string SkinPopup = "topic://BankShell/SkinPopup";
        public const string SwitchSkin = "topic://BankShell/SwitchSkin";

        public const string AnwendungenClosed = "topic://BankShell/AnwendungenClosed";

        public const string FormulareClosed = "topic://BankShell/FormulareClosed";

        public const string FormularFieldsClosed = "topic://BankShell/FormularFieldsClosed";

        public const string BenutzerClosed = "topic://BankShell/BenutzerClosed";

        public const string DBTypeClosed = "topic://BankShell/DBTypeClosed";

        public const string Formular_ParameterClosed = "topic://BankShell/Formular_ParameterClosed";

        public const string AnwendungenBenutzerClosed = "topic://BankShell/AnwendungenBenutzerClosed";

        public const string FormulareAnwendungClosed = "topic://BankShell/FormulareAnwendungClosed";

        public const string AktionenClosed = "topic://BankShell/AktionenClosed";

        public const string UebersetzungenClosed = "topic://BankShell/UebersetzungenClosed";

        public const string FormularaktionenzuordnenClosed = "topic://BankShell/FormularaktionenzuordnenClosed";

        public const string AnwendungsparameterClosed = "topic://BankShell/AnwendungsparameterClosed";

        public const string AktionsschrittezuordnenClosed = "topic://BankShell/AktionsschrittezuordnenClosed";

        public const string ReportdefinitionenClosed = "topic://BankShell/ReportdefinitionenClosed";

        public const string ReportparameterClosed = "topic://BankShell/ReportparameterClosed";

        public const string FormularTypenClosed = "topic://BankShell/FormularTypenClosed";

        public const string TablesClosed = "topic://BankShell/TablesClosed";

        public const string ColumnsClosed = "topic://BankShell/ColumnsClosed";

        public const string PrimaryKeysClosed = "topic://BankShell/PrimaryKeysClosed";

        public const string ForeignKeysClosed = "topic://BankShell/ForeignKeysClosed";

        public const string TableParameterClosed = "topic://BankShell/TableParameterClosed";


        // UseRibbonForm
        public const string RibbonSkinChange = "topic://BankShell/RibbonSkinChange";

        public const string Exit = "ExitCommandEvent";				// string is repeated in config
        public const string HelpAbout = "HelpAboutCommandEvent";		// string is repeated in config
    }
}
</xsl:template>
</xsl:stylesheet>