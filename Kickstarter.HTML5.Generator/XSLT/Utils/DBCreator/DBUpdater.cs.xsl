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

<xsl:template name="DBUpdater.cs"><xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using BusinessObjectsLibrary;
using DataProvider;
using DBCreator.Properties;
using DevExpress.Data.Filtering;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.Security;
using DevExpress.ExpressApp.Security.Strategy;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using DevExpress.Xpo.Metadata;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Security.Principal;
using System.Web;

namespace DBCreator {
    public class DBUpdater {
        IObjectSpace objectSpace;
        public DBUpdater(string connectionString, Assembly[] assemblies) {
            DataServiceHelper dataServiceHelper = new DataServiceHelper(connectionString, assemblies, "");
            objectSpace = dataServiceHelper.ObjectSpaceProvider.CreateUpdatingObjectSpace(true);
        }
        public DBUpdater(IObjectSpace objectSpace) {
            this.objectSpace = objectSpace;
        }
        public void CreateDB() {
            CreateTestData();
        }
        public void AddNewUser(string userName, string lastName, string email, System.Drawing.Image photo, string password) {
            string criteria = string.Format("UserName == '{0}'", userName);
            SecuritySystemUser newUser = objectSpace.FindObject&lt;SecuritySystemUser&gt;(CriteriaOperator.Parse(criteria));
            if(newUser == null) {
                newUser = objectSpace.CreateObject&lt;SecuritySystemUser&gt;();
                newUser.UserName = userName;
                newUser.SetPassword(password);

                SecuritySystemRole userRole = objectSpace.FindObject&lt;SecuritySystemRole&gt;(new BinaryOperator("Name", "Users"));
                newUser.Roles.Add(userRole);
                newUser.Save();
                objectSpace.CommitChanges();
            }
			//TODO: Define a Contact class in your UML model that is used here to create a contact for the user account that is being created.
            //AddContact(userName, lastName);//, email, photo, newUser.Oid);
        }
		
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

        public void Add<xsl:value-of select="$FormularName"/>(<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
		<xsl:variable name="FieldName" select="@name"/>string _<xsl:value-of select="$FieldName"/>
		<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>) {
            string criteria = string.Format("<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">_<xsl:variable name="FieldName" select="@name"/>
			<xsl:value-of select="$FieldName"/> == '{<xsl:value-of select="position()-1"/>}'<xsl:if test="position()!=last()"> &amp;&amp; </xsl:if></xsl:for-each>", <xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/>_<xsl:value-of select="$FieldName"/><xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>);
            <xsl:value-of select="$FormularName"/> newUser<xsl:value-of select="$FormularName"/> = objectSpace.FindObject&lt;<xsl:value-of select="$FormularName"/>&gt;(CriteriaOperator.Parse(criteria));
            if(newUser<xsl:value-of select="$FormularName"/> == null) {
                newUser<xsl:value-of select="$FormularName"/> = objectSpace.CreateObject&lt;<xsl:value-of select="$FormularName"/>&gt;();
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
                newUser<xsl:value-of select="$FormularName"/>._<xsl:value-of select="$FieldName"/> = _<xsl:value-of select="$FieldName"/>;
</xsl:for-each>
                objectSpace.CommitChanges();
            }
        }

</xsl:for-each>
		

        private void CreateTestData() {
            CreateAdminRole();
            CreateUserRole();
            objectSpace.CommitChanges();

            //AddContact("Mary", "Tellitson", "mary_tellitson@md.com");//, Resource.Mary, Guid.NewGuid());
            //AddContact("Advanced User", "Protected", "Protected Object.com";//, null, Guid.NewGuid());
			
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
            Add<xsl:value-of select="$FormularName"/>(<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:variable name="FieldName" select="@name"/>"<xsl:value-of select="$FieldName"/> <xsl:value-of select="position()"/>"<xsl:if test="position()!=last()">, </xsl:if></xsl:for-each>);
</xsl:for-each>
			
			
            //AddNewUser("Sam", "Tellitson", "sam_tellitson@md.com";//, Resource.Sam, "");
            //AddNewUser("John", "Nilsen", "john_nilsen@md.com";//, Resource.John, "");
            ////AddNewUser(WindowsIdentity.GetCurrent().Name, "", "";//, null, "");

            objectSpace.CommitChanges();
        }
        private void CreateAdminRole() {
            SecuritySystemUser userAdmin = objectSpace.FindObject&lt;SecuritySystemUser&gt;(new BinaryOperator("UserName", "Admin"));
            if(userAdmin == null) {
                userAdmin = objectSpace.CreateObject&lt;SecuritySystemUser&gt;();
                userAdmin.UserName = "Admin";
                userAdmin.SetPassword("");

                SecuritySystemRole adminRole = objectSpace.FindObject&lt;SecuritySystemRole&gt;(new BinaryOperator("Name", "Administrators"));
                if(adminRole == null) {
                    adminRole = objectSpace.CreateObject&lt;SecuritySystemRole&gt;();
                    adminRole.Name = "Administrators";
                }
                adminRole.IsAdministrative = true;
                userAdmin.Roles.Add(adminRole);
            }
        }
        private void CreateUserRole() {
            SecuritySystemRole userRole = objectSpace.FindObject&lt;SecuritySystemRole&gt;(new BinaryOperator("Name", "Users"));
            if(userRole == null) {
                userRole = objectSpace.CreateObject&lt;SecuritySystemRole&gt;();
                userRole.Name = "Users";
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
                SecuritySystemTypePermissionObject typePermissions<xsl:value-of select="$FormularName"/> = objectSpace.CreateObject&lt;SecuritySystemTypePermissionObject&gt;();
                typePermissions<xsl:value-of select="$FormularName"/>.TargetType = typeof(<xsl:value-of select="$FormularName"/>);
                typePermissions<xsl:value-of select="$FormularName"/>.AllowNavigate = true;
                typePermissions<xsl:value-of select="$FormularName"/>.Save();
                userRole.TypePermissions.Add(typePermissions<xsl:value-of select="$FormularName"/>);
/*
                SecuritySystemMemberPermissionsObject readOnlyMemberPermission = objectSpace.CreateObject&lt;SecuritySystemMemberPermissionsObject&gt;();
                readOnlyMemberPermission.Members = "FirstName; Photo";
                readOnlyMemberPermission.AllowRead = true;
                readOnlyMemberPermission.Save();
                typePermissions<xsl:value-of select="$FormularName"/>.MemberPermissions.Add(readOnlyMemberPermission);
*/
                SecuritySystemObjectPermissionsObject fullAccessObjectPermission<xsl:value-of select="$FormularName"/> = objectSpace.CreateObject&lt;SecuritySystemObjectPermissionsObject&gt;();
                fullAccessObjectPermission<xsl:value-of select="$FormularName"/>.Criteria = "[OwnerId] = CurrentUserId()";
                fullAccessObjectPermission<xsl:value-of select="$FormularName"/>.AllowNavigate = true;
                fullAccessObjectPermission<xsl:value-of select="$FormularName"/>.AllowRead = true;
                fullAccessObjectPermission<xsl:value-of select="$FormularName"/>.AllowWrite = true;
                fullAccessObjectPermission<xsl:value-of select="$FormularName"/>.Save();
                typePermissions<xsl:value-of select="$FormularName"/>.ObjectPermissions.Add(fullAccessObjectPermission<xsl:value-of select="$FormularName"/>);
/*
                SecuritySystemObjectPermissionsObject protectedContentObjectPermission = objectSpace.CreateObject&lt;SecuritySystemObjectPermissionsObject&gt;();
                protectedContentObjectPermission.Criteria = "[LastName] Not Like '%Protected%'";
                protectedContentObjectPermission.AllowNavigate = true;
                protectedContentObjectPermission.AllowRead = true;
                protectedContentObjectPermission.Save();
                typePermissions<xsl:value-of select="$FormularName"/>.ObjectPermissions.Add(protectedContentObjectPermission);
*/
</xsl:for-each>
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>
