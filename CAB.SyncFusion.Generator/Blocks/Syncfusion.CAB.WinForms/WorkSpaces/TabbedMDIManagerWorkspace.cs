//===============================================================================
// Microsoft patterns & practices
// CompositeUI Application Block
//===============================================================================
// Copyright � Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.WinForms.Properties;
using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using Microsoft.Practices.CompositeUI;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
    /// <summary>
    /// Implements a Workspace that shows smartparts in windows.
    /// </summary>
    public class TabbedMDIManagerWorkspace : 
        Workspace<Control, TabbedMDIManagerSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields
        
        private Dictionary<Control, Form> windowDictionary = new Dictionary<Control, Form>();
        private bool fireActivatedFromForm = true;
        private bool m_bNeedApplySmartInfo = false;
        private bool m_bActivatingSmartPart = false;
        private TabbedMDIManagerSmartPartInfo CabSmartInfo = new TabbedMDIManagerSmartPartInfo();
        private TabbedMDIManagerSmartPartInfo CabSmartInfoDefault = new TabbedMDIManagerSmartPartInfo();

        private Form m_parentMdiForm;
        private TabbedMDIManager m_TabbedMDIManager;
        private WorkItem m_WorkItem;

        #endregion

        #region Constructor
        /// <summary>
        /// Initializes a new instance of the <see cref="TabbedMDIManagerWorkspace"/> class.
        /// </summary>
        /// <param name="parentForm"></param>
        public TabbedMDIManagerWorkspace(Form parentForm)
        {
            this.m_parentMdiForm = parentForm;
            this.m_parentMdiForm.IsMdiContainer = true;
            this.m_TabbedMDIManager = new TabbedMDIManager();
            this.m_TabbedMDIManager.AttachToMdiContainer(this.m_parentMdiForm);
        }

        /// <summary>
        /// Use this constructor, when parentForm contains manager.
        /// </summary>
        /// <param name="manager"></param>
        /// <param name="parentForm"></param>
        public TabbedMDIManagerWorkspace(TabbedMDIManager manager, Form parentForm)
        {
            this.m_parentMdiForm = parentForm;
            this.m_parentMdiForm.IsMdiContainer = true;
            this.m_TabbedMDIManager = manager;
            this.m_TabbedMDIManager.AttachToMdiContainer(this.m_parentMdiForm);
        }

        /// <summary>
        /// Dependency injection setter property to get the <see cref="WorkItem"/> where the 
        /// object is contained.
        /// </summary>
        [ServiceDependency]
        public new WorkItem WorkItem
        {
            set
            {
                m_WorkItem = value;
                base.WorkItem = value;
            }
        }

        #endregion
        
        #region Public

        /// <summary>
        /// Gets instance of TabbedMDIManager.
        /// </summary>
        public TabbedMDIManager Manager
        {
            get { return m_TabbedMDIManager; }
        }

        /// <summary>
        /// Read-only view of WindowDictionary.
        /// </summary>
        [Browsable(false)]
        public ReadOnlyDictionary<Control, Form> Windows
        {
            get { return new ReadOnlyDictionary<Control, Form>(windowDictionary); }
        }

        #endregion

        #region Protected

        /// <summary>
        /// Creates a form if it does not already exist and adds the given control.
        /// </summary>
        /// <param name="control"></param>
        /// <returns></returns>
        protected Form GetOrCreateForm(Control control)
        {
            WindowForm form;
            if (this.windowDictionary.ContainsKey(control))
            {
                form = (WindowForm)this.windowDictionary[control];
            }
            else
            {
                form = new WindowForm();
                this.windowDictionary.Add(control, form);
                form.Controls.Add(control);
                CalculateSize(control, form);
                control.Disposed += ControlDisposed;
                WireUpForm(form);
            }

            return form;
        }

        /// <summary>
        /// Sets specific properties for the given form.
        /// </summary>
        protected void SetTabWindowProperties(Form form, TabbedMDIManagerSmartPartInfo info)
        {
            this.CabSmartInfoDefault = (TabbedMDIManagerSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<TabbedMDIManagerSmartPartInfo>(this.CabSmartInfoDefault, info);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = info;

            form.Text = !m_bActivatingSmartPart ? this.CabSmartInfo.Title : form.Text;
            form.Width = this.CabSmartInfo.Width != 0 ? this.CabSmartInfo.Width : form.Width;
            form.Height = this.CabSmartInfo.Height != 0 ? this.CabSmartInfo.Height : form.Height;
            form.ControlBox = this.CabSmartInfo.ControlBox;
            form.MaximizeBox = this.CabSmartInfo.MaximizeBox;
            form.MinimizeBox = this.CabSmartInfo.MinimizeBox;
            form.Icon = this.CabSmartInfo.Icon;
            form.Location = this.CabSmartInfo.Location;
            this.m_TabbedMDIManager.TabStyle = this.CabSmartInfo.TabStyle;
            this.m_TabbedMDIManager.ThemesEnabled = this.CabSmartInfo.ThemesEnabled;
            this.m_TabbedMDIManager.ShowCloseButton = this.CabSmartInfo.ShowCloseButton;
            this.m_TabbedMDIManager.UseIconsInTabs = this.CabSmartInfo.UseIconsInTab;
            this.m_TabbedMDIManager.CloseOnMiddleButtonClick = this.CabSmartInfo.CloseOnMouseMiddleClick;
            this.m_TabbedMDIManager.CloseButtonVisible = this.CabSmartInfo.CloseButtonVisible;
            this.m_TabbedMDIManager.Visible = this.CabSmartInfo.Visible;
            this.m_TabbedMDIManager.DropDownButtonVisible = this.CabSmartInfo.DropDownButtonVisible;
            this.m_TabbedMDIManager.AllowTabGroupCustomizing = this.CabSmartInfo.AllowTabGroupCustomizing;
            if (this.m_TabbedMDIManager.MdiChildren.Length > 0)
            {
                TabHost host = this.m_TabbedMDIManager.GetTabHostFromForm(this.m_TabbedMDIManager.MdiChildren[0]);
                host.MDITabPanel.Alignment = this.CabSmartInfo.TabAlignment;
                host.MDITabPanel.TextAlignment = this.CabSmartInfo.TextAlignment;
                host.MDITabPanel.TabGap = this.CabSmartInfo.TabGap;
            }
        }

        /// <summary>
        /// Sets the location information for the given form.
        /// </summary>
        protected void SetWindowLocation(Form form, TabbedMDIManagerSmartPartInfo info)
        {
            form.Location = info.Location;
        }

        #endregion

        #region Private

        /// <summary>
        /// Event handler that disposes the controls after it gets closed
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control control = sender as Control;
            if (control != null && base.SmartParts.Contains(sender))
            {
                CloseInternal(control);
            }
        }

        private void WireUpForm(WindowForm form)
        {
            form.WindowFormClosing += new EventHandler<WorkspaceCancelEventArgs>(WindowFormClosing);
            form.WindowFormClosed += new EventHandler<WorkspaceEventArgs>(WindowFormClosed);
            form.WindowFormActivated += new EventHandler<WorkspaceEventArgs>(WindowFormActivated);
        }

        private void WindowFormActivated(object sender, WorkspaceEventArgs e)
        {
            if (fireActivatedFromForm)
            {
                RaiseSmartPartActivated(e.SmartPart);
                base.SetActiveSmartPart(e.SmartPart);
            }
        }

        private void WindowFormClosed(object sender, WorkspaceEventArgs e)
        {
            RemoveEntry((Control)e.SmartPart);
            base.InnerSmartParts.Remove((Control)e.SmartPart);
        }

        private void WindowFormClosing(object sender, WorkspaceCancelEventArgs e)
        {
            base.RaiseSmartPartClosing(e);
        }

        private void CalculateSize(Control smartPart, Form form)
        {
            form.Size = new Size(smartPart.Size.Width, smartPart.Size.Height + 20);
        }

        private void RemoveEntry(Control spcontrol)
        {
            this.windowDictionary.Remove(spcontrol);
        }

        private void ShowForm(Form form, TabbedMDIManagerSmartPartInfo smartPartInfo)
        {
            SetTabWindowProperties(form, smartPartInfo);
            form.Show();
            SetWindowLocation(form, smartPartInfo);
            form.BringToFront();
        }

        #endregion

        #region Private Form Class

        /// <summary>
        /// WindowForm class
        /// </summary>
        private class WindowForm : Form
        {
            /// <summary>
            /// Fires when form is closing
            /// </summary>
            public event EventHandler<WorkspaceCancelEventArgs> WindowFormClosing;

            /// <summary>
            /// Fires when form is closed
            /// </summary>
            public event EventHandler<WorkspaceEventArgs> WindowFormClosed;

            /// <summary>
            /// Fires when form is activated
            /// </summary>
            public event EventHandler<WorkspaceEventArgs> WindowFormActivated;

            /// <summary>
            /// Handles Activated Event.
            /// </summary>
            /// <param name="e"></param>
            protected override void OnActivated(EventArgs e)
            {
                if (this.Controls.Count > 0)
                {
                    this.WindowFormActivated(this, new WorkspaceEventArgs(this.Controls[0]));
                }

                base.OnActivated(e);
            }

            /// <summary>
            /// Handles the Closing Event
            /// </summary>
            /// <param name="e"></param>
            protected override void OnClosing(CancelEventArgs e)
            {
                if (this.Controls.Count > 0)
                {
                    WorkspaceCancelEventArgs cancelArgs = FireWindowFormClosing(this.Controls[0]);
                    e.Cancel = cancelArgs.Cancel;

                    if (cancelArgs.Cancel == false)
                    {
                        //this.Controls[0].Hide();
                        //changes - dispose the smartpart when closed
                        this.Controls[0].Dispose();
                    }
                }

                base.OnClosing(e);
            }

            /// <summary>
            /// Handles the Closed Event
            /// </summary>
            /// <param name="e"></param>
            protected override void OnClosed(EventArgs e)
            {
                if ((this.WindowFormClosed != null) &&
                    (this.Controls.Count > 0))
                {
                    this.WindowFormClosed(this, new WorkspaceEventArgs(this.Controls[0]));
                }

                base.OnClosed(e);
            }

            private WorkspaceCancelEventArgs FireWindowFormClosing(object smartPart)
            {
                WorkspaceCancelEventArgs cancelArgs = new WorkspaceCancelEventArgs(smartPart);

                if (this.WindowFormClosing != null)
                {
                    this.WindowFormClosing(this, cancelArgs);
                }

                return cancelArgs;
            }
        }

        #endregion

        #region Behavior overrides

        /// <summary>
        /// Shows the form for the smart part and brings it to the front.
        /// </summary>
        protected override void OnActivate(Control smartPart)
        {
            // Prevent double firing from composer Workspace class and from form.
            try
            {
                fireActivatedFromForm = false;
                Form form = windowDictionary[smartPart];
                form.BringToFront();
                form.Show();
            }
            finally
            {
                fireActivatedFromForm = true;
            }
        }

        /// <summary>
        /// Sets the properties on the window based on the information.
        /// </summary>
        protected override void OnApplySmartPartInfo(Control smartPart, TabbedMDIManagerSmartPartInfo smartPartInfo)
        {
            Form form = windowDictionary[smartPart];
                        
            SetTabWindowProperties(form, smartPartInfo);
            SetWindowLocation(form, smartPartInfo);
        }

        /// <summary>
        /// Shows a form for the smart part and sets its properties.
        /// </summary>
        protected override void OnShow(Control smartPart, TabbedMDIManagerSmartPartInfo smartPartInfo)
        {
            Form form = GetOrCreateForm(smartPart);
            form.MdiParent = this.m_parentMdiForm;
            smartPart.Show();
            smartPart.Dock = DockStyle.Fill;
            ShowForm(form, smartPartInfo);
        }

        /// <summary>
        /// Hides the form where the smart part is being shown.
        /// </summary>
        protected override void OnHide(Control smartPart)
        {
            Form form = windowDictionary[smartPart];
            form.Hide();
        }

        /// <summary>
        /// Closes the form where the smart part is being shown.
        /// </summary>
        protected override void OnClose(Control smartPart)
        {
            Form form = windowDictionary[smartPart];
            smartPart.Disposed -= ControlDisposed;

            // Remove the smartPart from the form to avoid disposing it.
            form.Controls.Remove(smartPart);

            form.Close();
            windowDictionary.Remove(smartPart);

            smartPart.Dispose();
        }

        /// <summary>
        /// Shows a smart part in the UI.
        /// </summary>
        /// <param name="smartPart">Smart part to show.</param>
        public new void Show(object smartPart)
        {
            if (this.GetRegisteredSmartPartInfo(smartPart) != null)
            {
                base.Show(smartPart);
            }
            else
            {
                this.Show(smartPart, this.CabSmartInfo);
            }
        }

        private ISmartPartInfo GetRegisteredSmartPartInfo(object smartPart)
        {
            ISmartPartInfo smartPartInfo = null;
            ISmartPartInfoProvider provider = smartPart as ISmartPartInfoProvider;
            if (m_WorkItem != null)
            {
                smartPartInfo = m_WorkItem.GetSmartPartInfo<TabbedMDIManagerSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(TabbedMDIManagerSmartPartInfo));
                }
                if (smartPartInfo == null)
                {
                    smartPartInfo = m_WorkItem.GetSmartPartInfo<SmartPartInfo>(smartPart);
                }
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(SmartPartInfo));
                }
            }
            else if (provider != null)
            {
                smartPartInfo = provider.GetSmartPartInfo(typeof(TabbedMDIManagerSmartPartInfo));
                if (smartPartInfo == null)
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(SmartPartInfo));
                }
            }

            return smartPartInfo;
        }

        /// <summary>
        /// Shows a smart part in the UI.
        /// </summary>
        /// <param name="smartPart">Smart part to show.</param>
        /// <param name="smartPartInfo">The smart part info.</param>
        public new void Show(object smartPart, ISmartPartInfo smartPartInfo)
        {
            if (this.SmartParts.Contains(smartPart))
            {
                m_bActivatingSmartPart = true;
            }

            base.Show(smartPart, smartPartInfo);

            m_bActivatingSmartPart = false;
        }
        
        #endregion

        #region ISyncWorkspaceExtender Memebers

        /// <summary>
        /// Shows the specified smart part.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <param name="smartPartInfo">The smart part info.</param>
        /// <param name="usePersistState">Indicates how to apply values of smartpartinfo
        /// to persist state for the workspace. True - apply persisted values and non-default values of smartpartinfo, 
        /// False - completely override persist state with smartpartinfo.</param>
        public void Show(object smartPart, ISmartPartInfo smartPartInfo, bool usePersistState)
        {
            if (usePersistState)
            {
                m_bNeedApplySmartInfo = true;

                this.Show(smartPart, smartPartInfo);

                m_bNeedApplySmartInfo = false;
            }
            else
            {
                if (!typeof(TabbedMDIManagerSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = TabbedMDIManagerSmartPartInfo.ConvertTo<TabbedMDIManagerSmartPartInfo>(smartPartInfo);
                }

                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}