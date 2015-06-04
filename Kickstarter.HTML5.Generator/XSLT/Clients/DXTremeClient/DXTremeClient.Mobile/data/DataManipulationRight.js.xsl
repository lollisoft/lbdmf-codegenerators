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

<xsl:template name="DataManipulationRight.js"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>var MakeClass = function () {
    return function (args) {
        if (this instanceof arguments.callee) {
            if (typeof this.__construct == "function") this.__construct.apply(this, args);
        } else return new arguments.callee(arguments);
    };
}
var NewClass = function (variables, constructor, functions) {
    var retn = MakeClass();
    for (var key in variables) {
        retn.prototype[key] = variables[key];
    }
    for (var key in functions) {
        retn.prototype[key] = functions[key];
    }
    retn.prototype.__construct = constructor;
    return retn;
}
var canReadMembersCallBack = function (data) {

}
var mycallback = function (data) {

}
var DataManipulationRight = NewClass({
}, function (serviceUrl) {
    this.serviceUrl = serviceUrl;
}, {
    "IsGranted": function (objectType, memberName, oid, operation, callbackHandlers) {
        var objectHandle = objectType + "(" + oid + ")";
        var _data = "objectType='" + objectType + "'&amp;memberName='" + memberName + "'&amp;objectHandle='" + objectHandle + "'&amp;operation='" + operation + "'";
        var callbackHandlerWrapper = function (data) {
            for (var key in callbackHandlers) {
                callbackHandlers[key](data["IsGranted"]);
            }
        }
        this.ajaxRequest(_data, "IsGranted", callbackHandlerWrapper, "mycallback");
    },
    "CurrentUserId": function (callbackHandler) {
        var callbackHandlerWrapper = function (data) {
            callbackHandler(data["CurrentUserId"]);
        }
        this.ajaxRequest(null, "CurrentUserId", callbackHandlerWrapper, "mycallback");
    },
    "CurrentWebPreferenceId": function (callbackHandler) {
        var callbackHandlerWrapper = function (data) {
            callbackHandler(data["CurrentWebPreferenceId"]);
        }
        this.ajaxRequest(null, "CurrentWebPreferenceId", callbackHandlerWrapper, "mycallback");
    },
    "IsUserAllowed": function (callbackHandler) {
        var callbackHandlerWrapper = function (data) {
            callbackHandler(data["IsUserAllowed"]);
        }
        this.ajaxRequest(null, "IsUserAllowed", callbackHandlerWrapper, "mycallback");
    },
    "CanReadMembers": function (objectType, membersName, oids, callbackHandler) { //membersName and oids is string[]
        for (var key in oids) {
            oids[key] = objectType + "(" + oids[key] + ")";
        }
        var _data = "objectType='" + objectType + "'&amp;membersName='" + membersName.join(";") + "'&amp;targetObjectsHandle='" + oids.join(";") + "'";
        var callbackHandlerWrapper = function (data) {
            var canReadMembers = new Array();
            for (var key in data) {
                var keyValue = data[key].split(";");
                canReadMembers[keyValue[0]] = keyValue[1];
            }
            callbackHandler(canReadMembers);
        }
        this.ajaxRequest(_data, "CanReadMembers", callbackHandlerWrapper, "canReadMembersCallBack");
    },
    "ajaxRequest": function (_data, serviceOperationName, callbackHandler, callbackMethodName) {
        var _url = this.serviceUrl + "/" + serviceOperationName + "?$format=json&amp;$callback=" + callbackMethodName + this.userCredentials();
        $.ajax({
            type: "GET",
            url: _url,
            data: _data,
            async: true,
            timeout: 10000,
            contentType: "application/json; charset=utf-8",
            jsonpCallback: callbackMethodName,
            dataType: "jsonp",
            success: function (data) {
                if (callbackHandler) {
                    callbackHandler(data.d);
                }
            },
            error: function (xhr, status, error) {
                if (callbackHandler) {
                    callbackHandler(error);
                }
            }
        });
    },
    "userCredentials": function () {
        return "&amp;UserName=" + DXTremeClient.currentUser.UserName() + "&amp;Password=" + DXTremeClient.currentUser.Password() + "";
    }
});
</xsl:template>
</xsl:stylesheet>