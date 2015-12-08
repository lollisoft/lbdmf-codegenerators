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

<xsl:template name="dxtreme.mobile.DetailView.js">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="Stereotype"/>
DXTremeClient.<xsl:value-of select="$FormularName"/>Details = function (params) {
<xsl:if test="$Stereotype='preferencepage'">
    var dataSource = ko.observableArray();
</xsl:if>
    var hidePopup = function () {
        var popup = $("#deleteConfirmation").data("dxPopup");
        popup.hide();
    };

    var viewModel = {
        SecurityDataLoaded: ko.observable(false),
        ErrorMessage: ko.observable(),
        CanEdit: ko.observable(false),
        UILevelSecurity: ko.observable(true),

<xsl:if test="$Stereotype='preferencepage'">
        dataSource: dataSource,
        dataSource: {
            store: DXTremeClient.db.ShoppingList,
            sort: [{ field: "ShoppingPrice", desc: false }],
            select: ["oid", "Amount", "ShoppingPrice"],
            map: function (item) {
                return new DXTremeClient.ShoppingListViewModel(item);
            }
        },
</xsl:if>

        id: params.id,

        <xsl:value-of select="$FormularName"/>: new DXTremeClient.<xsl:value-of select="$FormularName"/>ViewModel(),
        handleEditClick: function (e) {
            contactDetails = this;
            if (contactDetails.CanEdit) {
                DXTremeClient.app.navigate("<xsl:value-of select="$FormularName"/>Edit/" + params.id);
            }
        },
        securityDataLoaded: function () {
            viewModel.SecurityDataLoaded(true);
        },
        canEdit: function (callbackHandler) {
            var self = this;
            var callbackHandlers = new Array(callbackHandler, viewModel.securityDataLoaded);
            DXTremeClient.DataManipulationRight.IsGranted(self.<xsl:value-of select="$FormularName"/>.ObjectType, "", params.id, "Write", callbackHandlers);
        },
        dbValidationErrorHandle: function (error) {
            if (error.httpStatus == 403) {
                viewModel.ErrorMessage("Security error!\r\n" + error.description);
                var overlay = $("#overlay").data("dxOverlay");
                overlay.show();
            }
        },
<xsl:if test="$Stereotype='preferencepage'">
        hideRecentOrdersPopup: function () {
            var popup = $("#recentOrders").data("dxPopup");
            popup.hide();
        },
        showRecentOrdersPopup: function () {
            var popup = $("#recentOrders").data("dxPopup");
            popup.show();
        },
</xsl:if>
        hideOverlay: function () {
            var overlay = $("#overlay").data("dxOverlay");
            overlay.hide();
        },

        handleDelete: function () {
            var overlay = $("#deleteConfirmation").data("dxPopup");
            overlay.show();
        },

        handleConfirmDelete: function () {
            DXTremeClient.db.<xsl:value-of select="$FormularName"/>.remove(params.id).done(function () {
                DXTremeClient.app.navigate("<xsl:value-of select="$FormularName"/>", { target: "blank" });
            }).fail(hidePopup);
        },

        handleCancelDelete: function () {
            hidePopup();
        },
        viewShown: function () {
            contactDetails = this;
            DXTremeClient.db.addErrorHandler(contactDetails.dbValidationErrorHandle);
            DXTremeClient.db.<xsl:value-of select="$FormularName"/>.byKey(params.id).done(function (data) {
                contactDetails.<xsl:value-of select="$FormularName"/>.fromJS(data);

                contactDetails.canEdit(contactDetails.CanEdit);

                //CanReadMembers
                var mambers = new Array(<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/>"_<xsl:value-of select="$FieldName"/>"<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>);
                var oids = new Array(contactDetails.<xsl:value-of select="$FormularName"/>.oid());
                DXTremeClient.DataManipulationRight.CanReadMembers(contactDetails.<xsl:value-of select="$FormularName"/>.ObjectType, mambers, oids, contactDetails.loadData);
            });
        },
        loadData: function (data) {
            var objectHandle = viewModel.<xsl:value-of select="$FormularName"/>.ObjectType + "(" + viewModel.<xsl:value-of select="$FormularName"/>.oid() + ")";

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
			if (data[(objectHandle + "<xsl:value-of select="$FieldName"/>")] === "False") {
                viewModel.<xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FieldName"/>("Protected Content");
            }
</xsl:for-each>
        },
    };
    return viewModel;
};
</xsl:template>
</xsl:stylesheet>
