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

<xsl:template name="CustomAuthenticationDataService.svc.cs"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using BusinessObjectsLibrary;
using DataProvider;
using DevExpress.Data.Filtering;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.Security;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using DevExpress.Xpo.Exceptions;
using System;
using System.Collections.Generic;
using System.Data.Services;
using System.Data.Services.Common;
using System.Linq;
using System.Reflection;
using System.ServiceModel;
using System.ServiceModel.Activation;
using System.ServiceModel.Web;
using System.Web;

namespace CustomAuthenticationService {
    [JSONPSupportBehaviorAttribute]
    [AspNetCompatibilityRequirements(RequirementsMode = AspNetCompatibilityRequirementsMode.Required)]
    [ServiceBehavior(InstanceContextMode = InstanceContextMode.PerCall, MaxItemsInObjectGraph = System.Int32.MaxValue, ConcurrencyMode = ConcurrencyMode.Multiple)]
    public class CustomAuthenticationDataService : XpoDataServiceV3, System.Data.Services.IRequestHandler {
        private DataServiceHelper _dataServiceHelper;

        static Dictionary&lt;string, EntitySetRights&gt; permissions = new Dictionary&lt;string, EntitySetRights&gt; 
        {
<xsl:for-each select="formulare/formular[@applicationid=$ApplicationID][@typid='1']">
<xsl:variable name="FormularID" select="@ID"/>
<xsl:variable name="tempFormularName" select="@name"/>
<xsl:variable name="FormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempFormularName"/>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'-'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="'>'"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
		</xsl:with-param>
		<xsl:with-param name="substringIn" select="' '"/>
		<xsl:with-param name="substringOut" select="''"/>
	</xsl:call-template>
</xsl:variable>
            { "<xsl:value-of select="$FormularName"/>", EntitySetRights.All },
</xsl:for-each>
        };

        public CustomAuthenticationDataService()
            : this(new HttpContextWrapper(HttpContext.Current)) {
        }
        public CustomAuthenticationDataService(HttpContextBase httpContext)
            : this(httpContext, new CustomAuthenticationServiceHelper(), "CustomAuthenticationService") {
        }
        public CustomAuthenticationDataService(HttpContextBase httpContext, DataServiceHelper dataServiceHelper, string containerName) :
            base(new MyContext(containerName, dataServiceHelper.NamespaceName, dataServiceHelper.CreateDataLayer())) {
            if((httpContext == null) &amp;&amp; (HttpContext.Current == null)) {
                throw new ArgumentNullException("context", "The context cannot be null if not running on a Web context.");
            }
            _dataServiceHelper = dataServiceHelper;
        }
        public static void InitializeService(DataServiceConfiguration config) {
            //config.SetEntitySetAccessRule("*", EntitySetRights.All);

            foreach (var permission in permissions) 
            {
                config.SetEntitySetAccessRule(permission.Key, permission.Value);
            }

            config.SetServiceOperationAccessRule("IsGranted", ServiceOperationRights.AllRead);
            config.SetServiceOperationAccessRule("IsUserAllowed", ServiceOperationRights.AllRead);
            config.SetServiceOperationAccessRule("CanReadMembers", ServiceOperationRights.AllRead);
            config.SetServiceOperationAccessRule("CurrentUserId", ServiceOperationRights.AllRead);
            //config.SetServiceOperationAccessRule("CurrentWebPreferenceId", ServiceOperationRights.AllRead);
            config.DataServiceBehavior.MaxProtocolVersion = DataServiceProtocolVersion.V3;
            config.DataServiceBehavior.AcceptProjectionRequests = true;
        }
        protected override void HandleException(HandleExceptionArgs args) {
            if(args.Exception.GetType() == typeof(ObjectLayerSecurityException)) {
                //Forbidden
                args.Exception = new DataServiceException(403, args.Exception.Message);
            }
            base.HandleException(args);
        }

        [WebGet]
        public bool IsGranted(string objectType, string memberName, string objectHandle, string operation) {
            Type type = XafTypesInfo.Instance.FindTypeInfo(objectType).Type;
            bool value = ((IRequestSecurity)SecuritySystem.Instance).IsGranted(new ClientPermissionRequest(type, memberName, objectHandle, operation));

            string key = objectType.Replace("BusinessObjectsLibrary.", "");

            if (permissions.ContainsKey(key) &amp;&amp; permissions[key] == EntitySetRights.AllRead &amp;&amp; operation == "Write") return false;
            if (permissions.ContainsKey(key) &amp;&amp; permissions[key] == EntitySetRights.AllRead &amp;&amp; operation == "Delete") return false;

            return value;
        }

        [WebGet]
        public IEnumerable&lt;string&gt; CanReadMembers(string objectType, string membersName, string targetObjectsHandle)
        {
            List&lt;string&gt; _membersName = new List&lt;string&gt;(membersName.Split(';'));
            List&lt;string&gt; _targetObjectsHandle = new List&lt;string&gt;(targetObjectsHandle.Split(';'));
            Type type = XafTypesInfo.Instance.FindTypeInfo(objectType).Type;

            List&lt;IPermissionRequest&gt; permissionRequests = new List&lt;IPermissionRequest&gt;();
            foreach (string memberName in _membersName)
            {
                foreach (string objectHandle in _targetObjectsHandle)
                {
                    permissionRequests.Add(new ClientPermissionRequest(type, memberName, objectHandle, SecurityOperations.Read));
                }
            }

            IList&lt;bool&gt; serverRequestResult = ((IRequestSecurity)SecuritySystem.Instance).IsGranted(permissionRequests);
            List&lt;string&gt; result = new List&lt;string&gt;();
            for (int i = 0; i &lt; serverRequestResult.Count; i++)
            {
                ClientPermissionRequest request = (ClientPermissionRequest)permissionRequests[i];
                result.Add(request.ObjectType + ";" + request.TargetObjectHandle + ";" + request.MemberName + ";" + request.Operation + ";" + serverRequestResult[i].ToString());
            }
            return result;
        }
        [WebGet]
        public bool IsUserAllowed() {
            return true;
        }
        [WebGet]
        public Guid CurrentUserId()
        {
            return (Guid)SecuritySystem.Instance.UserId;
        }
/*
        [WebGet]
        public Guid CurrentWebPreferenceId()
        {
			//TODO: Comment out, if the class named WebPreference is not in the model. The WebPreference can be used to support users storing their web based settings.
			// There is not yet a usable modeling element defined except to exactly create a class with this name and properties as of used here and propably in the web client.
			// Note: There is also a foreign key relation to the user in the existing backend code.
            using (var uow = _dataServiceHelper.CreateSession(AutoCreateOption.None))
            {
                var webPreference = uow.FindObject&lt;WebPreference&gt;(new BinaryOperator("OwnerId", ((Guid)SecuritySystem.Instance.UserId).ToString()));

                if (webPreference == null) 
                {
                    WebPreference newPreference = new WebPreference(uow) {
                        OwnerId = (Guid)SecuritySystem.Instance.UserId,
                        Name = SecuritySystem.Instance.UserName,
                        ShoppingEntriesToDisplay = "5"
                    };

                    //uow.Save(newPreference);
                    uow.CommitChanges();
                    webPreference = uow.FindObject&lt;WebPreference&gt;(new BinaryOperator("OwnerId", ((Guid)SecuritySystem.Instance.UserId).ToString()));
                }

                return webPreference.Oid;
            }

            return Guid.Empty;
        }
*/		
    }
}
</xsl:template>
</xsl:stylesheet>
