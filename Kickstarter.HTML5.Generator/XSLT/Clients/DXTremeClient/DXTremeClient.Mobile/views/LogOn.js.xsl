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

<xsl:template name="dxtreme.mobile.LogOn.js">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>DXTremeClient.LogOn = function (params) {
    var viewModel = {
        Password: ko.observable(""),
        UserName: ko.observable(""),
        handleLogOnClick: function (e) {
            DXTremeClient.currentUser.UserName(viewModel.UserName());
            DXTremeClient.currentUser.Password(viewModel.Password())
            DXTremeClient.DataManipulationRight.IsUserAllowed(isUserAllowed);
        },
        hidePopup: function () {
            var popup = $("#logonFailedoverlay").data("dxPopup");
            popup.hide();
        },
    };
    var isUserAllowed = function (userAllowed) {
        if (userAllowed) {
            //DXTremeClient.DataManipulationRight.CurrentWebPreferenceId(currentPreferenceId
			DXTremeClient.app.navigate("Anwendungen");
        } else {
            var popup = $("#logonFailedoverlay").data("dxPopup");
            popup.show();
        }
    };
    var currentPreferenceId = function (preferenceId) {
        //DXTremeClient.app.navigate("");
        //DXTremeClient.app.navigate("WebPreferenceDetails/ab56b15a-ebe6-45c3-8f87-36fbff85000a");// + userId);
        
		//TODO: Here the main menu navigation should be hooked in.
		//DXTremeClient.app.navigate("WebPreferenceDetails/" + preferenceId);
        DXTremeClient.app.navigate("Benutzer");
    };
    return viewModel;
};
</xsl:template>
</xsl:stylesheet>
