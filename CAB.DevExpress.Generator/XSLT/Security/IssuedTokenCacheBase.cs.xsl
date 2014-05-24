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

<xsl:template name="IssuedTokenCacheBase.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="USE_AUTH"/>
<xsl:param name="AUTH_METHOD"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/>
<xsl:param name="USE_XPO"/>using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IdentityModel.Policy;
using System.IdentityModel.Selectors;
using System.IdentityModel.Tokens;
using System.IO;
using System.ServiceModel;
using System.ServiceModel.Description;
using System.ServiceModel.Security;
using System.ServiceModel.Security.Tokens;
using System.Text;
using System.Threading;
using System.Xml;

namespace <xsl:value-of select="$ApplicationName"/>Security
{
    public abstract class IssuedTokenCacheBase : IssuedTokenCache
    {
        Dictionary&lt;Key, GenericXmlSecurityToken&gt; cache;
        Object thisLock;

        protected IssuedTokenCacheBase()
        {
            cache = new Dictionary&lt;Key, GenericXmlSecurityToken&gt;();
            thisLock = new Object();
        }

        protected Dictionary&lt;Key, GenericXmlSecurityToken&gt; Cache
        {
            get
            {
                return this.cache;
            }
        }

        protected abstract void OnTokenAdded(Key key, GenericXmlSecurityToken token);

        protected abstract void OnTokenRemoved(Key key);

        public override void AddToken(GenericXmlSecurityToken token, EndpointAddress target, EndpointAddress issuer)
        {
            if (token == null)
            {
                throw new ArgumentNullException("token");
            }
            if (target == null)
            {
                throw new ArgumentNullException("target");
            }
            lock (thisLock)
            {
                Key key = new Key(target.Uri, (issuer == null) ? null : issuer.Uri);
                this.cache.Add(key, token);
                OnTokenAdded(key, token);
            }
        }

        public override bool TryGetToken(EndpointAddress target, EndpointAddress issuer, out GenericXmlSecurityToken cachedToken)
        {
            if (target == null)
            {
                throw new ArgumentNullException("target");
            }
            cachedToken = null;
            lock (thisLock)
            {
                GenericXmlSecurityToken tmp;
                Key key = new Key(target.Uri, issuer == null ? null : issuer.Uri);
                if (this.cache.TryGetValue(key, out tmp))
                {
                    // if the cached token is going to expire soon, remove it from the cache and return a cache miss
                    if (tmp.ValidTo &lt; DateTime.UtcNow + TimeSpan.FromMinutes(1))
                    {
                        this.cache.Remove(key);
                        OnTokenRemoved(key);
                    }
                    else
                    {
                        cachedToken = tmp;
                    }
                }
            }
            return (cachedToken != null);
        }


        protected class Key
        {
            Uri target;
            Uri issuer;

            public Key(Uri target, Uri issuer)
            {
                this.target = target;
                this.issuer = issuer;
            }

            public Uri Target
            {
                get
                {
                    return this.target;
                }
            }

            public Uri Issuer
            {
                get
                {
                    return this.issuer;
                }
            }

            public override bool Equals(object obj)
            {
                Key other = obj as Key;
                if (other == null)
                {
                    return false;
                }
                bool result = (target == null &amp;&amp; other.target == null) || target.Equals(other.target);
                if (result)
                {
                    result = (issuer == null &amp;&amp; other.issuer == null) || issuer.Equals(other.issuer);
                }
                return result;
            }

            public override int GetHashCode()
            {
                int hc1 = (this.target == null) ? 0 : this.target.GetHashCode();
                int hc2 = (this.issuer == null) ? 0 : this.issuer.GetHashCode();
                return (hc1 ^ hc2);
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>