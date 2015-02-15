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
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using Microsoft.Practices.CompositeUI;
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
using lbDMFManager.Common;
using lbDMFManager.Services;
using lbDMFManager.Module.Views;

namespace lbDMFManager.Module.WorkItems
{
    public class AnwendungenCRUDWorkItem : WorkItem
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
        private anwendungenService _AnwendungenService;
        private anwendungen currentAnwendungen;
        private int index;

        // React upon CRUD events only when active
        bool EnableSharedCRUDEvents;

        [ServiceDependency]
        public Services.anwendungenService AnwendungenService
        {
            set
            {
                _AnwendungenService = value;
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


        private AnwendungenPerFormGridView AnwendungenGridCRUDFormView;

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
            if (AnwendungenGridCRUDFormView != null &amp;&amp; AnwendungenGridCRUDFormView.IsDisposed)
                AnwendungenGridCRUDFormView = Items.AddNew&lt;AnwendungenPerFormGridView&gt;();
            else if (AnwendungenGridCRUDFormView == null)
                AnwendungenGridCRUDFormView = Items.AddNew&lt;AnwendungenPerFormGridView&gt;();
        }

        protected void ShowSimple()
        {
            //if (AnwendungenSimpleCRUDFormView != null &amp;&amp; AnwendungenSimpleCRUDFormView.IsDisposed)
            //    AnwendungenSimpleCRUDFormView = Items.AddNew&lt;AnwendungenSimpleCRUDFormView&gt;();
            //else if (AnwendungenSimpleCRUDFormView == null)
            //    AnwendungenSimpleCRUDFormView = Items.AddNew&lt;AnwendungenSimpleCRUDFormView&gt;();
        }

        protected void ShowLayout()
        {
            //if (AnwendungenLayoutCRUDFormView != null &amp;&amp; AnwendungenLayoutCRUDFormView.IsDisposed)
            //    AnwendungenLayoutCRUDFormView = Items.AddNew&lt;AnwendungenLayoutCRUDFormView&gt;();
            //else if (AnwendungenLayoutCRUDFormView == null)
            //    AnwendungenLayoutCRUDFormView = Items.AddNew&lt;AnwendungenLayoutCRUDFormView&gt;();
        }

        protected void ShowGenericDataLayout()
        {
            //if (AnwendungenGenericDataLayoutCRUDFormView != null &amp;&amp; AnwendungenGenericDataLayoutCRUDFormView.IsDisposed)
            //    AnwendungenGenericDataLayoutCRUDFormView = Items.AddNew&lt;lbDMFManagerModule.Forms.GenericDataLayoutCRUDFormView&lt;lbDMFManagerCommon.XPO.anwendungen&gt;&gt;();
            //else if (AnwendungenGenericDataLayoutCRUDFormView == null)
            //    AnwendungenGenericDataLayoutCRUDFormView = Items.AddNew&lt;lbDMFManagerModule.Forms.GenericDataLayoutCRUDFormView&lt;lbDMFManagerCommon.XPO.anwendungen&gt;&gt;();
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

            var Anwendungen = (anwendungen)State[WorkItemStates.Anwendungen];

            //OnStatusTextUpdate(string.Format("Editing {0}", Anwendungen.ToString()));
            var smartPartInfo = new DockingClientPanelSmartPartInfo
            {
                Title = "Anwendungen"//,
                //Icon = Icon.FromHandle(Resources.Anwendungen.GetHicon())
            };

            //if (viewMode == ViewMode.ViewDesignableForm)
            //{
            //    AnwendungenLayoutCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(AnwendungenLayoutCRUDFormView, smartPartInfo);
            //}

            //if (viewMode == ViewMode.ViewGenericDataLayoutForm)
            //{
            //    AnwendungenGenericDataLayoutCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(AnwendungenGenericDataLayoutCRUDFormView, smartPartInfo);
            //}

            //if (viewMode == ViewMode.ViewFixedForm)
            //{
            //    AnwendungenSimpleCRUDFormView.Dock = DockStyle.Fill;
            //    parentWorkspace.Show(AnwendungenSimpleCRUDFormView, smartPartInfo);
            //}

            if (viewMode == ViewMode.ViewGrid)
            {
                AnwendungenGridCRUDFormView.Dock = DockStyle.Fill;
                parentWorkspace.Show(AnwendungenGridCRUDFormView, smartPartInfo);
            }

            //UpdateUserAddressLabel(Anwendungen);

            Activate();
            parentWorkspace.SmartPartActivated += new EventHandler&lt;WorkspaceEventArgs&gt;(parentWorkspace_SmartPartActivated);

            // When activating, force focus on the first tab in the view.
            // Extensions may have added stuff at the end of the tab.
            //AnwendungenSimpleCRUDFormView.FocusFirstTab();
        }

        void parentWorkspace_SmartPartActivated(object sender, WorkspaceEventArgs e)
        {
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //{
            //    if ((e.SmartPart == AnwendungenLayoutCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //{
            //    if ((e.SmartPart == AnwendungenGenericDataLayoutCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //{
            //    if ((e.SmartPart == AnwendungenSimpleCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
            //        this.Activate();
            //}

            if (viewMode == ViewMode.ViewGrid)
            {
                if ((e.SmartPart == AnwendungenGridCRUDFormView) &amp;&amp; (this.Status == WorkItemStatus.Inactive))
                    this.Activate();
            }

        }

        protected void Refresh()
        {
            //if (viewMode == ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.Refresh();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.Refresh();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.Refresh();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.Refresh();
        }

        public void WorkWithAnwendungen(anwendungen _Anwendungen)
        {

        }

        // Move to position
        protected void SetViewEntity(int index)
        {
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.Position(index);
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.Position(index);
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.Position(index);
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.Position(index);

            Refresh();
        }

        protected anwendungen GetViewEntity()
        {
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    return AnwendungenLayoutCRUDFormView.Anwendungen;
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    return AnwendungenGenericDataLayoutCRUDFormView.TItem;
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    return AnwendungenSimpleCRUDFormView.Anwendungen;
            if (viewMode == ViewMode.ViewGrid)
                return AnwendungenGridCRUDFormView.Anwendungen;
            throw new Exception("View mode not supported");
        }

        protected bool IsViewDisposed()
        {
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm &amp;&amp; AnwendungenLayoutCRUDFormView.IsDisposed)
            //    return true;
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm &amp;&amp; AnwendungenGenericDataLayoutCRUDFormView.IsDisposed)
            //    return true;
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm &amp;&amp; AnwendungenSimpleCRUDFormView.IsDisposed)
            //    return true;
            if (viewMode == ViewMode.ViewGrid &amp;&amp; AnwendungenGridCRUDFormView.IsDisposed)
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

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.EndEdit();

            _AnwendungenService.Save(currentAnwendungen);
        }

        [CommandHandler("Delete")]
        public void OnDelete(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            _AnwendungenService.Delete(currentAnwendungen);

            if (index &gt; _AnwendungenService.Count() - 1)
                index--;
            if (_AnwendungenService.Count() == 0)
                currentAnwendungen = null;
            SetViewEntity(index);
        }

        [CommandHandler("New")]
        public void OnNew(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            _AnwendungenService.Save(currentAnwendungen);
            currentAnwendungen = new anwendungen();
            _AnwendungenService.Add(currentAnwendungen);
            SetViewEntity(index);
        }

        [CommandHandler("First")]
        public void OnFirst(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.EndEdit();

            _AnwendungenService.Save(currentAnwendungen);
            index = 0;
            currentAnwendungen = _AnwendungenService.GetByIndex(index);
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

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.EndEdit();

            _AnwendungenService.Save(currentAnwendungen);
            currentAnwendungen = _AnwendungenService.GetByIndex(index);
            SetViewEntity(index);
        }

        [CommandHandler("Next")]
        public void OnNext(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            if (index &lt; _AnwendungenService.Count() - 1)
                index++;


            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.EndEdit();

            _AnwendungenService.Save(currentAnwendungen);
            currentAnwendungen = _AnwendungenService.GetByIndex(index);
            SetViewEntity(index);
        }

        [CommandHandler("Last")]
        public void OnLast(object sender, EventArgs e)
        {
            if (!EnableSharedCRUDEvents)
                return;
            if (IsViewDisposed())
                return;
            index = _AnwendungenService.Count() - 1;

            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewDesignableForm)
            //    AnwendungenLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewGenericDataLayoutForm)
            //    AnwendungenGenericDataLayoutCRUDFormView.EndEdit();
            //if (viewMode == lbDMFManagerModule.WorkItems.lbDMFManager.ViewMode.ViewFixedForm)
            //    AnwendungenSimpleCRUDFormView.EndEdit();
            if (viewMode == ViewMode.ViewGrid)
                AnwendungenGridCRUDFormView.EndEdit();

            _AnwendungenService.Save(currentAnwendungen);
            currentAnwendungen = _AnwendungenService.GetByIndex(index);
            SetViewEntity(index);
        }

        private void UpdateUserAddressLabel(anwendungen Anwendungen)
        {
            //if (addressLabel != null)
            //    return;

            //addressLabel = new BarStaticItem();
            //UIExtensionSites[ExtensionSiteNames.MainStatus].Add(addressLabel);
            //addressLabel.Caption = Anwendungen.ToString(); //Anwendungen.Address1;
        }

        //private void createCommand(string lbDMFManagerRibbonGroup, string Caption, BarItem command1, string extensionSite)
        //{
        //    //extensionSite = ExtensionSiteNames.File;
        //    // add also the the Quick Access Toolbar and to the ApplicationMenu
        //    parentWorkItem.UIExtensionSites[ExtensionSiteNames.RibbonQuickAccessToolbar].Add(command1);
        //    parentWorkItem.UIExtensionSites[lbDMFManagerRibbonGroup].Add(command1);

        //    parentWorkItem.Commands[Caption].AddInvoker(command1, "ItemClick");
        //}

        //private void CreateBarButtonItem(string lbDMFManagerRibbonGroup, string extensionSite, string Caption, Bitmap icon, ref BarItem item)
        //{
        //    if (item == null)
        //    {
        //        item = new BarButtonItem
        //        {
        //            Caption = Caption,
        //            Hint = Caption,
        //            Glyph = icon,
        //            LargeGlyph = icon
        //        };
        //        //UIExtensionSites[ExtensionSiteNames.File].Add(item);
        //        createCommand(lbDMFManagerRibbonGroup, Caption, item, extensionSite);
        //    }
        //}

        private void AddMenuItems()
        {
        }

        private void SetUIElementVisibility(bool visible)
        {
            EnableSharedCRUDEvents = visible;

            //if (editAnwendungenMenuItem1 != null)
            //    editAnwendungenMenuItem1.Visibility = visible ? BarItemVisibility.Always : BarItemVisibility.Never;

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
        //[CommandHandler("AnwendungenMouseOver")]
        //public void OnAnwendungenEdit(object sender, EventArgs args)
        //{
        //    if (Status != WorkItemStatus.Active)
        //        return;

        //    Form form = AnwendungenSimpleCRUDFormView.ParentForm;
        //    string tooltipText = "This is Anwendungen work item " + ID;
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