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
<xsl:import href="../../../../exsl.xsl"/>

<xsl:template name="dxtreme.mobile.EditView.js">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularID"/><xsl:param name="FormularName"/>

DXTremeClient.<xsl:value-of select="$FormularName"/>Edit = function (params) {
    var viewModel = {
        ErrorMessage: ko.observable(),
        DoNotify: ko.observable(true),
        <xsl:value-of select="$FormularName"/>: new DXTremeClient.<xsl:value-of select="$FormularName"/>ViewModel(),
        dbValidationErrorHandle: function (error) {
            if (error.httpStatus == 403) {
                viewModel.ErrorMessage("Security error!\r\n" + error.description);
                var overlay = $("#overlay").data("dxOverlay");
                overlay.show();
            }
        },

        handleSave: function () {
            if (params.id !== undefined)
                viewModel.update();
            else
                viewModel.insert();

            if (this.DoNotify) {
                var overlay = $("#saveSuccessful").data("dxPopup");
                overlay.show();
            }
        },

        handleSaveSuccessful: function () {
            var popup = $("#saveSuccessful").data("dxPopup");
            popup.hide();
        },

        doNotNotify: function () {
            this.DoNotify = false;
            var popup = $("#saveSuccessful").data("dxPopup");
            popup.hide();
        },

        load: function () {
            var self = this;
            DXTremeClient.db.<xsl:value-of select="$FormularName"/>.byKey(params.id).done(function (data) {
                self.<xsl:value-of select="$FormularName"/>.fromJS(data);
            });
        },
        update: function () {
            DXTremeClient.db.<xsl:value-of select="$FormularName"/>.update(params.id, viewModel.<xsl:value-of select="$FormularName"/>.toJS_Save()).done(function () {
                //DXTremeClient.app.navigate("ContactDetails/" + params.id);
                //self.close();
            });
        },

        insert: function () {
            DXTremeClient.db.<xsl:value-of select="$FormularName"/>.insert(viewModel.<xsl:value-of select="$FormularName"/>.toJS()).done(function () {
                DXTremeClient.app.navigate("<xsl:value-of select="$FormularName"/>");
            });
        },

        viewShown: function () {
            var self = this;
            DXTremeClient.db.addErrorHandler(self.dbValidationErrorHandle);
            if (params.id !== undefined) {
                this.load();
            }
        },

        hideOverlay: function () {
            var overlay = $("#overlay").data("dxOverlay");
            overlay.hide();
        }
    };
    return viewModel;
};
</xsl:template>
</xsl:stylesheet>
