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
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="PerFormGridView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/>
//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

//using <xsl:value-of select="$FormularName"/>=<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>PerFormGridView
	{
		/// &lt;summary&gt; 
		/// Required designer variable.
		/// &lt;/summary&gt;
		private System.ComponentModel.IContainer components = null;

		/// &lt;summary&gt; 
		/// Clean up any resources being used.
		/// &lt;/summary&gt;
		/// &lt;param name="disposing"&gt;true if managed resources should be disposed; otherwise, false.&lt;/param&gt;
		protected override void Dispose(bool disposing)
		{
			if (disposing &amp;&amp; (components != null))
			{
				components.Dispose();
			}
			base.Dispose(disposing);
		}

		#region Component Designer generated code

		/// &lt;summary&gt; 
		/// Required method for Designer support - do not modify 
		/// the contents of this method with the code editor.
		/// &lt;/summary&gt;
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			//this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 

<xsl:variable name="TableName" select="@tablename"/>

<xsl:choose>
	<xsl:when test="@isfk='1'">
			//this.<xsl:value-of select="@name"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
	</xsl:when>
	<xsl:otherwise>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
			this.grid<xsl:value-of select="$FormularName"/> = new DevExpress.XtraGrid.GridControl();
			this.grid<xsl:value-of select="$FormularName"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
			
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 

<xsl:variable name="TableName" select="@tablename"/>

<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Lookup Combobox -->	
	
            //this.repositotyItemLookupEdit<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemLookUpEdit();
            //this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();

<!-- Grid Search Lookup -->

            this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit();
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();

<!-- Generate columns for the lookup grid based on the fktable column as filter for all formularfields entries. If found, they are used.-->			

<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Lookup Combobox -->	
	
            //this.repositotyItemLookupEdit<xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemLookUpEdit();
            //this.gridColumn<xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();

<!-- Grid Search Lookup -->
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit();
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
	</xsl:when>
</xsl:choose>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
            // A hidden field should not be shown for edit and also not for read.
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
			//TODO: Implement the type or decide not to support it in displaying data
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:otherwise>
		</xsl:choose>
		</xsl:if>
</xsl:for-each>

	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
            this.ri<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemDateEdit();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			// Phonenumber format
			this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/> = new DevExpress.XtraEditors.Repository.RepositoryItemTextEdit();;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
			//this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
            // A hidden field should not be shown for edit and also not for read.
			//this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
			this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
			this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
			//TODO: Implement the type or decide not to support it in displaying data
            //this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation definitions
<!-- Creates a detail view (level in devexpress) -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
            DevExpress.XtraGrid.GridLevelNode gridLevelNode<xsl:value-of select="$DetailFormularName"/> = new DevExpress.XtraGrid.GridLevelNode();

            this.grid<xsl:value-of select="$DetailFormularName"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
		
		
<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/> 

<xsl:variable name="TableName" select="@tablename"/>

<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            // Phonenumber format
			this.repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemTextEdit();;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemDateEdit();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>

			<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 

<xsl:variable name="TableName" select="@tablename"/>

<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Lookup Combobox -->	
	
			//((System.ComponentModel.ISupportInitialize)(this.repositotyItemLookupEdit<xsl:value-of select="@name"/>)).BeginInit();

<!-- Grid Search Lookup -->
			
            ((System.ComponentModel.ISupportInitialize)(this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>View)).BeginInit();

<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
            // Cast Exception
			//((System.ComponentModel.ISupportInitialize)(this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>)).BeginInit();
		</xsl:if>
</xsl:for-each>
			
	</xsl:when>
	<xsl:otherwise>

<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            ((System.ComponentModel.ISupportInitialize)(this.ri<xsl:value-of select="$FieldName"/>)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.ri<xsl:value-of select="$FieldName"/>.CalendarTimeProperties)).BeginInit();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>	
	
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>







		// Begin Init for relation definitions
<!-- Creates a detail view (level in devexpress) -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
		
		
<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
			((System.ComponentModel.ISupportInitialize)(this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>.CalendarTimeProperties)).BeginInit();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>







			//((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).BeginInit();
			this.SuspendLayout();
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 

<!--
This is the main table the below detail table lookup will use as parent table.			
-->		
<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
			//this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$TableName"/>);
			// 
			// grid<xsl:value-of select="$FormularName"/>
			// 
			
		// Relation definitions
<!-- Definition of the detail view level -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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

<xsl:variable name="DetailFormularFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>		
<!--

This was useless and was ignored due to the error.

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@isfk='1'][@formularid=$DetailFormularFormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
-->
// This table = <xsl:value-of select="$TableName"/>
// To what = <xsl:value-of select="$tempDetailFormularName"/>
// ThisFormularFormularID = <xsl:value-of select="$FormularID"/>
// DetailFormularFormularID = <xsl:value-of select="$DetailFormularFormularID"/>
// tablename = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]/@tablename"/>
// name = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]/@name"/>
// fkname = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]/@fkname"/>
// fktable = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]/@fktable"/>
	
<xsl:variable name="RelationName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
            gridLevelNode<xsl:value-of select="$DetailFormularName"/>.LevelTemplate = this.grid<xsl:value-of select="$DetailFormularName"/>View;
            gridLevelNode<xsl:value-of select="$DetailFormularName"/>.RelationName = "<xsl:value-of select="$RelationName"/>_<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularFormularID][@fktable=$TableName]/@name"/>";
			this.grid<xsl:value-of select="$DetailFormularName"/>View.ViewCaption = "<xsl:value-of select="$DetailFormularName"/>";
            this.grid<xsl:value-of select="$FormularName"/>.LevelTree.Nodes.AddRange(new DevExpress.XtraGrid.GridLevelNode[] { gridLevelNode<xsl:value-of select="$DetailFormularName"/> });
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>
			
			
			
			
			this.grid<xsl:value-of select="$FormularName"/>.Dock = System.Windows.Forms.DockStyle.Fill;
			this.grid<xsl:value-of select="$FormularName"/>.EmbeddedNavigator.Name = "";
			this.grid<xsl:value-of select="$FormularName"/>.Location = new System.Drawing.Point(0, 0);
			this.grid<xsl:value-of select="$FormularName"/>.MainView = this.grid<xsl:value-of select="$FormularName"/>View;
			this.grid<xsl:value-of select="$FormularName"/>.Name = "grid<xsl:value-of select="$FormularName"/>";
			this.grid<xsl:value-of select="$FormularName"/>.Size = new System.Drawing.Size(445, 271);
			this.grid<xsl:value-of select="$FormularName"/>.TabIndex = 2;
			this.grid<xsl:value-of select="$FormularName"/>.ShowOnlyPredefinedDetails = true;
            this.grid<xsl:value-of select="$FormularName"/>.UseEmbeddedNavigator = true;

			this.grid<xsl:value-of select="$FormularName"/>.ViewCollection.AddRange(new DevExpress.XtraGrid.Views.Base.BaseView[] {
			                                                                                        	this.grid<xsl:value-of select="$FormularName"/>View});

																										
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Lookup Combobox -->	
	
            //this.grid<xsl:value-of select="$FormularName"/>.RepositoryItems.AddRange(new DevExpress.XtraEditors.Repository.RepositoryItem[] {
            //this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>});

<!-- Grid Search Lookup -->
            this.grid<xsl:value-of select="$FormularName"/>.RepositoryItems.AddRange(new DevExpress.XtraEditors.Repository.RepositoryItem[] {
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>
			});

						
		</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.grid<xsl:value-of select="$FormularName"/>.RepositoryItems.Add(this.ri<xsl:value-of select="$FieldName"/>);
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>	
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation definitions
<!-- Add the detail views to the view collection -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
			this.grid<xsl:value-of select="$FormularName"/>.ViewCollection.AddRange(new DevExpress.XtraGrid.Views.Base.BaseView[] {
			                                                                                        	this.grid<xsl:value-of select="$DetailFormularName"/>View});
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>
	
			// 
			// grid<xsl:value-of select="$FormularName"/>View
			// 
<!-- Add each main column to the main view column collection. -->
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='String'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
//this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
//this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
//this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation definitions
<!-- Configure the detail grid and it's column collection. -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
            this.grid<xsl:value-of select="$DetailFormularName"/>View.OptionsView.NewItemRowPosition = DevExpress.XtraGrid.Views.Grid.NewItemRowPosition.Top;
            this.grid<xsl:value-of select="$DetailFormularName"/>View.OptionsView.ShowAutoFilterRow = true;
            this.grid<xsl:value-of select="$DetailFormularName"/>View.OptionsBehavior.AllowDeleteRows = DevExpress.Utils.DefaultBoolean.True;

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
	</xsl:otherwise>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
            //this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
            //this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>

			

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="DisplayField" select="@fkname"/>
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:variable name="DisplayTable" select="@fktable"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
<xsl:variable name="targetformularid" select="//lbDMF/formularfields/formular[@tablename=$DisplayTable][@name=$DisplayField]/@formularid"/>
<xsl:variable name="EntityName" select="//lbDMF/formularfields/formular[@formularid=$targetformularid]/@tablename"/>

            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
			
<!-- Lookup Combobox -->	

            //this.gridColumn<xsl:value-of select="$FieldName"/>.ColumnEdit = this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>;

<!-- Grid Search Lookup -->

            this.gridColumn<xsl:value-of select="$FieldName"/>.ColumnEdit = this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>;

            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
<xsl:if test="$EntityName!=''">
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "<xsl:value-of select="@name"/>!";
</xsl:if>
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;

<!-- Lookup Combobox -->	
/*
            // 
            // repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>
            // 
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.AutoHeight = false;
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.Columns.AddRange(new DevExpress.XtraEditors.Controls.LookUpColumnInfo[] {
            new DevExpress.XtraEditors.Controls.LookUpColumnInfo("_<xsl:value-of select="$DisplayField"/>")});
            //this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.DataSource = this.<xsl:value-of select="$FieldName"/>BindingSource;
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.DisplayMember = "_<xsl:value-of select="$DisplayField"/>";
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.Name = "repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>";
            this.repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>.ValueMember = "This";
*/
<!-- Grid Search Lookup -->

            // 
            // repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>
            // 
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.AutoHeight = false;
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.Name = "repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>";
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.View = this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View;
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.DisplayMember = "_<xsl:value-of select="$DisplayField"/>";
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.ValueMember = "This";
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>.BestFitMode = DevExpress.XtraEditors.Controls.BestFitMode.BestFitResizePopup;

            // 
            // repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View
            // 
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.FocusRectStyle = DevExpress.XtraGrid.Views.Grid.DrawFocusRectStyle.RowFocus;
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Name = "repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View";
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.OptionsSelection.EnableAppearanceFocusedCell = false;
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.OptionsView.ShowGroupPanel = false;
			
<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
<xsl:variable name="DisplayField1" select="@fkname"/> 
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">

		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            //this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
            //this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
            // A hidden field should not be shown for edit and also not for read.
            //this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
			//TODO: Implement the type or decide not to support it in displaying data
            //this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);
			</xsl:otherwise>
		</xsl:choose>
			
<xsl:choose>
	<xsl:when test="@isfk='1'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "<xsl:value-of select="@name"/>!";
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.DisplayMember = "_<xsl:value-of select="$DisplayField1"/>";
			this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.ValueMember = "This";
			this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.ColumnEdit = repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
	</xsl:when>
<xsl:otherwise>

		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
            // Phonenumber format
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.ColumnEdit = this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
/*
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
*/
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
            // A hidden field should not be shown for edit and also not for read.
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
/*
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
*/
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
			//TODO: Implement the type or decide not to support it in displaying data
            // 
            // gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>
            // 
/*
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Caption = "<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Name = "gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.FieldName = "_<xsl:value-of select="@name"/>";
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.Visible = true;
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
*/
			<xsl:if test="@dbtype='PhoneNumber'">
            // Phonenumber format
            //this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.ColumnEdit = this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>;
			</xsl:if>
			</xsl:otherwise>
		</xsl:choose>
			
</xsl:otherwise>
</xsl:choose>	
		</xsl:if>
	</xsl:for-each>

	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
            this.gridColumn<xsl:value-of select="$FieldName"/>.ColumnEdit = this.ri<xsl:value-of select="$FieldName"/>;
            this.gridColumn<xsl:value-of select="$FieldName"/>.DisplayFormat.FormatString = "G";
            this.gridColumn<xsl:value-of select="$FieldName"/>.DisplayFormat.FormatType = DevExpress.Utils.FormatType.DateTime;

			// 
            // ri<xsl:value-of select="$FieldName"/>
            // 
            this.ri<xsl:value-of select="$FieldName"/>.AutoHeight = false;
            this.ri<xsl:value-of select="$FieldName"/>.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.ri<xsl:value-of select="$FieldName"/>.CalendarTimeEditing = DevExpress.Utils.DefaultBoolean.True;
            this.ri<xsl:value-of select="$FieldName"/>.CalendarTimeProperties.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.ri<xsl:value-of select="$FieldName"/>.FirstDayOfWeek = System.DayOfWeek.Monday;
            this.ri<xsl:value-of select="$FieldName"/>.Name = "ri<xsl:value-of select="$FieldName"/>";
            this.ri<xsl:value-of select="$FieldName"/>.Mask.EditMask = "G";

			
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
            // Phonenumber format
            this.gridColumn<xsl:value-of select="$FieldName"/>.ColumnEdit = this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
			/*
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			*/
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			/*
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			*/
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            //
			/*
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
			*/
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		// Relation settings for detail grid columns

	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/>
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
            // 
            // gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>
            // 
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.Name = "gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>";
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.Visible = true;
            //this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;

			<xsl:if test="@dbtype='DateTime'">
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.ColumnEdit = this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>;
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.DisplayFormat.FormatString = "G";
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.DisplayFormat.FormatType = DevExpress.Utils.FormatType.DateTime;

			// 
            // riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>
            // 
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.AutoHeight = false;
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.CalendarTimeEditing = DevExpress.Utils.DefaultBoolean.True;
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.CalendarTimeProperties.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.FirstDayOfWeek = System.DayOfWeek.Monday;
            this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.Name = "riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>";
			</xsl:if>
			
			<xsl:if test="@dbtype='PhoneNumber'">
            // Phonenumber format
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.ColumnEdit = this.repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>;
			</xsl:if>

	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>

			
			this.grid<xsl:value-of select="$FormularName"/>View.GridControl = this.grid<xsl:value-of select="$FormularName"/>;
			this.grid<xsl:value-of select="$FormularName"/>View.Name = "grid<xsl:value-of select="$FormularName"/>View";
			this.grid<xsl:value-of select="$FormularName"/>View.OptionsSelection.EnableAppearanceFocusedCell = false;
            this.grid<xsl:value-of select="$FormularName"/>View.OptionsDetail.AllowExpandEmptyDetails = true;
            this.grid<xsl:value-of select="$FormularName"/>View.OptionsView.NewItemRowPosition = DevExpress.XtraGrid.Views.Grid.NewItemRowPosition.Top;
            this.grid<xsl:value-of select="$FormularName"/>View.OptionsView.ShowAutoFilterRow = true;
            this.grid<xsl:value-of select="$FormularName"/>View.OptionsBehavior.AllowDeleteRows = DevExpress.Utils.DefaultBoolean.True;
            this.grid<xsl:value-of select="$FormularName"/>View.KeyUp += new System.Windows.Forms.KeyEventHandler(this.grid<xsl:value-of select="$FormularName"/>View_KeyUp);

			// 
			// <xsl:value-of select="$FormularName"/>PerFormGridView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.grid<xsl:value-of select="$FormularName"/>);
			this.Name = "<xsl:value-of select="$FormularName"/>PerFormGridView";
			this.Size = new System.Drawing.Size(445, 271);
			this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>sView_Load);

			<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
	
<!-- Lookup Combobox -->	

			//((System.ComponentModel.ISupportInitialize)(this.repositotyItemLookupEdit<xsl:value-of select="@name"/>)).EndInit();

<!-- Grid Search Lookup -->

            ((System.ComponentModel.ISupportInitialize)(this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>View)).EndInit();

<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
            // Cast Exception
			//((System.ComponentModel.ISupportInitialize)(this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>)).EndInit();
		</xsl:if>
</xsl:for-each>

			//((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="@name"/>BindingSource)).EndInit();
	</xsl:when>
	<xsl:otherwise>
	
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            ((System.ComponentModel.ISupportInitialize)(this.ri<xsl:value-of select="$FieldName"/>.CalendarTimeProperties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.ri<xsl:value-of select="$FieldName"/>)).EndInit();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>






		// End Init for relation definitions
<!-- Creates a detail view (level in devexpress) -->
	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
		
		
<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/>
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            ((System.ComponentModel.ISupportInitialize)(this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>.CalendarTimeProperties)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>)).EndInit();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>




			//((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).EndInit();
			this.ResumeLayout(false);

		}

		#endregion

		//private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
		private DevExpress.XtraGrid.GridControl grid<xsl:value-of select="$FormularName"/>;
		private DevExpress.XtraGrid.Views.Grid.GridView grid<xsl:value-of select="$FormularName"/>View;

		// Relation definitions for detail grid and columns

	<xsl:for-each select="//lbDMF/formularactions/action[@formularid=$FormularID]">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:for-each select="//lbDMF/actionsteps/action[@actionid=$actionid]">

		<xsl:variable name="tempDetailFormularName" select="@what"/>
		<xsl:variable name="DetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempDetailFormularName"/>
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
		private DevExpress.XtraGrid.Views.Grid.GridView grid<xsl:value-of select="$DetailFormularName"/>View;

<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$DetailFormularName][@applicationid=$ApplicationID]/@ID"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID]">
<xsl:variable name="FieldName" select="@name"/>
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
        private DevExpress.XtraGrid.Columns.GridColumn gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>;
			<xsl:if test="@dbtype='DateTime'">
            // Phonenumber format
        private DevExpress.XtraEditors.Repository.RepositoryItemDateEdit riDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>;
			</xsl:if>
			<xsl:if test="@dbtype='PhoneNumber'">
            // Phonenumber format
        private DevExpress.XtraEditors.Repository.RepositoryItemTextEdit repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>;
			</xsl:if>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

		
		</xsl:when>
		<xsl:when test="@steptyp='5'">
	//<xsl:value-of select="$DetailFormularName"/>* masterForm_<xsl:value-of select="$DetailFormularName"/>;
		</xsl:when>
	</xsl:choose>
	</xsl:for-each>
	
	<xsl:variable name="EventIdentifer">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$event"/>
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

	//lbErrCodes LB_STDCALL OnActionButton_<xsl:value-of select="$EventIdentifer"/>(lb_I_Unknown* uk);
	</xsl:for-each>

		
		
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<!--
<xsl:variable name="TableName" select="@tablename"/>
-->
<xsl:choose>
	<xsl:when test="@isfk='1'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
		
<!-- Lookup Combobox -->	

		//private DevExpress.XtraEditors.Repository.RepositoryItemLookUpEdit repositotyItemLookupEdit<xsl:value-of select="$FieldName"/>;

<!-- Grid Search Lookup -->

        private DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>;
        private DevExpress.XtraGrid.Views.Grid.GridView repositoryItemSearchLookUpEdit<xsl:value-of select="$FieldName"/>View;


<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
<xsl:choose>
	<xsl:when test="@isfk='1'">
		private DevExpress.XtraGrid.Views.Grid.GridView repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>View;
		private DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
		
	</xsl:when>

</xsl:choose>
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
		</xsl:if>
</xsl:for-each>
		
		//private System.Windows.Forms.BindingSource <xsl:value-of select="$FieldName"/>BindingSource;
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
        private DevExpress.XtraEditors.Repository.RepositoryItemDateEdit ri<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
		// Phonenumber format
        private DevExpress.XtraEditors.Repository.RepositoryItemTextEdit repositoryItemTextEdit<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
            // A password field should not be shown for edit and also not for read. But may be used as an indicator to show a password mask to enter a new one.
        //private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
        //private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
		// A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
		// A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
        //TODO: Think about extending the model for such a field with an additional function for approval.
		private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:when>
			<xsl:otherwise>
		// Unknown typ <xsl:value-of select="@dbtype"/>
        //private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
	}
}
</xsl:template>
</xsl:stylesheet>