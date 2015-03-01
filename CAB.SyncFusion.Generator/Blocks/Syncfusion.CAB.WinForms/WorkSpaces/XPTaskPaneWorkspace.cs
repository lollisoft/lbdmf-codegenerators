#region Copyright Syncfusion Inc. 2001 - 2010
// Copyright Syncfusion Inc. 2001 - 2010. All rights reserved.
// Use of this code is subject to the terms of our license.
// A copy of the current license can be obtained at any time by e-mailing
// licensing@syncfusion.com. Any infringement will be prosecuted under
// applicable laws. 
#endregion
using System;
using System.Collections.Generic;
using System.Collections;
using System.ComponentModel;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Services;
using Microsoft.Practices.ObjectBuilder;

using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using System.Collections.ObjectModel;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
	/// <summary>
    /// Its a WordXP like control that you can see on the right side of Microsoft Word XP.
    /// </summary>
    [ToolboxBitmap(typeof(XPTaskPaneWorkspace), "ToolboxIcons.XPTaskPaneWorkspace.bmp")]
    public class XPTaskPaneWorkspace : 
        XPTaskPane, 
        IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields

        private Dictionary<Control, XPTaskPage> pages = new Dictionary<Control, XPTaskPage>();
        private WorkspaceComposer<Control, XPTaskPaneSmartPartInfo> composer;
        private XPTaskPaneSmartPartInfo CabSmartInfo = new XPTaskPaneSmartPartInfo();
        private XPTaskPaneSmartPartInfo CabSmartInfoDefault = new XPTaskPaneSmartPartInfo();
        private bool m_bPopulatingPages = false;
        private bool m_bActivatingSmartPart = false;
        private bool m_bNeedApplySmartInfo = false;
        private bool m_bActivating = false;
        private WorkItem m_WorkItem;

        #endregion

        #region Constructor

        /// <summary>
        /// Initializes a new instance of a XPTaskPaneWorkspace class.
        /// </summary>
        public XPTaskPaneWorkspace()
        {
            composer = new WorkspaceComposer<Control, XPTaskPaneSmartPartInfo>(this);
            this.CabSmartInfoDefault.VisualStyle = Syncfusion.Windows.Forms.VisualStyle.Default;
            this.CabSmartInfoDefault.Office2007ColorScheme = Syncfusion.Windows.Forms.Office2007Theme.Blue;

            this.AfterPageSelect += new WizardPageSelectEventHandler(XPTaskPaneWorkspace_AfterPageSelect);
        }

        /// <summary>
        /// Dependency injection setter property to get the <see cref="WorkItem"/> where the 
        /// object is contained.
        /// </summary>
        [ServiceDependency]
        public WorkItem WorkItem
        {
            set
            {
                m_WorkItem = value;
                composer.WorkItem = value;
            }
        }

        #endregion

        #region Properties
        /// <summary>
        /// returns a readonly collection of XPTaskPage objects present in the collection
        /// </summary>
        public Microsoft.Practices.CompositeUI.Utility.ReadOnlyDictionary<Control, XPTaskPage> Pages
        {
            get
            {
                return new Microsoft.Practices.CompositeUI.Utility.ReadOnlyDictionary<Control, XPTaskPage>(pages);
            }
        }

        #endregion

        #region Private Methods

        /// <summary>
        /// sets the XPTaskPage properties based on the SmartPartInfo provided
        /// </summary>
        /// <param name="page"></param>
        /// <param name="smartPartInfo"></param>
        private void SetTaskPageProperties(XPTaskPage page, XPTaskPaneSmartPartInfo smartPartInfo)
        {
            this.CabSmartInfoDefault = (XPTaskPaneSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<XPTaskPaneSmartPartInfo>(this.CabSmartInfoDefault, smartPartInfo);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = smartPartInfo;

            if (this.CabSmartInfo.VisualStyle.HasValue)
            {
                this.VisualStyle = this.CabSmartInfo.VisualStyle.Value;
            }
            else
            {
                this.VisualStyle = this.CabSmartInfoDefault.VisualStyle.Value;
            }

            if (this.CabSmartInfo.Office2007ColorScheme.HasValue)
            {
                this.Office2007ColorScheme = this.CabSmartInfo.Office2007ColorScheme.Value;
            }
            else
            {
                this.Office2007ColorScheme = this.CabSmartInfoDefault.Office2007ColorScheme.Value;
            }

            if(!m_bActivatingSmartPart)
            {
                if (this.CabSmartInfo.TaskPagePosition == TaskPagePosition.Beginning)
                {
                    XPTaskPage[] taskPages = GetTaskPages();
                    this.TaskPanePageContainer.Controls.Clear();
                    this.TaskPanePageContainer.Controls.Add(page);
                    this.TaskPanePageContainer.Controls.AddRange(taskPages);
                    this.SelectedPage = page;
                }
                else
                {
                    this.TaskPanePageContainer.Controls.Add(page);
                }
            }

            page.Title = !m_bActivatingSmartPart ? this.CabSmartInfo.Title : page.Title;
        }

        /// <summary>
        /// returns a TaskPage if found/creates a new instance of taskpage and adds it to the inner list
        /// </summary>
        /// <param name="smartPart"></param>
        /// <returns></returns>
        private XPTaskPage GetOrCreateTabPage(Control smartPart)
        {
            XPTaskPage page = null;
            Control current = smartPart;

            // If the XPTaskPage was added with the control at design-time, it will have a parent control, 
            // and somewhere up its containment chain we'll find one of our tabs.
            while (current != null && page == null)
            {
                current = current.Parent;
                page = current as XPTaskPage;
            }

            if (page == null)
            {
                page = new XPTaskPage();
                page.Controls.Add(smartPart);
                smartPart.Dock = DockStyle.Fill;
                page.Name = Guid.NewGuid().ToString();

                pages.Add(smartPart, page);
            }
            else if (!pages.ContainsKey(smartPart))
            {
                pages.Add(smartPart, page);
            }

            return page;
        }

        /// <summary>
        /// Populates pages for refreshing controls present in the inner list
        /// </summary>
        private void PopulatePages()
        {
            if (!m_bPopulatingPages && pages.Count != this.TaskPanePageContainer.Controls.Count)
            {
                if (this.Controls.Count > 0 && this.Controls.Count != this.TaskPages.Length)
                {
                    foreach (XPTaskPage page in this.TaskPages)
                    {
                        Control control = GetControlFromPage(page);
                        if (control != null && !composer.SmartParts.Contains(control))
                        {
                            this.CabSmartInfo.Title = page.Name;
                            m_bPopulatingPages = true;

                            try
                            {
                                this.Show(control, this.CabSmartInfo);
                            }
                            finally
                            {
                                m_bPopulatingPages = false;
                            }
                        }
                    }
                }
            }
        }

        /// <summary>
        /// returns the Control from the XPTaskPage object
        /// </summary>
        /// <param name="page"></param>
        /// <returns></returns>
        private Control GetControlFromPage(XPTaskPage page)
        {
            Control control = null;
            if (page.Controls.Count > 0)
            {
                control = page.Controls[0];
            }
            return control;
        }

        /// <summary>
        /// Disposes the Controls once the SmartPart gets closed
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control control = sender as Control;
            if (control != null && this.pages.ContainsKey(control))
                composer.ForceClose(control);
        }

        /// <summary>
        /// returns the index of the SmartPart from the TaskPages Collection
        /// </summary>
        /// <param name="smartPart"></param>
        /// <returns></returns>
        private int GetTaskPageIndex(Control smartPart)
        {
            int key = -1;
            
            for (int count = 0; count < this.TaskPages.Length; count++)
            {
                if (this.TaskPages[count].Name == pages[smartPart].Name)
                {
                    key = count;
                    break;
                }
            }
            
            return key;
        }

        /// <summary>
        /// returns the TaskPages collection of objects
        /// </summary>
        /// <returns></returns>
        private XPTaskPage[] GetTaskPages()
        {
            List<XPTaskPage> TaskPages = new List<XPTaskPage>();
            IEnumerator pagesEnum = this.TaskPanePageContainer.Controls.GetEnumerator();
            while (pagesEnum.MoveNext())
            {
                TaskPages.Add(pagesEnum.Current as XPTaskPage);
            }
            return TaskPages.ToArray();
        }

        private void XPTaskPaneWorkspace_AfterPageSelect(object sender, WizardPageSelectEventArgs e)
        {
            XPTaskPage page = e.Page as XPTaskPage;
            if (!m_bActivating && page != null && page.Controls.Count > 0)
            {
                Control smartPart = page.Controls[0];
                if (pages.ContainsKey(smartPart))
                    this.Activate(page.Controls[0]);
                else
                    this.Show(smartPart);
            }
        }

        #endregion

        #region internal methods
        /// <summary>
        /// Populates the Pages if it is added in the design time
        /// </summary>
        protected override void OnCreateControl()
        {
            base.OnCreateControl();
            PopulatePages();
        }

        #endregion

        #region Protected Virtual Implementation

        /// <summary>
        /// Activates the corresponding SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnActivate(Control smartPart)
        {
            PopulatePages();

            int key = GetTaskPageIndex(smartPart);
            if (key != -1)
            {
                m_bActivating = true;
                this.SelectedPage = this.TaskPages[key];
                m_bActivating = false;

                TaskPages[key].Show();
            }
        }

        /// <summary>
        /// Applies the SmartPartInfo to the corresponding SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnApplySmartPartInfo(Control smartPart, XPTaskPaneSmartPartInfo smartPartInfo)
        {
            PopulatePages();
            int key = GetTaskPageIndex(smartPart);
            if (key != -1)
            {
                SetTaskPageProperties(TaskPages[key], smartPartInfo);
            }
        }

        /// <summary>
        /// Closes the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnClose(Control smartPart)
        {
            PopulatePages();
            XPTaskPage page = pages[smartPart];
            
            if(smartPart.IsHandleCreated)
                this.ActivateTopMostPage(page);
            
            this.TaskPanePageContainer.Controls.Remove(page);
            pages.Remove(smartPart);
            smartPart.Disposed -= new EventHandler(ControlDisposed);
        }

        /// <summary>
        /// Shows the SmartPart with the SmartPartInfo applied to it
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnShow(Control smartPart, XPTaskPaneSmartPartInfo smartPartInfo)
        {
            PopulatePages();

            XPTaskPage page = GetOrCreateTabPage(smartPart);
            SetTaskPageProperties(page, smartPartInfo);
            page.Dock = DockStyle.Fill;
            smartPart.Disposed += ControlDisposed;
            this.Activate(smartPart);
        }

        /// <summary>
        /// Raises the SmartPartActivated Event
        /// </summary>
        /// <param name="e"></param>
        protected virtual void OnSmartPartActivated(WorkspaceEventArgs e)
        {
            if (SmartPartActivated != null)
            {
                SmartPartActivated(this, e);
            }
        }

        /// <summary>
        /// Raises the SmartPartClosing Event
        /// </summary>
        /// <param name="e"></param>
        protected virtual void OnSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            if (SmartPartClosing != null)
                SmartPartClosing(this, e);
        }

        /// <summary>
        /// returns the XPTaskPaneSmartPartInfo object
        /// </summary>
        /// <param name="source"></param>
        /// <returns></returns>
        protected virtual XPTaskPaneSmartPartInfo OnConvertFrom(ISmartPartInfo source)
        {
            return SmartPartInfo.ConvertTo<XPTaskPaneSmartPartInfo>(source);
        }

        /// <summary>
        /// Hides the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnHide(Control smartPart)
        {
            PopulatePages();
            int key = GetTaskPageIndex(smartPart);
            if (key != -1)
            {
                XPTaskPage page = this.TaskPages[key];
                page.Hide();

                this.ActivateTopMostPage(page);
            }
        }

        private void ActivateTopMostPage(XPTaskPage page)
        {
            bool needActivate = true;
            XPTaskPage pageToActivate = null;

            //No need to activate the only page in the collection.
            if (this.TaskPages.Length < 2)
                return;

            if (page.PreviousPage != null)
                pageToActivate = page.PreviousPage as XPTaskPage;
            else if(page.NextPage != null)
                pageToActivate = page.NextPage as XPTaskPage;
            else
            {
                this.PreviousPage();
                if (this.SelectedPage == page)
                {
                    needActivate = false;
                }
            }
            
            if (needActivate && pageToActivate != null && pageToActivate != page)
                this.SelectedPage = pageToActivate;
        }

        #endregion

        #region IComposableWorkspace<Control,SmartPartInfo> Members

        XPTaskPaneSmartPartInfo IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return OnConvertFrom(source);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.OnActivate(Control smartPart)
        {
            OnActivate(smartPart);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, XPTaskPaneSmartPartInfo smartPartInfo)
        {
            OnApplySmartPartInfo(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.OnClose(Control smartPart)
        {
            OnClose(smartPart);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.OnHide(Control smartPart)
        {
            OnHide(smartPart);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.OnShow(Control smartPart, XPTaskPaneSmartPartInfo smartPartInfo)
        {
            OnShow(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            OnSmartPartActivated(e);
        }

        void IComposableWorkspace<Control, XPTaskPaneSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            OnSmartPartClosing(e);
        }

        #endregion

        #region IWorkspace Members

        /// <summary>
        /// Activates the specified smart part within the workspace.
        /// </summary>
        /// <param name="smartPart">Smart part to activate.</param>
        public void Activate(object smartPart)
        {
            composer.Activate(smartPart);
        }

        /// <summary>
        /// Returns the currently active smart part within the workspace.
        /// </summary>
        public object ActiveSmartPart
        {
            get
            {
                return composer.ActiveSmartPart;
            }
        }

        /// <summary>
        /// Applies the specified smart part info to the specified smart part within the workspace.
        /// </summary>
        /// <param name="smartPart">Smart part to update</param>
        /// <param name="smartPartInfo">Smart part info to apply to the <paramref name="smartPart"/></param>
        public void ApplySmartPartInfo(object smartPart, ISmartPartInfo smartPartInfo)
        {
            composer.ApplySmartPartInfo(smartPart, smartPartInfo);
        }

        /// <summary>
        /// Closes the specified smart part and removes it from the workspace.
        /// </summary>
        /// <param name="smartPart">Smart part to close and remove.</param>
        public void Close(object smartPart)
        {
            composer.Close(smartPart);
        }

        /// <summary>
        /// Hides the specified smart part.
        /// </summary>
        /// <param name="smartPart">Smart part within the workspace that should be hidden.</param>
        public void Hide(object smartPart)
        {
            composer.Hide(smartPart);
        }

        /// <summary>
        /// Shows the specified smart part.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        public void Show(object smartPart)
        {
            if (this.GetRegisteredSmartPartInfo(smartPart) != null)
            {
                composer.Show(smartPart);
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<XPTaskPaneSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(XPTaskPaneSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(XPTaskPaneSmartPartInfo));
                if (smartPartInfo == null)
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(SmartPartInfo));
                }
            }

            return smartPartInfo;
        }

        /// <summary>
        /// Shows the specified smart part.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <param name="smartPartInfo">The smart part info.</param>
        public void Show(object smartPart, ISmartPartInfo smartPartInfo)
        {
            if(this.SmartParts.Contains(smartPart))
            {
                m_bActivatingSmartPart = true;
            }
                            
            composer.Show(smartPart, smartPartInfo);

            m_bActivatingSmartPart = false;
        }

        /// <summary>
        /// Invoked when a smart part is activated.
        /// </summary>
        public event EventHandler<WorkspaceEventArgs> SmartPartActivated;

        /// <summary>
        /// Invoked when a smart part is closing.
        /// </summary>
        public event EventHandler<WorkspaceCancelEventArgs> SmartPartClosing;

        /// <summary>
        /// See <see cref="IWorkspace.SmartParts"/> for more information.
        /// </summary>
        [Browsable(false)]
        [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]
        public ReadOnlyCollection<object> SmartParts
        {
            get { return composer.SmartParts; }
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
                if (!typeof(XPTaskPaneSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = XPTaskPaneSmartPartInfo.ConvertTo<XPTaskPaneSmartPartInfo>(smartPartInfo);
                }
                                
                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}
