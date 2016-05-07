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

<xsl:template name="PerFormGridView.cs">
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

using System;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.Services;
using DevExpress.Utils;
using DevExpress.Utils.Menu;
using DevExpress.XtraEditors;
using DevExpress.XtraGrid.Menu;
using DevExpress.XtraGrid.Views.Grid;
using DevExpress.XtraGrid.Views.Grid.ViewInfo;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	[SmartPart]
	public partial class <xsl:value-of select="$FormularName"/>PerFormGridView : XtraUserControl
	{

		private <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/><xsl:value-of select="' '"/>_<xsl:value-of select="$FormularName"/>;
		public <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>
        {
            get { return _<xsl:value-of select="$FormularName"/>; }
            set { _<xsl:value-of select="$FormularName"/> = value; }
        }

		private int position;
		
		public void Position(int _position) {
			position = _position;
		}

		
		//private <xsl:value-of select="$TableName"/>Service _<xsl:value-of select="$FormularName"/>Service;

<xsl:for-each select="//lbDMF/dbtables/table[@anwendungenid=$ApplicationID]">
		private System.Windows.Forms.BindingSource <xsl:value-of select="@name"/>BindingSource = new System.Windows.Forms.BindingSource();
</xsl:for-each>

<xsl:for-each select="//lbDMF/dbtables/table[@anwendungenid=$ApplicationID]">
		private <xsl:value-of select="@name"/>Service _<xsl:value-of select="@name"/>Service;
</xsl:for-each>

		private readonly DXMenuItem popupMenuItem = new DXMenuItem("Say Hello...");

<xsl:for-each select="//lbDMF/dbtables/table[@anwendungenid=$ApplicationID]">
		// Make sure our required <xsl:value-of select="@name"/>Service is available
		[ServiceDependency]
		public <xsl:value-of select="@name"/>Service <xsl:value-of select="@name"/>Service
		{
			set { _<xsl:value-of select="@name"/>Service = value; }
		}
</xsl:for-each>


		
		public void Select<xsl:value-of select="$FormularName"/>(<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> _<xsl:value-of select="$FormularName"/>)
		{
		
		}
		
		[ServiceDependency]
		public WorkItem ParentWorkItem { protected get; set; }

		public <xsl:value-of select="$FormularName"/>PerFormGridView()
		{
			InitializeComponent();
			
			// If the grid must be readonly, apply this
			//this.grid<xsl:value-of select="$FormularName"/>View.OptionsBehavior.Editable = false;

			grid<xsl:value-of select="$FormularName"/>View.MouseDown += grid_MouseDown;
			
<!-- Custom formatted fields -->			
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
 
<xsl:choose>
	<xsl:when test="@isfk='1'">
        </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='PhoneNumber'">
            // Phonenumber format
            this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>.Mask.EditMask = MaskedTextProvider.GetPhoneNumberFormat(MaskedTextProvider.STR_EnUS);
            this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>.Mask.MaskType = MaskedTextProvider.GetPhoneNumberMaskType(MaskedTextProvider.STR_EnUS);

            this.repositoryItemTextEdit<xsl:value-of select="$FieldName"/>.Mask.UseMaskAsDisplayFormat = true;
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each> 
			
<!-- Custom formatted detail fields -->			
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
		<xsl:choose>
			<xsl:when test="@dbtype='PhoneNumber'">
            // Phonenumber format
            this.repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>.Mask.EditMask = MaskedTextProvider.GetPhoneNumberFormat(MaskedTextProvider.STR_EnUS);
            this.repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>.Mask.MaskType = MaskedTextProvider.GetPhoneNumberMaskType(MaskedTextProvider.STR_EnUS);

            this.repositoryItemTextEditDetail<xsl:value-of select="$DetailFormularName"/><xsl:value-of select="@name"/>.Mask.UseMaskAsDisplayFormat = true;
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
			
		}

		void grid_MouseDown(object sender, MouseEventArgs e)
		{
			bool RightMouseClicked = (e.Button &amp; MouseButtons.Right) != 0;
			if (RightMouseClicked)
			{
				var view = sender as GridView;
				var mouseEventArgs = e as DXMouseEventArgs;
				if (view == null || mouseEventArgs == null)
					return;

				GridHitInfo hitInfo = view.CalcHitInfo(mouseEventArgs.Location);
				view.FocusedRowHandle = hitInfo.RowHandle;

				CreateAndShowPopupMenu(hitInfo, view);
			}
		}

		protected void CreateAndShowPopupMenu(GridHitInfo hitInfo, GridView view)
		{
			var menu = new ViewMenu(view);
			menu.Items.Add(popupMenuItem);
			menu.Show(hitInfo.HitPoint);
		}

		private void <xsl:value-of select="$FormularName"/>sView_Load(object sender, EventArgs e)
		{
			HookupCabEvents();

			RefreshData(true);
		}

        private void grid<xsl:value-of select="$FormularName"/>View_KeyUp(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.F5)
            {
                RefreshData(false);
            }
        }

		public void RefreshData(bool initial) 
		{
			try
            {
                if (initial)
                {
					<xsl:for-each select="//lbDMF/formulare/formular[@ID=$FormularID][@applicationid=$ApplicationID]">
					<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.DataSource = _<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>Service.Load();
					grid<xsl:value-of select="$FormularName"/>.DataSource = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource;
					<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.Position = position;
					grid<xsl:value-of select="$FormularName"/>View.SelectRow(grid<xsl:value-of select="$FormularName"/>View.GetRowHandle(position));
					</xsl:for-each>


					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = _<xsl:value-of select="@fktable"/>Service.Load();
					repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>.DataSource = <xsl:value-of select="@fktable"/>BindingSource;

					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = _<xsl:value-of select="@fktable"/>Service.Load();
					repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.DataSource = <xsl:value-of select="@fktable"/>BindingSource;
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
					</xsl:choose>
					</xsl:for-each>
				}
                else 
                {
					int _pos = <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.Position;
					grid<xsl:value-of select="$FormularName"/>View.BeginInit();
			
					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
					<xsl:choose>
					<xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>.BeginUpdate();
					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.BeginUpdate();
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
					</xsl:choose>
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formulare/formular[@ID=$FormularID][@applicationid=$ApplicationID]">
					<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.DataSource = null;
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
		
					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = null;
					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = null;
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
					</xsl:choose>
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formulare/formular[@ID=$FormularID][@applicationid=$ApplicationID]">
					<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.DataSource = _<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>Service.Load();
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">

					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = _<xsl:value-of select="@fktable"/>Service.Load();
					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">
					<xsl:value-of select="@fktable"/>BindingSource.DataSource = _<xsl:value-of select="@fktable"/>Service.Load();
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
					</xsl:choose>
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
					<xsl:choose>
					<xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>View.RefreshEditor(true);
					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>View.RefreshEditor(true);
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
					</xsl:choose>
					</xsl:for-each>

					<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]"><xsl:choose><xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="@name"/>.EndUpdate();
					<xsl:variable name="FKTable" select="@fktable"/>
					<xsl:variable name="FKColumn" select="@name"/>
					<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
					<xsl:variable name="DisplayField" select="@fkname"/> 
					<xsl:choose>
					<xsl:when test="@isfk='1'">repositoryItemSearchLookUpEdit<xsl:value-of select="$FKColumn"/><xsl:value-of select="$FKTable"/><xsl:value-of select="@name"/>.EndUpdate();
					</xsl:when>
					</xsl:choose>	
					</xsl:for-each>
					</xsl:when>
					<xsl:otherwise>
					</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

					grid<xsl:value-of select="$FormularName"/>View.EndInit();
					<xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.Position = _pos;
				}
			}
			catch (Exception e)
            {
                XtraMessageBox.Show("Daten konnten nicht geladen werden. Bitte versuchen Sie es nochmal.", "Fehler", MessageBoxButtons.OKCancel, MessageBoxIcon.Asterisk);
            }
		}
		
		
		public void EndEdit()
        {
            <xsl:value-of select="//lbDMF/formularfields/formular[@formularid=$FormularID][position()=1]/@tablename"/>BindingSource.EndEdit();
        }

		private void HookupCabEvents()
		{
			//ParentWorkItem.Commands[CommandNames.DxMenuSamplePopup].AddInvoker(popupMenuItem, "Click");
		}
	}
}
</xsl:template>
</xsl:stylesheet>