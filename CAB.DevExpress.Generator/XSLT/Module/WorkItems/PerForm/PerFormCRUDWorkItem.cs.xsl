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

<xsl:template name="PerFormCRUDWorkItem.cs">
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
using System.Drawing;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using <xsl:value-of select="$ApplicationName"/>Module.Properties;
using CABDevExpress.SmartPartInfos;
using DevExpress.XtraBars;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.EventBroker;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.WinForms;
using DevExpress.XtraEditors;
using <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>;


<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	public class <xsl:value-of select="$FormularName"/>CRUDWorkItem : WorkItem
	{
		public static readonly string <xsl:value-of select="$FormularName"/>DETAIL_TABWORKSPACE = "tabbedWorkspace1";

		
        ViewMode viewMode;

        internal ViewMode ViewMode
        {
            get { return viewMode; }
            set { viewMode = value; }
        }

		private WorkItem parentWorkItem;
        private Services.<xsl:value-of select="$TableName"/>Service _<xsl:value-of select="$FormularName"/>Service;
        private <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> current<xsl:value-of select="$FormularName"/>;
		private int index;

		// React upon CRUD events only when active
		bool EnableSharedCRUDEvents;

        [ServiceDependency]
        public Services.<xsl:value-of select="$TableName"/>Service <xsl:value-of select="$FormularName"/>Service
        {
            set { _<xsl:value-of select="$FormularName"/>Service = value; index = 0;}
        }

		[ServiceDependency]
		public WorkItem ParentWorkItem
		{
			set { parentWorkItem = value; }
		}

		
		private BarItem edit<xsl:value-of select="$FormularName"/>MenuItem1;
		
		private <xsl:value-of select="$ApplicationName"/>Module.Forms.GenericDataLayoutCRUDFormView&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>&gt;<xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView;
		private <xsl:value-of select="$FormularName"/>SimpleCRUDFormView<xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>SimpleCRUDFormView;
		private <xsl:value-of select="$FormularName"/>LayoutCRUDFormView<xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>LayoutCRUDFormView;
        private <xsl:value-of select="$FormularName"/>PerFormGridView<xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>GridCRUDFormView;
		private BarStaticItem addressLabel;

		// This event is published to indicate that the module would like to
		// "update status". The only subscriber to this event today is the shell
		// which updates the status bar. These two components don't know anything
		// about one another, because they communicate indirectly via the
		// EventBroker. In reality, you can have any number of publishers and
		// any number of subscribers; in fact, other modules will undoubtedly
		// also publish status update events.
		[EventPublication(EventNames.StatusUpdate, PublicationScope.Global)]
		public event EventHandler&lt;DataEventArgs&lt;string&gt;&gt; UpdateStatusTextEvent;

		protected void ShowGrid()
		{
            if (<xsl:value-of select="$FormularName"/>GridCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>GridCRUDFormView.IsDisposed)
	    		<xsl:value-of select="$FormularName"/>GridCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>PerFormGridView&gt;();
            else if (<xsl:value-of select="$FormularName"/>GridCRUDFormView == null)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>PerFormGridView&gt;();
		}

		protected void ShowSimple()
		{
            if (<xsl:value-of select="$FormularName"/>SimpleCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.IsDisposed)
	    		<xsl:value-of select="$FormularName"/>SimpleCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView&gt;();
            else if (<xsl:value-of select="$FormularName"/>SimpleCRUDFormView == null)
                <xsl:value-of select="$FormularName"/>SimpleCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView&gt;();
		}

		protected void ShowLayout()
		{
            if (<xsl:value-of select="$FormularName"/>LayoutCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.IsDisposed)
	    		<xsl:value-of select="$FormularName"/>LayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView&gt;();
            else if (<xsl:value-of select="$FormularName"/>LayoutCRUDFormView == null)
                <xsl:value-of select="$FormularName"/>LayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView&gt;();
		}

		protected void ShowGenericDataLayout()
		{
            if (<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.IsDisposed)
	    		<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$ApplicationName"/>Module.Forms.GenericDataLayoutCRUDFormView&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>&gt;&gt;();
            else if (<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView == null)
                <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$ApplicationName"/>Module.Forms.GenericDataLayoutCRUDFormView&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>&gt;&gt;();
		}
		
		public void Show(IWorkspace parentWorkspace)
		{
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) ShowLayout();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) ShowGenericDataLayout();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) ShowSimple();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) ShowGrid();
			
			AddMenuItems();

			var <xsl:value-of select="$FormularName"/> = (<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>)State[WorkItemStates.<xsl:value-of select="$FormularName"/>];

			//OnStatusTextUpdate(string.Format("Editing {0}", <xsl:value-of select="$FormularName"/>.ToString()));
			var smartPartInfo = new XtraWindowSmartPartInfo
			                    	{
			                    		Title = "<xsl:value-of select="$FormularName"/>",
                                        Icon = Icon.FromHandle(Resources.<xsl:value-of select="$FormularName"/>.GetHicon())
			                    	};
									
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
			{
				<xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Dock = DockStyle.Fill;
				parentWorkspace.Show(<xsl:value-of select="$FormularName"/>LayoutCRUDFormView, smartPartInfo);
			}
			
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
			{
				<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.Dock = DockStyle.Fill;
				parentWorkspace.Show(<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView, smartPartInfo);
			}
			
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            {
				<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Dock = DockStyle.Fill;
				parentWorkspace.Show(<xsl:value-of select="$FormularName"/>SimpleCRUDFormView, smartPartInfo);
			}
			
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid)
            {
				<xsl:value-of select="$FormularName"/>GridCRUDFormView.Dock = DockStyle.Fill;
				parentWorkspace.Show(<xsl:value-of select="$FormularName"/>GridCRUDFormView, smartPartInfo);
			}

			//UpdateUserAddressLabel(<xsl:value-of select="$FormularName"/>);

			Activate();
            parentWorkspace.SmartPartActivated += new EventHandler&lt;WorkspaceEventArgs&gt;(parentWorkspace_SmartPartActivated);

			// When activating, force focus on the first tab in the view.
			// Extensions may have added stuff at the end of the tab.
			//<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.FocusFirstTab();
		}

        void parentWorkspace_SmartPartActivated(object sender, WorkspaceEventArgs e)
        {
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
			{
				if ((e.SmartPart==<xsl:value-of select="$FormularName"/>LayoutCRUDFormView)&amp;&amp; (this.Status==WorkItemStatus.Inactive))
					this.Activate();
			}

			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
			{
				if ((e.SmartPart==<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView)&amp;&amp; (this.Status==WorkItemStatus.Inactive))
					this.Activate();
			}

			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
			{
				if ((e.SmartPart==<xsl:value-of select="$FormularName"/>SimpleCRUDFormView)&amp;&amp; (this.Status==WorkItemStatus.Inactive))
					this.Activate();
			}

			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid)
			{
				if ((e.SmartPart==<xsl:value-of select="$FormularName"/>GridCRUDFormView)&amp;&amp; (this.Status==WorkItemStatus.Inactive))
					this.Activate();
			}
			
        }

		protected void Refresh()
		{
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Refresh();
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.Refresh();
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Refresh();
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.Refresh();
		}
		
		public void WorkWith<xsl:value-of select="$FormularName"/>(<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> _<xsl:value-of select="$FormularName"/>) {
		
		}
		
		protected void SetViewEntity()
		{
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.<xsl:value-of select="$FormularName"/> = current<xsl:value-of select="$FormularName"/>;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.TItem = current<xsl:value-of select="$FormularName"/>;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.<xsl:value-of select="$FormularName"/> = current<xsl:value-of select="$FormularName"/>;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.Select<xsl:value-of select="$FormularName"/>(current<xsl:value-of select="$FormularName"/>);
			Refresh();
		}

		protected <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/> GetViewEntity()
		{
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) return <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.<xsl:value-of select="$FormularName"/>;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) return <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.TItem;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) return <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.<xsl:value-of select="$FormularName"/>;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) return <xsl:value-of select="$FormularName"/>GridCRUDFormView.<xsl:value-of select="$FormularName"/>;
			throw new Exception("View mode not supported");
		}
		
		protected bool IsViewDisposed()
		{
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm &amp;&amp; <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.IsDisposed) return true;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm &amp;&amp; <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.IsDisposed) return true;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm &amp;&amp; <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.IsDisposed) return true;
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid &amp;&amp; <xsl:value-of select="$FormularName"/>GridCRUDFormView.IsDisposed) return true;
			return false;
		}

        [CommandHandler("Save")]
        public void OnSave(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
 
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

			_<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
        }
		
        [CommandHandler("Delete")]
        public void OnDelete(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents ) return;
			if (IsViewDisposed()) return;
            _<xsl:value-of select="$FormularName"/>Service.Delete(current<xsl:value-of select="$FormularName"/>);
			
			if (index &gt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1) index--;
			if (_<xsl:value-of select="$FormularName"/>Service.Count() == 0)
				current<xsl:value-of select="$FormularName"/> = null;
			SetViewEntity();
        }

        [CommandHandler("New")]
        public void OnNew(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = new <xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>();
            _<xsl:value-of select="$FormularName"/>Service.Add(current<xsl:value-of select="$FormularName"/>);
			SetViewEntity();
        }

        [CommandHandler("First")]
        public void OnFirst(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
			
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            index = 0;
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
			SetViewEntity();
        }

        [CommandHandler("Previous")]
        public void OnPrevious(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
            if (index &gt; 0) index--;
			
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
			SetViewEntity();
        }

        [CommandHandler("Next")]
        public void OnNext(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
            if (index &lt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1) index++;

			
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
			SetViewEntity();
        }

        [CommandHandler("Last")]
        public void OnLast(object sender, EventArgs e)
        {
			if (!EnableSharedCRUDEvents) return;
			if (IsViewDisposed()) return;
            index = _<xsl:value-of select="$FormularName"/>Service.Count() - 1;
			
			if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm) <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm) <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm) <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGrid) <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
			SetViewEntity();
        }
		
		private void UpdateUserAddressLabel(<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/><xsl:value-of select="' '"/><xsl:value-of select="$FormularName"/>)
		{
			if (addressLabel != null) return;

			addressLabel = new BarStaticItem();
			UIExtensionSites[ExtensionSiteNames.MainStatus].Add(addressLabel);
			addressLabel.Caption = <xsl:value-of select="$FormularName"/>.ToString(); //<xsl:value-of select="$FormularName"/>.Address1;
		}

        private void createCommand(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string Caption, BarItem command1, string extensionSite)
        {
            //extensionSite = ExtensionSiteNames.File;
            // add also the the Quick Access Toolbar and to the ApplicationMenu
            parentWorkItem.UIExtensionSites[ExtensionSiteNames.RibbonQuickAccessToolbar].Add(command1);
            parentWorkItem.UIExtensionSites[<xsl:value-of select="$ApplicationName"/>RibbonGroup].Add(command1);

            parentWorkItem.Commands[Caption].AddInvoker(command1, "ItemClick");
        }

        private void CreateBarButtonItem(string <xsl:value-of select="$ApplicationName"/>RibbonGroup, string extensionSite, string Caption, Bitmap icon, ref BarItem item)
        {
            if (item == null)
            {
                item = new BarButtonItem
                {
                    Caption = Caption,
                    Hint = Caption,
                    Glyph = icon,
                    LargeGlyph = icon
                };
                //UIExtensionSites[ExtensionSiteNames.File].Add(item);
				createCommand(<xsl:value-of select="$ApplicationName"/>RibbonGroup, Caption, item, extensionSite);
            }
        }

		private void AddMenuItems()
		{
		}

		private void SetUIElementVisibility(bool visible)
		{
			EnableSharedCRUDEvents = visible;

			if (edit<xsl:value-of select="$FormularName"/>MenuItem1 != null)
				edit<xsl:value-of select="$FormularName"/>MenuItem1.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;

			if (addressLabel != null)
				addressLabel.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;
		}

		// We watch for when we are activated (i.e., shown to
		// be worked on), we want to fire a status update event and show ourselves
		// in the provided workspace.
		protected override void OnActivated()
		{
			base.OnActivated();

			SetUIElementVisibility(true);
		}

		protected override void OnDeactivated()
		{
			base.OnDeactivated();

			SetUIElementVisibility(false);
		}

		protected virtual void OnStatusTextUpdate(string newText)
		{
			if (UpdateStatusTextEvent != null)
			{
				UpdateStatusTextEvent(this, new DataEventArgs&lt;string&gt;(newText));
			}
		}

		//note let this string constant server to inform that it's not defined anywhere else in code
		[CommandHandler("<xsl:value-of select="$FormularName"/>MouseOver")]
		public void On<xsl:value-of select="$FormularName"/>Edit(object sender, EventArgs args)
		{
			if (Status != WorkItemStatus.Active) return;

			Form form = <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.ParentForm;
			string tooltipText = "This is <xsl:value-of select="$FormularName"/> work item " + ID;
			var toolTip = new ToolTip {IsBalloon = true};
			if (form != null) 
				toolTip.Show(tooltipText, form, form.Size.Width - 30, 30, 3000);
		}
	}
}
</xsl:template>
</xsl:stylesheet>