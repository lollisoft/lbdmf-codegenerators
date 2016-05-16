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

<xsl:template name="LayoutCRUDFormView.cs">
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
using DevExpress.XtraBars;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using System.IO;
using <xsl:value-of select="$ApplicationName"/>Module.Services;
using ShellCommon;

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
	public partial class <xsl:value-of select="$FormularName"/>LayoutCRUDFormView : XtraUserControl
	{
		private <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/><xsl:value-of select="' '"/>_<xsl:value-of select="$FormularName"/>;

		private int position;
		
		public void Position(int _position) {
			position = _position;
		}
		
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableNameLayoutCRUDFormView" select="@tablename"/>
<xsl:variable name="FKTableName" select="@fktable"/>
 
<xsl:choose>
	<xsl:when test="@isfk='1'">
		private <xsl:value-of select="$FKTableName"/>Service _<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameLayoutCRUDFormView"/>Service;

		// Make sure our required anwendungenService is available
		[ServiceDependency]
		public <xsl:value-of select="$FKTableName"/>Service <xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameLayoutCRUDFormView"/>Service
		{
			set 
			{ 
				_<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameLayoutCRUDFormView"/>Service = value;
				<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameLayoutCRUDFormView"/>BindingSource.DataSource = _<xsl:value-of select="$FieldName"/><xsl:value-of select="$TableNameLayoutCRUDFormView"/>Service.Load();
			}
		}
    </xsl:when>
</xsl:choose>
</xsl:for-each> 

		// The <xsl:value-of select="$FormularName"/> state is stored in our parent work item
		[State]
		public <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>
		{
			set 
            {
                if (_<xsl:value-of select="$FormularName"/> != null)
                {
                    _<xsl:value-of select="$FormularName"/>.Save();
                }

                _<xsl:value-of select="$FormularName"/> = value;
            }
			get 
            { 
                return _<xsl:value-of select="$FormularName"/>; 
            }
		}

		private WorkItem parentWorkItem;
		//private <xsl:value-of select="$FormularName"/>DetailController controller;

		public <xsl:value-of select="$FormularName"/>LayoutCRUDFormView()
		{
			InitializeComponent();

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableNameLayoutCRUDFormView" select="@tablename"/>
 
<xsl:choose>
	<xsl:when test="@isfk='1'">
        </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableNameLayoutCRUDFormView][@specialcolumn='1']">
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='PhoneNumber'">
            // Phonenumber format
            this.textNumber.Properties.Mask.EditMask = MaskedTextProvider.GetPhoneNumberFormat(MaskedTextProvider.STR_EnUS);
            this.textNumber.Properties.Mask.MaskType = MaskedTextProvider.GetPhoneNumberMaskType(MaskedTextProvider.STR_EnUS);
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each> 
		}

		[ServiceDependency]
		public WorkItem ParentWorkItem
		{
			set { parentWorkItem = value; }
		}

		//// We use our controller so we can show the comments page
		//[CreateNew]
		//public <xsl:value-of select="$FormularName"/>DetailController Controller
		//{
		//	set { controller = value; }
		//}

        private string GetLayoutFileName()
        {
            return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments), GetType().FullName + ".Layout.xml");
        }

		protected override void OnLoad(EventArgs e)
		{
			base.OnLoad(e);
            if (!File.Exists(GetLayoutFileName()))
                layoutControl1.SaveLayoutToXml(GetLayoutFileName());
            layoutControl1.RestoreLayoutFromXml(GetLayoutFileName());
            layoutControl1.OptionsCustomizationForm.ShowLoadButton = false;
            layoutControl1.OptionsCustomizationForm.ShowSaveButton = false;

			Refresh();
		}

		public void Refresh()
		{
<xsl:variable name="TableNameRefresh">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
			DevExpress.Xpo.XPCollection&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableNameRefresh"/>&gt; coll = new DevExpress.Xpo.XPCollection&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableNameRefresh"/>&gt;();
			<xsl:value-of select="$FormularName"/>BindingSource.DataSource = coll;
			<xsl:value-of select="$FormularName"/>BindingSource.Position = position;
		}
		
		public void EndEdit()
        {
            <xsl:value-of select="$FormularName"/>BindingSource.EndEdit();
        }

		private void OnShowComments(object sender, ItemClickEventArgs e)
		{
			//controller.Show<xsl:value-of select="$FormularName"/>Comments();
		}

		IDesignCollaboration collaborationClient;
		
        private void layoutControl1_HideCustomization(object sender, EventArgs e)
        {
			// Save layout local
            layoutControl1.SaveLayoutToXml(GetLayoutFileName());

			collaborationClient = parentWorkItem.Services.Get&lt;IDesignCollaboration&gt;(true);

			if (collaborationClient.IsCollaborationEnabled())
            {
                MemoryStream mStream = new MemoryStream();
                layoutControl1.SaveLayoutToStream(mStream);

                var buffer = mStream.GetBuffer();

				collaborationClient.SetScope("<xsl:value-of select="$ApplicationName"/>", "<xsl:value-of select="$FormularName"/>");
				collaborationClient.SetFormDesign(buffer);
				
				IScreenCaptureService capture = parentWorkItem.Services.Get&lt;IScreenCaptureService&gt;(true);

				capture.ImageCaptured += capture_ImageCaptured;

				capture.CaptureWindow(this.Handle);
			}
        }

		void capture_ImageCaptured(byte[] image)
        {
			collaborationClient.SetFormDesignImage(image);
			
			// Depending on the implementation and the user rights, this interacts is a service or uses for sample a shared web folder (Dropbox)
			collaborationClient.ShareDesign();
        }

	}
}
</xsl:template>
</xsl:stylesheet>