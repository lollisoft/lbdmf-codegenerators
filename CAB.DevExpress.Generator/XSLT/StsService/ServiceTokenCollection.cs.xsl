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

<xsl:template name="StsServiceTokenCollection.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>using lbDMFStsService.Properties;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Configuration;
using System.Globalization;
using System.IdentityModel.Selectors;
using System.IdentityModel.Tokens;
using System.Linq;
using System.Runtime.Serialization;
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using System.Security.Principal;
using System.ServiceModel;
using System.ServiceModel.Channels;
using System.ServiceModel.Security;
using System.ServiceModel.Security.Tokens;
using System.Text;
using System.Xml;

namespace lbDMFStsService
{
    #region ServiceTokenCollection class
    public class ServiceTokenCollection : ConfigurationElementCollection
    {
        public ServiceTokenCollection()
            : base()
        {
        }

        public void Add(ConfigurationElement element)
        {
            if (element == null)
            {
                throw new ArgumentNullException("element");
            }

            BaseAdd(element);
        }

        protected override ConfigurationElement CreateNewElement()
        {
            return new ServiceTokenConfiguration();
        }

        protected override Object GetElementKey(ConfigurationElement element)
        {
            if (element == null)
            {
                throw new ArgumentNullException("element");
            }

            ServiceTokenConfiguration serviceTokenConfiguration = (ServiceTokenConfiguration)element;
            return new EndpointAddress(serviceTokenConfiguration.Uri.ToString());
        }

        internal bool Contains(EndpointAddress endpoint)
        {
            return Item(endpoint) != null;
        }

        internal ServiceTokenConfiguration Item(EndpointAddress endpoint)
        {
            foreach (ServiceTokenConfiguration ele in this)
            {
                if (ele.Uri == endpoint.Uri)
                {
                    return ele;
                }
            }

            return null;
        }
    }
    #endregion
}
</xsl:template>
</xsl:stylesheet>