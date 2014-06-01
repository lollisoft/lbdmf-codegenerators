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

<xsl:template name="StsSTSConfiguration.cs">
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
    /// &lt;summary&gt;
    /// STS Configuration section
    /// &lt;/summary&gt;
    public sealed class STSConfiguration : ConfigurationSection
    {
        const string SectionName = "lbDMFStsService";

        private ConfigurationProperty _samlTokenIssuerConfiguration = new ConfigurationProperty("samlTokenIssuer", typeof(STSTokenIssuerConfiguration), null, ConfigurationPropertyOptions.None);
        private ConfigurationPropertyCollection _properties = new ConfigurationPropertyCollection();

        static STSConfiguration _configuration = null;
        static Exception _configurationException = null;
        static object _configurationLock = new object();

        static STSConfiguration Current
        {
            get
            {
                if (_configuration == null)
                {
                    lock (_configurationLock)
                    {
                        if (_configuration == null)
                        {
                            STSConfiguration configuration = null;

                            if (_configurationException == null)
                            {
                                try
                                {
                                    if (configuration == null)
                                    {
                                        configuration = (STSConfiguration)ConfigurationManager.GetSection(STSConfiguration.SectionName);
                                    }
                                }
                                catch (Exception ex)
                                {
                                    //
                                    // Cache the exception for perf reason
                                    //
                                    _configurationException = ex;

                                    //
                                    // rethrow
                                    //
                                    throw new ConfigurationErrorsException(Resources.ConfigurationUnexpectedError, ex);
                                }
                            }
                            else
                            {
                                //
                                // rethrow
                                //
                                throw new ConfigurationErrorsException(Resources.ConfigurationUnexpectedError, _configurationException);
                            }

                            if (configuration == null)
                            {
                                configuration = new STSConfiguration();
                            }

                            _configuration = configuration;
                        }
                    }
                }

                return _configuration;
            }
        }

        public STSConfiguration()
            : base()
        {
            _properties.Add(_samlTokenIssuerConfiguration);
        }

        protected override ConfigurationPropertyCollection Properties
        {
            get
            {
                return _properties;
            }
        }

        private static void Initialize()
        {
            // Just load up the config, if not already loaded.
            STSConfiguration config = STSConfiguration.Current;
        }
        public static STSTokenIssuerConfiguration SamlTokenIssuerConfiguration
        {
            get
            {
                Initialize();
                return (STSTokenIssuerConfiguration)_configuration[_configuration._samlTokenIssuerConfiguration];
            }
        }

    }
}
</xsl:template>
</xsl:stylesheet>