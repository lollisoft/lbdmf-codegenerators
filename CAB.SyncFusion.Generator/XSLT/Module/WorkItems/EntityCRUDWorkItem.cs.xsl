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

<xsl:template name="EntityCRUDWorkItem.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/>using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.EventBroker;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using ShellCommon.Constants;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows.Forms;
using <xsl:value-of select="$ApplicationName"/>.Common;
using <xsl:value-of select="$ApplicationName"/>.Services;
using <xsl:value-of select="$ApplicationName"/>.Module.Views;

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>.Module.WorkItems
{
    public class <xsl:value-of select="$FormularName"/>CRUDWorkItem : WorkItem
    {
        ViewMode viewMode;

        internal ViewMode ViewMode
        {
            get
            {
                return viewMode;
            }
            set
            {
                viewMode = value;
            }
        }

        private WorkItem parentWorkItem;
        private <xsl:value-of select="$TableName"/>Service _<xsl:value-of select="$FormularName"/>Service;
        private <xsl:value-of select="$TableName"/> current<xsl:value-of select="$FormularName"/>;
        private int index;

        // React upon CRUD events only when active
        bool EnableSharedCRUDEvents;

        [ServiceDependency]
        public Services.<xsl:value-of select="$TableName"/>Service <xsl:value-of select="$FormularName"/>Service
        {
            set
            {
                _<xsl:value-of select="$FormularName"/>Service = value;
                index = 0;
            }
        }

        [ServiceDependency]
        public WorkItem ParentWorkItem
        {
            set
            {
                parentWorkItem = value;
            }
        }


        private <xsl:value-of select="$FormularName"/>PerFormGridView <xsl:value-of select="$FormularName"/>GridCRUDFormView;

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
            //if (<xsl:value-of select="$FormularName"/>SimpleCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.IsDisposed)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView&gt;();
            //else if (<xsl:value-of select="$FormularName"/>SimpleCRUDFormView == null)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>SimpleCRUDFormView&gt;();
        }

        protected void ShowLayout()
        {
            //if (<xsl:value-of select="$FormularName"/>LayoutCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.IsDisposed)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView&gt;();
            //else if (<xsl:value-of select="$FormularName"/>LayoutCRUDFormView == null)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$FormularName"/>LayoutCRUDFormView&gt;();
        }

        protected void ShowGenericDataLayout()
        {
            //if (<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView != null &amp;&amp; <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.IsDisposed)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$ApplicationName"/>Module.Forms.GenericDataLayoutCRUDFormView&lt;<xsl:value-of select="$ApplicationName"/>Common.XPO.<xsl:value-of select="$FormularName"/>&gt;&gt;();
            //else if (<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView == null)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView = Items.AddNew&lt;<xsl:value-of select="$ApplicationName"/>Module.Forms.GenericDataLayoutCRUDFormView&lt;<xsl:value-of select="$ApplicationName"/>Common.XPO.<xsl:value-of select="$FormularName"/>&gt;&gt;();
        }

        public void Show(IWorkspace parentWorkspace)
        {
            if (viewMode == ViewMode.ViewDesignableForm)
                ShowLayout();
            if (viewMode == ViewMode.ViewGenericDataLayoutForm)
                ShowGenericDataLayout();
            if (viewMode == ViewMode.ViewFixedForm)
                ShowSimple();
            if (viewMode == ViewMode.ViewGrid)
                ShowGrid();

            AddMenuItems();

            var <xsl:value-of select="$FormularName"/> = (<xsl:value-of select="$TableName"/>)State[WorkItemStates.<xsl:value-of select="$FormularName"/>];

            //OnStatusTextUpdate(string.Format("Editing {0}", <xsl:value-of select="$FormularName"/>.ToString()));
            var smartPartInfo = new DockingClientPanelSmartPartInfo
            {
                Title = "<xsl:value-of select="$FormularName"/>"//,
                //Icon = Icon.FromHandle(Resources.<xsl:value-of select="$FormularName"/>.GetHicon())
            };

            //if (viewMode == ViewMode.ViewDesignableForm)
            //{
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(<xsl:value-of select="$FormularName"/>LayoutCRUDFormView, smartPartInfo);
            //}

            //if (viewMode == ViewMode.ViewGenericDataLayoutForm)
            //{
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(<xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView, smartPartInfo);
            //}

            //if (viewMode == ViewMode.ViewFixedForm)
            //{
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(<xsl:value-of select="$FormularName"/>SimpleCRUDFormView, smartPartInfo);
            //}

            if (viewMode == ViewMode.ViewGrid)
            {
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.Dock = DockStyle.Fill;
                parentWorkspace.Show(<xsl:value-of select="$FormularName"/>GridCRUDFormView, smartPartInfo);
            }

            Activate();
            parentWorkspace.SmartPartActivated += new EventHandler&lt;WorkspaceEventArgs&gt;(parentWorkspace_SmartPartActivated);

            // When activating, force focus on the first tab in the view.
            // Extensions may have added stuff at the end of the tab.
            //<xsl:value-of select="$FormularName"/>SimpleCRUDFormView.FocusFirstTab();
        }

        void parentWorkspace_SmartPartActivated(object sender, WorkspaceEventArgs e)
        {
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //{
            //    if ((e.SmartPart == <xsl:value-of select="$FormularName"/>LayoutCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //{
            //    if ((e.SmartPart == <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //{
            //    if ((e.SmartPart == <xsl:value-of select="$FormularName"/>SimpleCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            if (viewMode == ViewMode.ViewGrid)
            {
                if ((e.SmartPart == <xsl:value-of select="$FormularName"/>GridCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
                    this.Activate();
            }

        }

        protected void Refresh()
        {
            //if (viewMode == ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Refresh();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.Refresh();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Refresh();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.Refresh();
        }

        public void WorkWith<xsl:value-of select="$FormularName"/>(<xsl:value-of select="$TableName"/> _<xsl:value-of select="$FormularName"/>)
        {

        }

        // Move to position
        protected void SetViewEntity(int index)
        {
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.Position(index);
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.Position(index);
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.Position(index);
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.Position(index);

            Refresh();
        }

        protected <xsl:value-of select="$TableName"/> GetViewEntity()
        {
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    return <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.<xsl:value-of select="$FormularName"/>;
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    return <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.TItem;
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    return <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.<xsl:value-of select="$FormularName"/>;
            if (viewMode == ViewMode.ViewGrid)
                return <xsl:value-of select="$FormularName"/>GridCRUDFormView.<xsl:value-of select="$FormularName"/>;
            throw new Exception("View mode not supported");
        }

        protected bool IsViewDisposed()
        {
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm &amp;&amp; <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.IsDisposed)
            //    return true;
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm &amp;&amp; <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.IsDisposed)
            //    return true;
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm &amp;&amp; <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.IsDisposed)
            //    return true;
            if (viewMode == ViewMode.ViewGrid &amp;&amp; <xsl:value-of select="$FormularName"/>GridCRUDFormView.IsDisposed)
                return true;
            return false;
        }

        [CommandHandler("Save")]
        public void OnSave(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
        }

        [CommandHandler("Delete")]
        public void OnDelete(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            _<xsl:value-of select="$FormularName"/>Service.Delete(current<xsl:value-of select="$FormularName"/>);

            if (index &gt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1)
                index--;
            if (_<xsl:value-of select="$FormularName"/>Service.Count() == 0)
                current<xsl:value-of select="$FormularName"/> = null;
            SetViewEntity(index);
        }

        [CommandHandler("New")]
        public void OnNew(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = new <xsl:value-of select="$TableName"/>();
            _<xsl:value-of select="$FormularName"/>Service.Add(current<xsl:value-of select="$FormularName"/>);
            SetViewEntity(index);
        }

        [CommandHandler("First")]
        public void OnFirst(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            index = 0;
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
            SetViewEntity(index);
        }

        [CommandHandler("Previous")]
        public void OnPrevious(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            if (index &gt; 0)
                index--;

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
            SetViewEntity(index);
        }

        [CommandHandler("Next")]
        public void OnNext(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            if (index &lt; _<xsl:value-of select="$FormularName"/>Service.Count() - 1)
                index++;


            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
            SetViewEntity(index);
        }

        [CommandHandler("Last")]
        public void OnLast(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            index = _<xsl:value-of select="$FormularName"/>Service.Count() - 1;

            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewDesignableForm)
            //    <xsl:value-of select="$FormularName"/>LayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewGenericDataLayoutForm)
            //    <xsl:value-of select="$FormularName"/>GenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>.ViewMode.ViewFixedForm)
            //    <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                <xsl:value-of select="$FormularName"/>GridCRUDFormView.EndEdit();

            _<xsl:value-of select="$FormularName"/>Service.Save(current<xsl:value-of select="$FormularName"/>);
            current<xsl:value-of select="$FormularName"/> = _<xsl:value-of select="$FormularName"/>Service.GetByIndex(index);
            SetViewEntity(index);
        }

        private void AddMenuItems()
        {
        }

        private void SetUIElementVisibility(bool visible)
        {
            EnableSharedCRUDEvents = visible;

            //if (edit<xsl:value-of select="$FormularName"/>MenuItem1 != null)
            //    edit<xsl:value-of select="$FormularName"/>MenuItem1.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;

            //if (addressLabel != null)
            //    addressLabel.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;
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
        //[CommandHandler("<xsl:value-of select="$FormularName"/>MouseOver")]
        //public void On<xsl:value-of select="$FormularName"/>Edit(object sender, EventArgs args)
        //{
        //    if (Status != WorkItemStatus.Active)
        //        return;

        //    Form form = <xsl:value-of select="$FormularName"/>SimpleCRUDFormView.ParentForm;
        //    string tooltipText = "This is <xsl:value-of select="$FormularName"/> work item " + ID;
        //    var toolTip = new ToolTip
        //    {
        //        IsBalloon = true
        //    };
        //    if (form != null)
        //        toolTip.Show(tooltipText, form, form.Size.Width - 30, 30, 3000);
        //}
    }
}
</xsl:template>
</xsl:stylesheet>