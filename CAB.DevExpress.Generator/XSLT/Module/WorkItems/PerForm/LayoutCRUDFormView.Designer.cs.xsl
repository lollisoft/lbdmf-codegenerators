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

<xsl:template name="LayoutCRUDFormView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="USE_XPO"/>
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

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>LayoutCRUDFormView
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
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableNameInitializeComponent" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
            this.<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameInitializeComponent"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
	</xsl:when>
</xsl:choose>
</xsl:for-each>

            this.barManager1 = new DevExpress.XtraBars.BarManager(this.components);
            this.bar1 = new DevExpress.XtraBars.Bar();
            this.bbiComments = new DevExpress.XtraBars.BarButtonItem();
            this.barDockControlTop = new DevExpress.XtraBars.BarDockControl();
            this.barDockControlBottom = new DevExpress.XtraBars.BarDockControl();
            this.barDockControlLeft = new DevExpress.XtraBars.BarDockControl();
            this.barDockControlRight = new DevExpress.XtraBars.BarDockControl();
            this.layoutControl1 = new DevExpress.XtraLayout.LayoutControl();

            this.layoutControlGroupFormularFields = new DevExpress.XtraLayout.LayoutControlGroup();

            this.emptySpaceItem1 = new DevExpress.XtraLayout.EmptySpaceItem();
            this.emptySpaceItem2 = new DevExpress.XtraLayout.EmptySpaceItem();
			
					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
            this.gridLookUpEdit<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.GridLookUpEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
            this.gridLookUpEditView<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Views.Grid.GridView();
			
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
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();

            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit();
            this.repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
	</xsl:when>
	<xsl:otherwise>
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
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
            this.gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
			</xsl:when>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>

		</xsl:if>
</xsl:for-each>
			
	</xsl:when>
	<xsl:when test="@dbtype='Bit'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.CheckEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='String'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
            this.date<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.DateEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
            this.date<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.DateEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
            this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.MemoEdit();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
            this.rich<xsl:value-of select="@name"/> = new DevExpress.XtraRichEdit.RichEditControl();
            this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:when>
	<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //this.text<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
            //this.layoutControlItem<xsl:value-of select="@name"/> = new DevExpress.XtraLayout.LayoutControlItem();
	</xsl:otherwise>
	
</xsl:choose>
</xsl:for-each>

			
			
            ((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.barManager1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).BeginInit();
            this.layoutControl1.SuspendLayout();

            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroupFormularFields)).BeginInit();

            ((System.ComponentModel.ISupportInitialize)(this.emptySpaceItem1)).BeginInit();

            ((System.ComponentModel.ISupportInitialize)(this.emptySpaceItem2)).BeginInit();

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
            ((System.ComponentModel.ISupportInitialize)(this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
	<xsl:when test="@dbtype='Bit'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='String'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties.CalendarTimeProperties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:when>
	<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).BeginInit();
            //((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).BeginInit();
	</xsl:otherwise>


		</xsl:choose>	
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
            this.SuspendLayout();
            // 
            // <xsl:value-of select="$FormularName"/>BindingSource
            // 
<xsl:variable name="TableNameSuspendLayout">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
            this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(DevExpress.Xpo.XPCollection&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableNameSuspendLayout"/>&gt;);
            // 
            // barManager1
            // 
            this.barManager1.Bars.AddRange(new DevExpress.XtraBars.Bar[] {
            this.bar1});
            this.barManager1.DockControls.Add(this.barDockControlTop);
            this.barManager1.DockControls.Add(this.barDockControlBottom);
            this.barManager1.DockControls.Add(this.barDockControlLeft);
            this.barManager1.DockControls.Add(this.barDockControlRight);
            this.barManager1.Form = this;
            this.barManager1.Items.AddRange(new DevExpress.XtraBars.BarItem[] {
            this.bbiComments});
            this.barManager1.MaxItemId = 1;
            // 
            // bar1
            // 
            this.bar1.BarName = "Custom 1";
            this.bar1.DockCol = 0;
            this.bar1.DockRow = 0;
            this.bar1.DockStyle = DevExpress.XtraBars.BarDockStyle.Top;
            this.bar1.LinksPersistInfo.AddRange(new DevExpress.XtraBars.LinkPersistInfo[] {
            new DevExpress.XtraBars.LinkPersistInfo(this.bbiComments)});
            this.bar1.Text = "Custom 1";
            // 
            // bbiComments
            // 
            this.bbiComments.Caption = "Comments";
            this.bbiComments.Id = 0;
            this.bbiComments.Name = "bbiComments";
            this.bbiComments.ItemClick += new DevExpress.XtraBars.ItemClickEventHandler(this.OnShowComments);
            // 
            // barDockControlTop
            // 
            this.barDockControlTop.CausesValidation = false;
            this.barDockControlTop.Dock = System.Windows.Forms.DockStyle.Top;
            this.barDockControlTop.Location = new System.Drawing.Point(0, 0);
            this.barDockControlTop.Size = new System.Drawing.Size(383, 33);
            // 
            // barDockControlBottom
            // 
            this.barDockControlBottom.CausesValidation = false;
            this.barDockControlBottom.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.barDockControlBottom.Location = new System.Drawing.Point(0, 289);
            this.barDockControlBottom.Size = new System.Drawing.Size(383, 0);
            // 
            // barDockControlLeft
            // 
            this.barDockControlLeft.CausesValidation = false;
            this.barDockControlLeft.Dock = System.Windows.Forms.DockStyle.Left;
            this.barDockControlLeft.Location = new System.Drawing.Point(0, 33);
            this.barDockControlLeft.Size = new System.Drawing.Size(0, 256);
            // 
            // barDockControlRight
            // 
            this.barDockControlRight.CausesValidation = false;
            this.barDockControlRight.Dock = System.Windows.Forms.DockStyle.Right;
            this.barDockControlRight.Location = new System.Drawing.Point(383, 33);
            this.barDockControlRight.Size = new System.Drawing.Size(0, 256);
            // 
            // layoutControl1
            // 
            this.layoutControl1.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom)
                        | System.Windows.Forms.AnchorStyles.Left)
                        | System.Windows.Forms.AnchorStyles.Right)));
			
			
            this.layoutControl1.Location = new System.Drawing.Point(0, 32);
            this.layoutControl1.Name = "layoutControl1";
            this.layoutControl1.OptionsItemText.TextAlignMode = DevExpress.XtraLayout.TextAlignMode.AlignInGroups;
            this.layoutControl1.OptionsView.AllowHotTrack = true;
            this.layoutControl1.OptionsView.HighlightFocusedItem = true;
            this.layoutControl1.Root = this.layoutControlGroupFormularFields;
            this.layoutControl1.Size = new System.Drawing.Size(383, 256);
            this.layoutControl1.TabIndex = 0;
            this.layoutControl1.Text = "layoutControl1";
            this.layoutControl1.HideCustomization += new System.EventHandler(this.layoutControl1_HideCustomization);

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="DispalyField" select="@fkname"/> 
<xsl:variable name="TableNameFK" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            // 
            // gridLookUpEdit<xsl:value-of select="@name"/>
            // 
            this.gridLookUpEdit<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "<xsl:value-of select="@name"/>!", true));
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(75, <xsl:value-of select="position()*30+40"/>);
            this.gridLookUpEdit<xsl:value-of select="@name"/>.MenuManager = this.barManager1;
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Name = "gridLookUpEdit<xsl:value-of select="@name"/>";
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.DataSource = this.<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameFK"/>BindingSource;
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.DisplayMember = "_<xsl:value-of select="$DispalyField"/>";
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.ValueMember = "This";
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.BestFitMode = DevExpress.XtraEditors.Controls.BestFitMode.BestFitResizePopup;
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties.View = this.gridLookUpEditView<xsl:value-of select="@name"/>;
            this.gridLookUpEdit<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(302, <xsl:value-of select="position()*30+40"/>);
            this.gridLookUpEdit<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.gridLookUpEdit<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.gridLookUpEdit<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
			
<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
<xsl:variable name="DisplayField1" select="@fkname"/> 
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
<xsl:choose>
	<xsl:when test="@isfk='1'">
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
            this.gridLookUpEditView<xsl:value-of select="$FKColumn"/>.Columns.Add(gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>);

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
			// Unknown data type: <xsl:value-of select="@dbtype"/>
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
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='String'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
            // 
            // date<xsl:value-of select="@name"/>
            // 
            this.date<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.date<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.date<xsl:value-of select="@name"/>.Name = "date<xsl:value-of select="@name"/>";
            this.date<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.date<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.date<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.date<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
            // 
            // date<xsl:value-of select="@name"/>
            // 
            this.date<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.date<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.date<xsl:value-of select="@name"/>.Name = "date<xsl:value-of select="@name"/>";
            this.date<xsl:value-of select="@name"/>.Properties.CalendarTimeEditing = DevExpress.Utils.DefaultBoolean.True;
            this.date<xsl:value-of select="@name"/>.Properties.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.date<xsl:value-of select="@name"/>.Properties.CalendarTimeProperties.Buttons.AddRange(new DevExpress.XtraEditors.Controls.EditorButton[] {
            new DevExpress.XtraEditors.Controls.EditorButton(DevExpress.XtraEditors.Controls.ButtonPredefines.Combo)});
            this.date<xsl:value-of select="@name"/>.Properties.DisplayFormat.FormatString = "G";
            this.date<xsl:value-of select="@name"/>.Properties.DisplayFormat.FormatType = DevExpress.Utils.FormatType.DateTime;
            this.date<xsl:value-of select="@name"/>.Properties.EditFormat.FormatString = "G";
            this.date<xsl:value-of select="@name"/>.Properties.EditFormat.FormatType = DevExpress.Utils.FormatType.DateTime;
            this.date<xsl:value-of select="@name"/>.Properties.FirstDayOfWeek = System.DayOfWeek.Monday;
            this.date<xsl:value-of select="@name"/>.Properties.Mask.EditMask = "G";
            this.date<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.date<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.date<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.date<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
            // 
            // text<xsl:value-of select="@name"/>
            // 
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
            // 
            // rich<xsl:value-of select="@name"/>
            // 
            this.rich<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("RtfText", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.rich<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(99, 173);
            this.rich<xsl:value-of select="@name"/>.MenuManager = this.barManager1;
            this.rich<xsl:value-of select="@name"/>.Name = "rich<xsl:value-of select="@name"/>";
            this.rich<xsl:value-of select="@name"/>.Options.Fields.UseCurrentCultureDateTimeFormat = false;
            this.rich<xsl:value-of select="@name"/>.Options.MailMerge.KeepLastParagraph = false;
            this.rich<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(281, 20);
            this.rich<xsl:value-of select="@name"/>.TabIndex = 6;
            // 
            // layoutControlItem<xsl:value-of select="@name"/>
            // 
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.rich<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
	</xsl:when>
	<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            // 
            // text<xsl:value-of select="@name"/>
            //
			/*
            this.text<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
            this.text<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.Name = "text<xsl:value-of select="@name"/>";
            this.text<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(122, <xsl:value-of select="position()*30+40"/>);
            this.text<xsl:value-of select="@name"/>.StyleController = this.layoutControl1;
            this.text<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
            */
			// 
            // layoutControlItem<xsl:value-of select="@name"/>
            //
			/*
            this.layoutControlItem<xsl:value-of select="@name"/>.Control = this.text<xsl:value-of select="@name"/>;
            this.layoutControlItem<xsl:value-of select="@name"/>.CustomizationFormText = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(64, <xsl:value-of select="position()*30+40"/>);
            this.layoutControlItem<xsl:value-of select="@name"/>.Name = "<xsl:value-of select="@name"/>";
            this.layoutControlItem<xsl:value-of select="@name"/>.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.layoutControlItem<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(130, 30);
            this.layoutControlItem<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
            this.layoutControlItem<xsl:value-of select="@name"/>.TextSize = new System.Drawing.Size(60, 13);
			*/
	</xsl:otherwise>
	<xsl:when test="@dbtype!='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

            // 
            // layoutControlGroupFormularFields
            // 
            this.layoutControlGroupFormularFields.CustomizationFormText = "layoutControlGroupFormularFields";
            this.layoutControlGroupFormularFields.Items.AddRange(new DevExpress.XtraLayout.BaseLayoutItem[] {
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:otherwise>
<xsl:choose>
	<xsl:when test="@dbtype='Bit'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='String'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
			this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:when>
	<xsl:otherwise>
	// Unknown typ <xsl:value-of select="@dbtype"/>
			//this.layoutControlItem<xsl:value-of select="@name"/>,
	</xsl:otherwise>
</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
			this.emptySpaceItem1
			});

					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
            this.layoutControl1.Controls.Add(this.gridLookUpEdit<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:otherwise>
<xsl:choose>
	<xsl:when test="@dbtype='Bit'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='String'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
            this.layoutControl1.Controls.Add(this.date<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
            this.layoutControl1.Controls.Add(this.date<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
            this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
            this.layoutControl1.Controls.Add(this.rich<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //this.layoutControl1.Controls.Add(this.text<xsl:value-of select="@name"/>);
	</xsl:otherwise>
</xsl:choose>

		<xsl:choose>
			<xsl:when test="@dbtype!='richtext'">
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>


            this.layoutControlGroupFormularFields.Location = new System.Drawing.Point(0, 0);
            this.layoutControlGroupFormularFields.Name = "layoutControlGroupFormularFields";
            this.layoutControlGroupFormularFields.Padding = new DevExpress.XtraLayout.Utils.Padding(0, 0, 0, 0);
            this.layoutControlGroupFormularFields.Size = new System.Drawing.Size(383, 256);
            this.layoutControlGroupFormularFields.Text = "layoutControlGroupFormularFields";
            this.layoutControlGroupFormularFields.TextVisible = false;

            // 
            // emptySpaceItem1
            // 
            this.emptySpaceItem1.AllowHotTrack = false;
            this.emptySpaceItem1.CustomizationFormText = "emptySpaceItem1";
            this.emptySpaceItem1.Location = new System.Drawing.Point(0, 60);
            this.emptySpaceItem1.Name = "emptySpaceItem1";
            this.emptySpaceItem1.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.emptySpaceItem1.Size = new System.Drawing.Size(375, 22);
            this.emptySpaceItem1.Text = "emptySpaceItem1";
            this.emptySpaceItem1.TextSize = new System.Drawing.Size(0, 0);


            // 
            // emptySpaceItem2
            // 
            this.emptySpaceItem2.AllowHotTrack = false;
            this.emptySpaceItem2.CustomizationFormText = "emptySpaceItem2";
            this.emptySpaceItem2.Location = new System.Drawing.Point(0, 60);
            this.emptySpaceItem2.Name = "emptySpaceItem2";
            this.emptySpaceItem2.Padding = new DevExpress.XtraLayout.Utils.Padding(5, 5, 5, 5);
            this.emptySpaceItem2.Size = new System.Drawing.Size(375, 22);
            this.emptySpaceItem2.Text = "emptySpaceItem2";
            this.emptySpaceItem2.TextSize = new System.Drawing.Size(0, 0);
			
            // 
            // <xsl:value-of select="$FormularName"/>DetailView
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.AutoScroll = true;
            this.Controls.Add(this.layoutControl1);
            this.Controls.Add(this.barDockControlLeft);
            this.Controls.Add(this.barDockControlRight);
            this.Controls.Add(this.barDockControlBottom);
            this.Controls.Add(this.barDockControlTop);
            this.Name = "<xsl:value-of select="$FormularName"/>DetailView";
            this.Size = new System.Drawing.Size(383, 289);
            ((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.barManager1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).EndInit();
            this.layoutControl1.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.emptySpaceItem1)).EndInit();

            ((System.ComponentModel.ISupportInitialize)(this.emptySpaceItem2)).EndInit();

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:choose>
	<xsl:when test="@isfk='1'">
            ((System.ComponentModel.ISupportInitialize)(this.gridLookUpEdit<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:otherwise>
<xsl:choose>
	<xsl:when test="@dbtype='Bit'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='String'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='Date'">
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='DateTime'">
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties.CalendarTimeProperties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.date<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='Binary'">
            ((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:when>
	<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //((System.ComponentModel.ISupportInitialize)(this.text<xsl:value-of select="@name"/>.Properties)).EndInit();
            //((System.ComponentModel.ISupportInitialize)(this.layoutControlItem<xsl:value-of select="@name"/>)).EndInit();
	</xsl:otherwise>
</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroupFormularFields)).EndInit();

            this.ResumeLayout(false);

		}

		#endregion

		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableNameBindingSource" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
		private System.Windows.Forms.BindingSource <xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameBindingSource"/>BindingSource;
	</xsl:when>
</xsl:choose>
</xsl:for-each>
		private DevExpress.XtraBars.BarManager barManager1;
		private DevExpress.XtraBars.Bar bar1;
		private DevExpress.XtraBars.BarDockControl barDockControlTop;
		private DevExpress.XtraBars.BarDockControl barDockControlBottom;
		private DevExpress.XtraBars.BarDockControl barDockControlLeft;
		private DevExpress.XtraBars.BarDockControl barDockControlRight;
		private DevExpress.XtraBars.BarButtonItem bbiComments;
		private DevExpress.XtraLayout.LayoutControl layoutControl1;
		private DevExpress.XtraLayout.EmptySpaceItem emptySpaceItem1;
		private DevExpress.XtraLayout.EmptySpaceItem emptySpaceItem2;

		private DevExpress.XtraLayout.LayoutControlGroup layoutControlGroupFormularFields;

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableNameOfField" select="@tablename"/>


<xsl:choose>
	<xsl:when test="@isfk='1'">
            private DevExpress.XtraEditors.GridLookUpEdit gridLookUpEdit<xsl:value-of select="@name"/>;
            private DevExpress.XtraGrid.Views.Grid.GridView gridLookUpEditView<xsl:value-of select="@name"/>;
            private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			
<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
		<xsl:variable name="FKFormularRefId" select="@formularid"/>
		<xsl:if test="//lbDMF/formulare/formular[@ID=$FKFormularRefId][@applicationid=$ApplicationID]/@applicationid=$ApplicationID">
<xsl:choose>
	<xsl:when test="@isfk='1'">
		private DevExpress.XtraGrid.Views.Grid.GridView repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>View;
		private DevExpress.XtraEditors.Repository.RepositoryItemSearchLookUpEdit repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
		
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
		// <xsl:value-of select="@dbtype"/>
		//private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
		// <xsl:value-of select="@dbtype"/>
		//private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PasswordField'">
		// <xsl:value-of select="@dbtype"/>
		//private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='HiddenField'">
		// <xsl:value-of select="@dbtype"/>
		//private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='ApprovedClaimField'">
            // A claim field should not be changed without knowing what one does. This data is probably synched to other systems for security management and thus may go out of sync.
		private DevExpress.XtraGrid.Columns.GridColumn gridColumnLookup<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>;
			</xsl:when>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
		</xsl:if>
</xsl:for-each>
			
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableNameOfField][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
            private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            private DevExpress.XtraEditors.CheckEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Date'">
            private DevExpress.XtraEditors.DateEdit date<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='DateTime'">
            private DevExpress.XtraEditors.DateEdit date<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            private DevExpress.XtraEditors.MemoEdit text<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            private DevExpress.XtraRichEdit.RichEditControl rich<xsl:value-of select="@name"/>;
			private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //private DevExpress.XtraEditors.TextEdit text<xsl:value-of select="@name"/>;
			//private DevExpress.XtraLayout.LayoutControlItem layoutControlItem<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>


</xsl:for-each>



	}
}
</xsl:template>
</xsl:stylesheet>