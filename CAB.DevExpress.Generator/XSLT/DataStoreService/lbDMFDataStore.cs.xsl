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

<xsl:template name="DataStore.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="CustomDataStorePath"/><xsl:param name="CustomDataStoreFile"/>
using DevExpress.Xpo.DB;
using DevExpress.Xpo.Metadata;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Diagnostics;
using System.IdentityModel.Claims;
using System.IdentityModel.Policy;
using System.IO;
using System.Linq;
using System.ServiceModel;
using System.ServiceProcess;
using System.Text;
using System.Threading;

namespace <xsl:value-of select="$ApplicationName"/>DataStoreService
{
    public static class DataStoreFactory
    {
        static bool forceCreateSchema;

        public static bool ForceCreateSchema
        {
            get
            {
                return DataStoreFactory.forceCreateSchema;
            }
            set
            {
                DataStoreFactory.forceCreateSchema = value;
            }
        }

        public static IDataStore CreateDataStore()
        {
            IDataStore dataStoreSqLite;
            forceCreateSchema = false;
            try
            {
				<xsl:variable name="DBPath">
				<xsl:choose>
					<xsl:when test="$CustomDataStorePath!=''"><xsl:value-of select="$CustomDataStorePath"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="$ApplicationName"/>DataStoreService</xsl:otherwise>
				</xsl:choose>
				</xsl:variable>
				<xsl:variable name="DBFile">
				<xsl:choose>
					<xsl:when test="$CustomDataStoreFile!=''"><xsl:value-of select="$CustomDataStoreFile"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="$ApplicationName"/></xsl:otherwise>
				</xsl:choose>
				</xsl:variable>
			
                if (!Directory.Exists(@"C:\<xsl:value-of select="$DBPath"/>"))
                {
                    Directory.CreateDirectory(@"C:\<xsl:value-of select="$DBPath"/>");
                    forceCreateSchema = true;
                }

                dataStoreSqLite = DevExpress.Xpo.XpoDefault.GetConnectionProvider(

                DevExpress.Xpo.DB.SQLiteConnectionProvider.GetConnectionString(Path.Combine(@"C:\<xsl:value-of select="$DBPath"/>", @"<xsl:value-of select="$DBFile"/>.db3")),

                DevExpress.Xpo.DB.AutoCreateOption.DatabaseAndSchema);
            }
            catch (Exception e)
            {
                Trace.WriteLine("GetConnectionProvider could not get created: " + e.Message);
                throw;
            }

            return dataStoreSqLite;
        }
    }

    //&lt;sbStartService&gt;
    [ServiceBehaviorAttribute(InstanceContextMode = InstanceContextMode.Single)]
    public class <xsl:value-of select="$ApplicationName"/>DataStore : DataStoreService
    {
		public <xsl:value-of select="$ApplicationName"/>DataStore(IDataStore dataStore)
            : base(dataStore)
		{
		}
		
        public <xsl:value-of select="$ApplicationName"/>DataStore()
            : base(DataStoreFactory.CreateDataStore())
        {
            if (DataStoreFactory.ForceCreateSchema)
            {
<xsl:for-each select="dbtables/table[@anwendungenid=$ApplicationID]">
<xsl:variable name="TableID" select="@ID"/>
<xsl:variable name="TableName" select="@name"/>

<xsl:if test="position()=1">
					XPDictionary dict = new ReflectionDictionary();
					DBTable[] tables = dict.GetDataStoreSchema(typeof(<xsl:value-of select="$ApplicationName"/>Common.XPO.<xsl:value-of select="$TableName"/>).Assembly); //get all persistent classes from the assembly
					UpdateSchema(false, tables);
</xsl:if>

</xsl:for-each>
            }
        }
    }

    public class <xsl:value-of select="$ApplicationName"/>DataStoreServiceAuthorizationManager : ServiceAuthorizationManager
    {
        // Override AccessCheck to enforce access control requirements.
        public override bool CheckAccess(OperationContext operationContext)
        {
            AuthorizationContext authContext =
            operationContext.ServiceSecurityContext.AuthorizationContext;
            if (authContext.ClaimSets == null)
                return false;
            //if (authContext.ClaimSets.Count != 1)
            //    return false;
            ClaimSet myClaimSet = authContext.ClaimSets[1];
            //if (!IssuedBySTS_A(myClaimSet))
            //    return false;
            if (myClaimSet.Count != 4)
                return false;

            bool rolesFound = false;
            bool customFound = false;

            // Check for generally required claims
            foreach (var myClaim in myClaimSet)
            {
                if (myClaim.ClaimType == "http://schemas.microsoft.com/xsi/2005/05/role_meins/role")
                {
                    rolesFound = true;
                }

                //if (myClaim.ClaimType == "MyClaimType")
                //{
                customFound = true;
                //}
            }

            if (rolesFound &amp;&amp; customFound)
            {
                //TODO: Map actions against roles to be required from a database.
                string action = operationContext.IncomingMessageHeaders.Action;

                operationContext.ServiceSecurityContext.AuthorizationContext.Properties["Principal"] = Thread.CurrentPrincipal;

                return true;
            }

            return false;

            //Claim myClaim = myClaimSet[0];
            //if (myClaim.ClaimType == "http://www.tmpuri.org:userAuthenticated")
            //{
            //    string resource = myClaim.Resource as string;
            //    if (resource == null)
            //        return false;
            //    if (resource != "true")
            //        return false;
            //    return true;
            //}
            //else
            //    return false;
        }

        //// This helper method checks whether SAML Token was issued by STS-A. 
        //// It compares the Thumbprint Claim of the Issuer against the 
        //// Certificate of STS-A.
        //private bool IssuedBySTS_A(ClaimSet myClaimSet)
        //{
        //    ClaimSet issuerClaimSet = myClaimSet.Issuer;
        //    if (issuerClaimSet == null)
        //        return false;
        //    if (issuerClaimSet.Count != 1)
        //        return false;
        //    Claim issuerClaim = issuerClaimSet[0];
        //    if (issuerClaim.ClaimType != ClaimTypes.Thumbprint)
        //        return false;
        //    if (issuerClaim.Resource == null)
        //        return false;
        //    byte[] claimThumbprint = (byte[])issuerClaim.Resource;
        //    // It is assumed that stsA_Certificate is a variable of type X509Certificate2
        //    // that is initialized with the Certificate of STS-A.
        //    X509Certificate2 stsA_Certificate = GetStsACertificate();

        //    byte[] certThumbprint = stsA_Certificate.GetCertHash();
        //    if (claimThumbprint.Length != certThumbprint.Length)
        //        return false;
        //    for (int i = 0; i &lt; claimThumbprint.Length; i++)
        //    {
        //        if (claimThumbprint[i] != certThumbprint[i])
        //            return false;
        //    }
        //    return true;
        //}
    }

	
}
</xsl:template>
</xsl:stylesheet>