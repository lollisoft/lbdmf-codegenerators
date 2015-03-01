#region Copyright Syncfusion Inc. 2001 - 2010
// Copyright Syncfusion Inc. 2001 - 2010. All rights reserved.
// Use of this code is subject to the terms of our license.
// A copy of the current license can be obtained at any time by e-mailing
// licensing@syncfusion.com. Any infringement will be prosecuted under
// applicable laws. 
#endregion
using System;
using System.Collections.Generic;
using System.Text;
using System.Drawing;
using System.Windows.Forms;

using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.WinForms;

using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using Syncfusion.Windows.Forms.Tools.Enums;
using System.ComponentModel;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
    /// <summary>
    /// Implements a workspace that shows smartparts in a <see cref="SplitContainerAdv"/>.
    /// </summary>
	[ToolboxBitmap(typeof(SplitContainerAdvWorkspace), "ToolboxIcons.SplitContainerAdvWorkspace.bmp")]
    public class SplitContainerAdvWorkspace : 
        SplitContainerAdv,
        IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields

        private bool m_bActivatingSmartPart = false;
        private bool m_bNeedApplySmartInfo = false;
        private WorkspaceComposer<Control, SplitContainerAdvSmartPartInfo> composer;
        private SplitContainerAdvSmartPartInfo CabSmartInfo = new SplitContainerAdvSmartPartInfo();
        private SplitContainerAdvSmartPartInfo CabSmartInfoDefault = new SplitContainerAdvSmartPartInfo();
        private WorkItem m_WorkItem;

        #endregion

        #region Constructor
        /// <summary>
        /// Initializes a new instance of the <see cref="SplitContainerAdvWorkspace"/> class.
        /// </summary>
        public SplitContainerAdvWorkspace()
        {
            composer = new WorkspaceComposer<Control, SplitContainerAdvSmartPartInfo>(this);
            
            this.CabSmartInfo.Panel1MinSize = this.Panel1MinSize;
            this.CabSmartInfo.Panel2MinSize = this.Panel2MinSize;
            this.CabSmartInfo.Panel1Collapsed = this.Panel1Collapsed;
            this.CabSmartInfo.Panel2Collapsed = this.Panel2Collapsed;
            this.CabSmartInfo.IsSplitterFixed = this.IsSplitterFixed;
            this.CabSmartInfo.SplitterDistance = this.SplitterDistance;
            this.CabSmartInfo.SplitterIncrement = this.SplitterIncrement;
            this.CabSmartInfo.SplitterWidth = this.SplitterWidth;
            
            this.CabSmartInfo.DockStyle = DockStyle.Fill;
            this.CabSmartInfo.Style = this.Style;
            this.CabSmartInfo.Orientation = this.Orientation;
            this.CabSmartInfoDefault.DockStyle = DockStyle.Fill;
            this.CabSmartInfoDefault.Style = this.Style;
            this.CabSmartInfoDefault.Orientation = this.Orientation;            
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

        #region Private Members
        /// <summary>
        /// Adds the SmartPart to the Left/Right of the SplitContainerAdv Panel based on the information sent through the
        /// SmartPartInfo object
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        private void AddControlToPanel(Control smartPart, SplitContainerAdvSmartPartInfo smartPartInfo)
        {
            this.CabSmartInfoDefault = (SplitContainerAdvSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<SplitContainerAdvSmartPartInfo>(this.CabSmartInfoDefault, smartPartInfo);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = smartPartInfo;

            if (this.CabSmartInfo.PanelSide == PanelSide.Left)
            {
                this.Panel1.Controls.Add(smartPart);
            }
            else
            {
                this.Panel2.Controls.Add(smartPart);
            }

            if (this.CabSmartInfo.DockStyle.HasValue)
            {
                smartPart.Dock = this.CabSmartInfo.DockStyle.Value;
            }
            else
            {
                smartPart.Dock = this.CabSmartInfoDefault.DockStyle.Value;
            }

            if (this.CabSmartInfo.Style.HasValue)
            {
                this.Style = this.CabSmartInfo.Style.Value;
            }
            else
            {
                this.Style = this.CabSmartInfoDefault.Style.Value;
            }

            if (this.CabSmartInfo.Orientation.HasValue)
            {
                this.Orientation = this.CabSmartInfo.Orientation.Value;
            }
            else
            {
                this.Orientation = this.CabSmartInfoDefault.Orientation.Value;
            }
            
            this.Panel1MinSize = this.CabSmartInfo.Panel1MinSize;
            this.Panel2MinSize = this.CabSmartInfo.Panel2MinSize;
            this.Panel1Collapsed = this.CabSmartInfo.Panel1Collapsed;
            this.Panel2Collapsed = this.CabSmartInfo.Panel2Collapsed;
            this.SplitterDistance = this.CabSmartInfo.SplitterDistance;
            this.SplitterIncrement = this.CabSmartInfo.SplitterIncrement;
            this.SplitterWidth = this.CabSmartInfo.SplitterWidth;
            this.IsSplitterFixed = this.CabSmartInfo.IsSplitterFixed;
        }

        /// <summary>
        /// Event Handler for disposing control once they are closed
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control control = sender as Control;
            if (control != null)
            {
                composer.ForceClose(control);
            }
        }

        #endregion

        #region Protected Virtual Functions

        /// <summary>
        /// Activates the given SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnActivate(Control smartPart)
        {
            smartPart.BringToFront();
            smartPart.Show();
        }

        /// <summary>
        /// Applies the SmartPartInfo by adding the SmartPart again to the Control Collection List
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnApplySmartPartInfo(Control smartPart, SplitContainerAdvSmartPartInfo smartPartInfo)
        {
            AddControlToPanel(smartPart, smartPartInfo);
        }

        /// <summary>
        /// Closes the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnClose(Control smartPart)
        {
            smartPart.Disposed -= ControlDisposed;

            if(smartPart.IsHandleCreated)
                this.ActivateTopMost(smartPart, this.Panel1.Controls.Contains(smartPart) ? PanelSide.Left : PanelSide.Right);

            if (this.Panel1.Controls.Contains(smartPart))
            {
                this.Panel1.Controls.Remove(smartPart);
            }
            else if (this.Panel2.Controls.Contains(smartPart))
            {
                this.Panel2.Controls.Remove(smartPart);
            }

            smartPart.Dispose();
        }

        /// <summary>
        /// Hides the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnHide(Control smartPart)
        {
            smartPart.Hide();

            this.ActivateTopMost(smartPart, this.Panel1.Controls.Contains(smartPart) ? PanelSide.Left : PanelSide.Right);
        }

        private void ActivateTopMost(Control smartPart, PanelSide panelSide)
        {
            int index = -1;

            if (panelSide == PanelSide.Left)
            {
                if (this.Panel1.Controls.Count > 0)
                {
                    index = this.GetNextVisibleControl(PanelSide.Left, this.Panel1.Controls.IndexOf(smartPart), true);
                    if(index != -1 && index != this.Panel1.Controls.IndexOf(smartPart))
                        composer.Activate(this.Panel1.Controls[index]);
                }
                else if(this.Panel2.Controls.Count > 0)
                {
                    index = this.GetNextVisibleControl(PanelSide.Right, 0, true);
                    if (index != -1)
                        composer.Activate(this.Panel2.Controls[index]);
                }
            }
            else
            {
                if (this.Panel2.Controls.Count > 0)
                {
                    index = this.GetNextVisibleControl(PanelSide.Right, this.Panel2.Controls.IndexOf(smartPart), true);
                    if (index != -1 && index != this.Panel2.Controls.IndexOf(smartPart))
                        composer.Activate(this.Panel2.Controls[index]);
                }
                else if (this.Panel1.Controls.Count > 0)
                {
                    index = this.GetNextVisibleControl(PanelSide.Left, 0, true);
                    if (index != -1)
                        composer.Activate(this.Panel1.Controls[index]);
                }
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="index"></param>
        /// <param name="up">If True - moving to the beggining of the collection, 
        /// else - to it's end.</param>
        /// <returns></returns>
        private int GetNextVisibleControl(PanelSide panelSide, int  index, bool up)
        {
            int itemIndex = -1;
            int count = 0;

            ControlCollection col;
            if (panelSide == PanelSide.Left)
            {
                col = this.Panel1.Controls;
            }
            else
            {
                col = this.Panel2.Controls;
            }

            if (up)
            {
                itemIndex = index - 1;

                while (index != itemIndex && count != col.Count)
                {
                    if (itemIndex < 0)
                        itemIndex = col.Count - 1;

                    if (col[itemIndex].Visible)
                    {
                        break;
                    }

                    itemIndex--;
                    count++;
                }
            }
            else
            {
                itemIndex = index + 1;

                while (index != itemIndex && count != col.Count)
                {
                    if (itemIndex > (col.Count - 1))
                        itemIndex = 0;

                    if (col[itemIndex].Visible)
                    {
                        break;
                    }

                    itemIndex++;
                    count++;
                }
            }
            
            if (count == col.Count)
            {
                itemIndex = -1;
            }

            return itemIndex;
        }

        /// <summary>
        /// Shows the SmartPart, if the SmartPart is already present in the Control Collection List, It would
        /// activate the appropriate SmartPart accordingly
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnShow(Control smartPart, SplitContainerAdvSmartPartInfo smartPartInfo)
        {
            smartPart.Disposed += ControlDisposed;
            AddControlToPanel(smartPart, smartPartInfo);
            Activate(smartPart);
        }

        /// <summary>
        /// Raises the SmartPartActivated event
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
        /// Raises the SmartPartClosing event
        /// </summary>
        /// <param name="e"></param>
        protected virtual void OnSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            if (SmartPartClosing != null)
            {
                SmartPartClosing(this, e);
            }
        }

        #endregion

        #region IComposableWorkspace<Control,SplitContainerAdvSmartPartInfo> Members

        SplitContainerAdvSmartPartInfo IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return SmartPartInfo.ConvertTo<SplitContainerAdvSmartPartInfo>(source);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.OnActivate(Control smartPart)
        {
            OnActivate(smartPart);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, SplitContainerAdvSmartPartInfo smartPartInfo)
        {
            OnApplySmartPartInfo(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.OnClose(Control smartPart)
        {
            OnClose(smartPart);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.OnHide(Control smartPart)
        {
            OnHide(smartPart);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.OnShow(Control smartPart, SplitContainerAdvSmartPartInfo smartPartInfo)
        {
            OnShow(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            OnSmartPartActivated(e);
        }

        void IComposableWorkspace<Control, SplitContainerAdvSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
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
        public void ApplySmartPartInfo(object smartPart, ISmartPartInfo SplitContainerAdvSmartPartInfo)
        {
            composer.ApplySmartPartInfo(smartPart, SplitContainerAdvSmartPartInfo);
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<SplitContainerAdvSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(SplitContainerAdvSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(SplitContainerAdvSmartPartInfo));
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
        /// <param name="SplitContainerAdvSmartPartInfo">The smart part info.</param>
        public void Show(object smartPart, ISmartPartInfo SplitContainerAdvSmartPartInfo)
        {
            if(this.SmartParts.Contains(smartPart))
            {
                m_bActivatingSmartPart = true;
            }

            composer.Show(smartPart, SplitContainerAdvSmartPartInfo);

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
        public System.Collections.ObjectModel.ReadOnlyCollection<object> SmartParts
        {
            get
            {
                return composer.SmartParts;
            }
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
                if (!typeof(SplitContainerAdvSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = SplitContainerAdvSmartPartInfo.ConvertTo<SplitContainerAdvSmartPartInfo>(smartPartInfo);
                }
                                
                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}
