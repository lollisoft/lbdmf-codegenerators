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

<xsl:template name="dxtreme.mobile.LogOn.dxview">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>&lt;div data-options="dxView : { name: 'LogOn', title: 'LogOn' } " &gt;
    &lt;div data-options="dxContent : { targetPlaceholder: 'myheader' } " &gt;
        &lt;div data-bind="dxToolbar: { items: [ { align: 'center', text: 'Log On' } ] }"&gt;
        &lt;/div&gt;
    &lt;/div&gt;
    &lt;div data-options="dxContent : { targetPlaceholder: 'content' } " &gt;
        &lt;div class="dx-fieldset"&gt;
            &lt;div class="dx-field"&gt;
                &lt;div class="dx-field-key"&gt;UserName&lt;/div&gt;
                &lt;div class="dx-field-value" data-bind="dxTextBox: { value: UserName, valueUpdateEvent: 'keyup' }"&gt;&lt;/div&gt;
            &lt;/div&gt;
            &lt;div class="dx-field"&gt;
                &lt;div class="dx-field-key"&gt;Password&lt;/div&gt;
                &lt;div class="dx-field-value" data-bind="dxTextBox: { mode: 'password', value: Password }"&gt;&lt;/div&gt;
            &lt;/div&gt;
            &lt;div class="dx-field"&gt;
                &lt;div class="dx-field-key"&gt;&lt;/div&gt;
                &lt;div class="dx-field-value" data-bind="dxButton: { text: 'Log On', disabled: !UserName(), clickAction: handleLogOnClick }"&gt;&lt;/div&gt;
            &lt;/div&gt;
            &lt;div id="logonFailedoverlay" data-bind="dxOverlay: { }"&gt;
                &lt;div style="color:red" data-bind="text: 'Logon failed'"&gt;&lt;/div&gt;
                &lt;div id="hideButton" data-bind="dxButton: { text: 'ok', clickAction: hideOverlay }"&gt;&lt;/div&gt;
            &lt;/div&gt;
        &lt;/div&gt;
    &lt;/div&gt;
&lt;/div&gt;
</xsl:template>
</xsl:stylesheet>
