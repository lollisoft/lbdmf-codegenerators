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

<xsl:template name="dxtreme.mobile.DetailView.dxview">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="Stereotype"/>
&lt;div data-options="dxView : { name: '<xsl:value-of select="$FormularName"/>Details', title: '<xsl:value-of select="$FormularName"/>' } " &gt;
    &lt;div data-bind="dxCommand: { action: '#<xsl:value-of select="$FormularName"/>Edit/{id}', id: 'edit', title: 'Edit', icon: 'edit', visible: CanEdit }"&gt;&lt;/div&gt;
    &lt;div data-options="dxContent : { targetPlaceholder: 'myheader' } " &gt;
        &lt;div data-bind="dxToolbar: { items: [
                    { align: 'center', text: '<xsl:value-of select="$FormularName"/>' },
                    { align: 'right', widget: 'button', options: { text: 'Edit', clickAction: 'handleEditClick' } },
                    { align: 'left', widget: 'button', options: { text: 'Back', clickAction: '#_back' } }
                ] }"&gt;
        &lt;/div&gt;
    &lt;/div&gt;
    &lt;div  data-options="dxContent : { targetPlaceholder: 'content' } " &gt;
        &lt;div data-bind="dxScrollView: { }"&gt;
            &lt;div class="dx-fieldset"&gt;
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/>
                &lt;div class="dx-field"&gt;
                    &lt;div class="dx-field-label"&gt;<xsl:value-of select="$FieldName"/>&lt;/div&gt;
                    &lt;div class="dx-field-value" data-bind="text: <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FieldName"/>"&gt;&lt;/div&gt;
                &lt;/div&gt;
<!--
                &lt;div class="dx-field" id="contactPhoto21312"&gt;
                    &lt;div class="dx-field-label"&gt;<xsl:value-of select="$FieldName"/>&lt;/div&gt;
                    &lt;div class="dx-field-value" data-bind="text: <xsl:value-of select="$FormularName"/>.<xsl:value-of select="$FieldName"/>"&gt;&lt;/div&gt;
                &lt;/div&gt;

                &lt;div class="dx-field" &gt;
                    &lt;img data-bind="attr: { src: <xsl:value-of select="$FormularName"/>.Photo }" width="155" height="155" /&gt;
                &lt;/div&gt;
-->
			</xsl:for-each>
                &lt;div class="dx-field" data-bind="visible: SecurityDataLoaded() &amp;&amp; (CanEdit() || !UILevelSecurity())"&gt;
                    &lt;div class="dx-field-key"&gt;&lt;/div&gt;
                    &lt;div class="dx-field-value" data-bind="dxButton: { title: 'Delete', icon: 'remove', type: 'danger', clickAction: handleDelete }"&gt;&lt;/div&gt;
                &lt;/div&gt;
                &lt;div class="dx-field" data-bind="visible: !CanEdit()"&gt;
                    &lt;div class="dx-field-key"&gt;UI Level Security&lt;/div&gt;
                    &lt;div class="dx-field-value" data-bind="dxSwitch: { value: UILevelSecurity }"&gt;&lt;/div&gt;
                &lt;/div&gt;
<xsl:if test="$Stereotype='preferencepage'">
                &lt;div id="Div1" data-bind="dxButton: { text: 'Recent orders', clickAction: showRecentOrdersPopup }"&gt;&lt;/div&gt;
</xsl:if>
                &lt;div id="overlay" data-bind="dxOverlay: { }"&gt;
                    &lt;div data-bind="text: ErrorMessage"&gt;&lt;/div&gt;
                    &lt;div id="hideButton" data-bind="dxButton: { text: 'Close', clickAction: hideOverlay }"&gt;&lt;/div&gt;
                &lt;/div&gt;
			&lt;/div&gt;
<!--			
            &lt;div data-options="dxContentPlaceholder : { name: 'view-footer', transition: 'none' } " &gt;&lt;/div&gt;
            &lt;br /&gt;
            &lt;br /&gt;
-->
        &lt;/div&gt;
<xsl:if test="$Stereotype='preferencepage'">
        &lt;div id="recentOrders" data-bind="dxPopup: { title: 'Recent orders', height: 300, showTitle: true }"&gt;
            &lt;div data-bind="dxList: {  width: 270, height: 220, dataSource: dataSource, pullRefreshEnabled: true }"&gt;
                &lt;div data-bind="dxAction: '#ShoppingListDetails/{oid}'" data-options="dxTemplate : { name: 'item' } "&gt;
                &lt;div class="ShoppingList-info"&gt;

                    &lt;div class="ShoppingList-Amount" data-bind="text: $data.Amount"&gt;&lt;/div&gt;

                    &lt;div class="ShoppingList-ShoppingPrice" data-bind="text: $data.ShoppingPrice"&gt;&lt;/div&gt;

                &lt;/div&gt;
                &lt;/div&gt;
            &lt;/div&gt;
            &lt;div data-bind="dxButton: { text: 'Close', clickAction: hideRecentOrdersPopup }"&gt;&lt;/div&gt;
        &lt;/div&gt;
</xsl:if>
        &lt;div id="deleteConfirmation" data-bind="dxPopup: { width: 270, height: 150, title: 'Delete item' }"&gt;
            &lt;div class="msg"&gt;Are you sure you want to delete this item?&lt;/div&gt;
            &lt;div class="msg-button-right" data-bind="dxButton: { text: 'Yes', clickAction: handleConfirmDelete  }"&gt;&lt;/div&gt;
            &lt;div class="msg-button-left" data-bind="dxButton: { text: 'No', clickAction: handleCancelDelete }"&gt;&lt;/div&gt;
        &lt;/div&gt;
    &lt;/div&gt;
&lt;/div&gt;
</xsl:template>
</xsl:stylesheet>
