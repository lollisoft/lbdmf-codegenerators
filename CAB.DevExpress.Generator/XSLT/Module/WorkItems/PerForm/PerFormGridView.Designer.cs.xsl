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
			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			this.grid<xsl:value-of select="$FormularName"/> = new DevExpress.XtraGrid.GridControl();
			this.grid<xsl:value-of select="$FormularName"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
			
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<!-- Instantiate the foreign key column. -->
	<xsl:for-each select="//lbDMF/formularactions/action">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="formularid" select="@formularid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:variable name="aID" select="//lbDMF/formulare/formular[@ID=$formularid]/@applicationid"/>
		<xsl:if test="$ApplicationID=$aID">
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
	<xsl:if test="$FormularName=$DetailFormularName">
	<xsl:variable name="tempRealDetailFormularName" select="//lbDMF/formulare/formular[@ID=$formularid]/@name"/>
		<xsl:variable name="RealDetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempRealDetailFormularName"/>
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
	<xsl:if test="@steptyp='4'">
	this.gridColumn<xsl:value-of select="$RealDetailFormularName"/> = new DevExpress.XtraGrid.Columns.GridColumn();

	</xsl:if>
	<xsl:if test="@steptyp='5'">
	//void LB_STDCALL updateFromDetail_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
	</xsl:if>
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

			
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).BeginInit();
			this.SuspendLayout();
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
			this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>);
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
	
	<xsl:choose>
		<xsl:when test="@steptyp='4'">
            gridLevelNode<xsl:value-of select="$DetailFormularName"/>.LevelTemplate = this.grid<xsl:value-of select="$DetailFormularName"/>View;
            gridLevelNode<xsl:value-of select="$DetailFormularName"/>.RelationName = "<xsl:value-of select="$DetailFormularName"/>";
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
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$FieldName"/>});
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<!-- Add the foreign key column to the main view column collection -->
	<xsl:for-each select="//lbDMF/formularactions/action">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="formularid" select="@formularid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:variable name="aID" select="//lbDMF/formulare/formular[@ID=$formularid]/@applicationid"/>
		<xsl:if test="$ApplicationID=$aID">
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
	<xsl:if test="$FormularName=$DetailFormularName">
	<xsl:variable name="tempRealDetailFormularName" select="//lbDMF/formulare/formular[@ID=$formularid]/@name"/>
		<xsl:variable name="RealDetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempRealDetailFormularName"/>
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
	<xsl:if test="@steptyp='4'">
	this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>});

	</xsl:if>
	<xsl:if test="@steptyp='5'">
	//void LB_STDCALL updateFromDetail_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
	</xsl:if>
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
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
            this.grid<xsl:value-of select="$DetailFormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>});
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
	</xsl:when>
	<xsl:otherwise>
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<!-- The single side. -->
	<xsl:for-each select="//lbDMF/formularactions/action">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="formularid" select="@formularid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:variable name="aID" select="//lbDMF/formulare/formular[@ID=$formularid]/@applicationid"/>
		<xsl:if test="$ApplicationID=$aID">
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
	<xsl:if test="$FormularName=$DetailFormularName">
	<xsl:variable name="DetailFormularID" select="//lbDMF/formulare/formular[@name=$tempDetailFormularName][@applicationid=$aID]/@ID"/>
	<xsl:variable name="tempRealDetailFormularName" select="//lbDMF/formulare/formular[@ID=$formularid]/@name"/>
		<xsl:variable name="RealDetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempRealDetailFormularName"/>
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
	<xsl:if test="@steptyp='4'">
            // 
            // gridColumn<xsl:value-of select="$RealDetailFormularName"/>
            // 
            this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>.Caption = "<xsl:value-of select="$RealDetailFormularName"/>";
            this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>.Name = "gridColumn<xsl:value-of select="$RealDetailFormularName"/>";
            this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>.FieldName = "<xsl:value-of select="$RealDetailFormularName"/>._<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$DetailFormularID][@name=$RealDetailFormularName]/@fkname"/>";
            this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$RealDetailFormularName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;

	</xsl:if>
	<xsl:if test="@steptyp='5'">
	//void LB_STDCALL updateFromDetail_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
	</xsl:if>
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
<xsl:variable name="TableName" select="@tablename"/>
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
            this.gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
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
			// 
			// <xsl:value-of select="$FormularName"/>PerFormGridView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.grid<xsl:value-of select="$FormularName"/>);
			this.Name = "<xsl:value-of select="$FormularName"/>PerFormGridView";
			this.Size = new System.Drawing.Size(445, 271);
			this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>sView_Load);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).EndInit();
			this.ResumeLayout(false);

		}

		#endregion

		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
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
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
	<xsl:otherwise>
        private DevExpress.XtraGrid.Columns.GridColumn gridColumnDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="$FieldName"/>;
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
	</xsl:when>
	<xsl:otherwise>
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<!-- The single side. -->
	<xsl:for-each select="//lbDMF/formularactions/action">
		<xsl:variable name="actionid" select="@actionid"/>
		<xsl:variable name="formularid" select="@formularid"/>
		<xsl:variable name="event" select="@event"/>
		<xsl:variable name="aID" select="//lbDMF/formulare/formular[@ID=$formularid]/@applicationid"/>
		<xsl:if test="$ApplicationID=$aID">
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
	<xsl:if test="$FormularName=$DetailFormularName">
	<xsl:variable name="tempRealDetailFormularName" select="//lbDMF/formulare/formular[@ID=$formularid]/@name"/>
		<xsl:variable name="RealDetailFormularName">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
	<xsl:call-template name="SubstringReplace">
		<xsl:with-param name="stringIn">
			<xsl:value-of select="$tempRealDetailFormularName"/>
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
	<xsl:if test="@steptyp='4'">
	//bool LB_STDCALL updateFromMaster_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
/*
	private <xsl:value-of select="$RealDetailFormularName"/> _<xsl:value-of select="$RealDetailFormularName"/>;
	[Association("<xsl:value-of select="$RealDetailFormularName"/>-<xsl:value-of select="$FormularName"/>")]
	public <xsl:value-of select="$RealDetailFormularName"/><xsl:value-of select="' '"/><xsl:value-of select="$RealDetailFormularName"/> {
      get { return _<xsl:value-of select="$RealDetailFormularName"/>; }
      set { SetPropertyValue("<xsl:value-of select="$RealDetailFormularName"/>", ref _<xsl:value-of select="$RealDetailFormularName"/>, value); }
    }
*/
	private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$RealDetailFormularName"/>;

	</xsl:if>
	<xsl:if test="@steptyp='5'">
	//void LB_STDCALL updateFromDetail_<xsl:value-of select="$RealDetailFormularName"/>(wxString column, wxString&amp; value);
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
	</xsl:if>
	</xsl:for-each>


	}
}
</xsl:template>
</xsl:stylesheet>