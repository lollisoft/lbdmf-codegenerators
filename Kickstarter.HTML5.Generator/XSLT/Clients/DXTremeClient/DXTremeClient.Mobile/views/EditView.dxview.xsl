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

<xsl:template name="dxtreme.mobile.EditView.dxview">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularID"/><xsl:param name="FormularName"/>
&lt;div data-options="dxView : { name: '<xsl:value-of select="$FormularName"/>Edit', title: '<xsl:value-of select="$FormularName"/>' } "&gt;
    &lt;div data-bind="dxCommand: { action: handleSave, id: 'save', title: 'Save', icon: 'save' }"&gt;&lt;/div&gt;
    &lt;div data-options="dxContent : { targetPlaceholder: 'myheader' } "&gt;
        &lt;div data-bind="dxToolbar: {
    items: [
            { align: 'center', text: '<xsl:value-of select="$FormularName"/>' },
            { align: 'right', widget: 'button', options: { text: 'Save', clickAction: handleSave, icon: 'save' } },
            { align: 'left', widget: 'button', options: { text: 'Cancel', clickAction: '#_back', icon: 'close' } }
    ]
}"&gt;
        &lt;/div&gt;
    &lt;/div&gt;
    &lt;div data-options="dxContent : { targetPlaceholder: 'content' } "&gt;
        &lt;div data-bind="dxScrollView: {}"&gt;
            &lt;div class="dx-fieldset"&gt;
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
                    &lt;div class="<xsl:value-of select="$FormularName"/>-<xsl:value-of select="$FieldName"/>" data-bind="text: $data.<xsl:value-of select="$FieldName"/>"&gt;&lt;/div&gt;
				&lt;div class="dx-field"&gt;
                    &lt;div class="dx-field-label"&gt;<xsl:value-of select="$FieldName"/>: &lt;/div&gt;
                    &lt;div class="dx-field-value" data-bind="dxTextBox: { value: <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FieldName"/>, placeholder: 'Enter <xsl:value-of select="$FieldName"/>' }"&gt;&lt;/div&gt;
                &lt;/div&gt;
</xsl:for-each>
                &lt;div id="overlay" data-bind="dxOverlay: {}"&gt;
                    &lt;div data-bind="text: ErrorMessage"&gt;&lt;/div&gt;
                    &lt;div id="hideButton" data-bind="dxButton: { text: 'Close', clickAction: hideOverlay }"&gt;&lt;/div&gt;
                &lt;/div&gt;
            &lt;/div&gt;
            &lt;br&gt;
            &lt;br&gt;
        &lt;/div&gt;
        &lt;div id="saveSuccessful" data-bind="dxPopup: { width: 270, height: 150, title: 'Data saved' }"&gt;
            &lt;div class="msg"&gt;The changes jou have made, are successfully saved&lt;/div&gt;
            &lt;div class="msg-button-left" data-bind="dxButton: { text: 'Ok', clickAction: handleSaveSuccessful }"&gt;&lt;/div&gt;
            &lt;div class="msg-button-right" data-bind="dxButton: { text: 'Do not notify', clickAction: doNotNotify }"&gt;&lt;/div&gt;
        &lt;/div&gt;
    &lt;/div&gt;
&lt;/div&gt;
</xsl:template>
</xsl:stylesheet>