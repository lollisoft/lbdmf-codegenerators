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

<xsl:template name="IDesignCollaboration.cs">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="LastPublishVersion"/>
<xsl:param name="PublisherName"/>
<xsl:param name="SupportUrl"/>
<xsl:param name="ManifestCertificateThumbprint"/>
<xsl:param name="ManifestKeyFile"/>
<xsl:param name="DevExpressFileVersion"/>
<xsl:param name="DevExpressVersion"/><xsl:param name="USE_XPO"/><xsl:param name="DB_ENGINE"/>using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace ShellCommon
{
    // Generic interface to publish application designs
    public interface IDesignCollaboration
    {
        bool IsCollaborationEnabled();

        /// &lt;summary&gt;
        /// A user sets the scope for a design suggestion. The application scope is a link into
        /// the model behind the running application. If the user has the right to design other
        /// applications, it can be set. If not, the parameter is ignored and the feature is not
        /// active.
        /// &lt;/summary&gt;
        /// &lt;param name="applicationName"&gt;The application a user is testing out.&lt;/param&gt;
        /// &lt;param name="formName"&gt;The form a design is meant for, if present. Null otherwise.&lt;/param&gt;
        void SetScope(string applicationName, string formName);

        /// &lt;summary&gt;
        /// Any XML based form design that an application may produce.
        /// &lt;/summary&gt;
        /// &lt;param name="xmlDesign"&gt;&lt;/param&gt;
        void SetFormDesign(byte[] xmlDesign);

        /// &lt;summary&gt;
        /// To supply a screenshot, use thid function.
        /// &lt;/summary&gt;
        /// &lt;param name="screenShot"&gt;&lt;/param&gt;
        void SetFormDesignImage(byte[] screenShot);

        /// &lt;summary&gt;
        /// Share the design to other participants collaborating at the design stage.
        /// &lt;/summary&gt;
        void ShareDesign();
    }
}
</xsl:template>
</xsl:stylesheet>