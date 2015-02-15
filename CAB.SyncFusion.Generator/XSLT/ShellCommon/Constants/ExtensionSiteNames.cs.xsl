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

<xsl:template name="ExtensionSiteNames.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ShellCommon.Constants
{
    public class ExtensionSiteNames
    {

        public const string AnwendungenContext = "AnwendungenContext";

        public const string FormulareContext = "FormulareContext";

        public const string FormularFieldsContext = "FormularFieldsContext";

        public const string BenutzerContext = "BenutzerContext";

        public const string DBTypeContext = "DBTypeContext";

        public const string Formular_ParameterContext = "Formular_ParameterContext";

        public const string AnwendungenBenutzerContext = "AnwendungenBenutzerContext";

        public const string FormulareAnwendungContext = "FormulareAnwendungContext";

        public const string AktionenContext = "AktionenContext";

        public const string UebersetzungenContext = "UebersetzungenContext";

        public const string FormularaktionenzuordnenContext = "FormularaktionenzuordnenContext";

        public const string AnwendungsparameterContext = "AnwendungsparameterContext";

        public const string AktionsschrittezuordnenContext = "AktionsschrittezuordnenContext";

        public const string ReportdefinitionenContext = "ReportdefinitionenContext";

        public const string ReportparameterContext = "ReportparameterContext";

        public const string FormularTypenContext = "FormularTypenContext";

        public const string TablesContext = "TablesContext";

        public const string ColumnsContext = "ColumnsContext";

        public const string PrimaryKeysContext = "PrimaryKeysContext";

        public const string ForeignKeysContext = "ForeignKeysContext";

        public const string TableParameterContext = "TableParameterContext";

        public const string File = "File";
        public const string MainMenu = "MainMenu";
        public const string FileDropDown = "FileDropDown";
        public const string MainStatus = "MainStatus";
        public const string NavBar = "NavBar";
        public const string Queue = "Queue";
        public const string Customer = "Customer";
        public const string SkinsDropDown = "SkinsDropDown";
        public const string SkinsToolBar = "SkinsToolBar";
        public const string ToolBar = "ToolBar";
        public const string WindowToolBar = "WindowToolBar";

        // UseRibbonForm
        //public const string Ribbon = "Ribbon";
        public const string RibbonLookAndFeel = "Look &amp; Feel";
        public const string RibbonSkins = "Skins";
        public const string RibbonSkinGallery = "Skin Gallery";
        public const string RibbonSkinGalleryGroup = "Skin Gallery Group";
        public const string RibbonWindows = "Windows";
        public const string RibbonPageHeader = "RibbonPageHeader";
        public const string RibbonQuickAccessToolbar = "RibbonQuickAccessToolbar";
        public const string RibbonApplicationMenu = "RibbonApplicationMenu";
        public const string RibbonAppMenuBottomPane = "RibbonAppMenuBottomPane";
    }
}
</xsl:template>
</xsl:stylesheet>