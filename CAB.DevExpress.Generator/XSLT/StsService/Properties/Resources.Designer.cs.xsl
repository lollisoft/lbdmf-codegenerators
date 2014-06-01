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

<xsl:template name="StsResources.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="SUPPORT_BROKERED_AUTH"/><xsl:param name="StsBaseAddress"/><xsl:param name="DataStoreBaseAddress"/>//------------------------------------------------------------------------------
// &lt;auto-generated&gt;
//     Dieser Code wurde von einem Tool generiert.
//     Laufzeitversion:4.0.30319.18444
//
//     Änderungen an dieser Datei können falsches Verhalten verursachen und gehen verloren, wenn
//     der Code erneut generiert wird.
// &lt;/auto-generated&gt;
//------------------------------------------------------------------------------

namespace lbDMFStsService.Properties {
    using System;
    
    
    /// &lt;summary&gt;
    ///   Eine stark typisierte Ressourcenklasse zum Suchen von lokalisierten Zeichenfolgen usw.
    /// &lt;/summary&gt;
    // Diese Klasse wurde von der StronglyTypedResourceBuilder automatisch generiert
    // -Klasse über ein Tool wie ResGen oder Visual Studio automatisch generiert.
    // Um einen Member hinzuzufügen oder zu entfernen, bearbeiten Sie die .ResX-Datei und führen dann ResGen
    // mit der /str-Option erneut aus, oder Sie erstellen Ihr VS-Projekt neu.
    [global::System.CodeDom.Compiler.GeneratedCodeAttribute("System.Resources.Tools.StronglyTypedResourceBuilder", "4.0.0.0")]
    [global::System.Diagnostics.DebuggerNonUserCodeAttribute()]
    [global::System.Runtime.CompilerServices.CompilerGeneratedAttribute()]
    public class Resources {
        
        private static global::System.Resources.ResourceManager resourceMan;
        
        private static global::System.Globalization.CultureInfo resourceCulture;
        
        [global::System.Diagnostics.CodeAnalysis.SuppressMessageAttribute("Microsoft.Performance", "CA1811:AvoidUncalledPrivateCode")]
        internal Resources() {
        }
        
        /// &lt;summary&gt;
        ///   Gibt die zwischengespeicherte ResourceManager-Instanz zurück, die von dieser Klasse verwendet wird.
        /// &lt;/summary&gt;
        [global::System.ComponentModel.EditorBrowsableAttribute(global::System.ComponentModel.EditorBrowsableState.Advanced)]
        public static global::System.Resources.ResourceManager ResourceManager {
            get {
                if (object.ReferenceEquals(resourceMan, null)) {
                    global::System.Resources.ResourceManager temp = new global::System.Resources.ResourceManager("lbDMFStsService.Properties.Resources", typeof(Resources).Assembly);
                    resourceMan = temp;
                }
                return resourceMan;
            }
        }
        
        /// &lt;summary&gt;
        ///   Überschreibt die CurrentUICulture-Eigenschaft des aktuellen Threads für alle
        ///   Ressourcenzuordnungen, die diese stark typisierte Ressourcenklasse verwenden.
        /// &lt;/summary&gt;
        [global::System.ComponentModel.EditorBrowsableAttribute(global::System.ComponentModel.EditorBrowsableState.Advanced)]
        public static global::System.Globalization.CultureInfo Culture {
            get {
                return resourceCulture;
            }
            set {
                resourceCulture = value;
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die The service could not locate the certificate specified in the configuration file {0} ähnelt.
        /// &lt;/summary&gt;
        public static string CertificateNotFound {
            get {
                return ResourceManager.GetString("CertificateNotFound", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die Error, the configuration section was not initialized ähnelt.
        /// &lt;/summary&gt;
        public static string ConfigurationNotInitialized {
            get {
                return ResourceManager.GetString("ConfigurationNotInitialized", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die An unexpected error occurs during the load of the configuration section ähnelt.
        /// &lt;/summary&gt;
        public static string ConfigurationUnexpectedError {
            get {
                return ResourceManager.GetString("ConfigurationUnexpectedError", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die The proof token is required and it was not created by the service ähnelt.
        /// &lt;/summary&gt;
        public static string InvalidProofToken {
            get {
                return ResourceManager.GetString("InvalidProofToken", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die Unsopported key type &amp;apos;{0}&amp;apos; ähnelt.
        /// &lt;/summary&gt;
        public static string UnsuportedKeyType {
            get {
                return ResourceManager.GetString("UnsuportedKeyType", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die This implementation does not support Asymmetric proof keys ähnelt.
        /// &lt;/summary&gt;
        public static string UnsupportedAsymmetricKeyType {
            get {
                return ResourceManager.GetString("UnsupportedAsymmetricKeyType", resourceCulture);
            }
        }
        
        /// &lt;summary&gt;
        ///   Sucht eine lokalisierte Zeichenfolge, die Unsupported token type &amp;apos;{0}&amp;apos;. ähnelt.
        /// &lt;/summary&gt;
        public static string UnsupportedTokenType {
            get {
                return ResourceManager.GetString("UnsupportedTokenType", resourceCulture);
            }
        }
    }
}
</xsl:template>
</xsl:stylesheet>