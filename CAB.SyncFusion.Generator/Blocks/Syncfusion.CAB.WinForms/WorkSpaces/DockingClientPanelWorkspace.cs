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
using System.Windows.Forms;
using System.Drawing;

using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.WinForms;

using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using System.ComponentModel;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
	/// <summary>
    /// Represents panel derived control for use with Essential Tools Docking framework
    /// </summary>
    [ToolboxBitmap(typeof(DockingClientPanelWorkspace), "ToolboxIcons.DockingClientPanelWorkspace.bmp")]
    public class DockingClientPanelWorkspace : 
        DockingClientPanel,
        IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields
        private bool m_bActivatingSmartPart = false;
        private bool m_bNeedApplySmartInfo = false;
        private DockingClientPanelSmartPartInfo CabSmartInfo = new DockingClientPanelSmartPartInfo();
        private DockingClientPanelSmartPartInfo CabSmartInfoDefault = new DockingClientPanelSmartPartInfo();
        private WorkspaceComposer<Control, DockingClientPanelSmartPartInfo> composer;
        private WorkItem m_WorkItem;
        /// <summary>
        /// This parts field acts like a hastable. It stores the smartparts.
        /// </summary>      
        private Dictionary<string, Control> parts = new Dictionary<string, Control>();
        #endregion

        #region Constractor
        /// <summary>
        /// Initializes a new instance of the <see cref="DockingClientPanelWorkspace"/> class.
        /// </summary>
        public DockingClientPanelWorkspace()
        {
            composer = new WorkspaceComposer<Control, DockingClientPanelSmartPartInfo>(this);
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
        /// Disposes control that is present in the workspace
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control control = sender as Control;
            if (control != null)
                composer.ForceClose(control);
        }

        /// <summary>
        /// Activates the Top most Control present in the control list
        /// </summary>
        private void ActivateTopMost(Control smartPart)
        {
        	int index = -1;
            if (this.Controls.Count > 0)
            {
                index = this.GetNextVisibleControl(this.Controls.IndexOf(smartPart), true);
                if(index != -1 && index != this.Controls.IndexOf(smartPart))
                    composer.Activate(this.Controls[index]);
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="index"></param>
        /// <param name="up">If True - moving to the beggining of the collection, 
        /// else - to it's end.</param>
        /// <returns></returns>
        private int GetNextVisibleControl(int index, bool up)
        {
            int itemIndex = -1;
            int count = 0;

            if (index == -1 && this.Controls.Count > 0)
                return 0;

            if (up)
            {
                itemIndex = index - 1;

                while (index != itemIndex && count != this.Controls.Count)
                {
                    if (itemIndex < 0)
                        itemIndex = this.Controls.Count - 1;

                    if (this.Controls[itemIndex].Visible)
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

                while (index != itemIndex && count != this.Controls.Count)
                {
                    if (itemIndex > (this.Controls.Count - 1))
                        itemIndex = 0;

                    if (this.Controls[itemIndex].Visible)
                    {
                        break;
                    }

                    itemIndex++;
                    count++;
                }
            }

            if (count == this.Controls.Count)
            {
                itemIndex = -1;
            }

            return itemIndex;
        }

        /// <summary>
        /// Generate the addition and display of the design-time controls in the workspace
        /// </summary>
        private void PopulateControls()
        {
            if (parts.Count != this.Controls.Count)
            {
                foreach (Control ctrl in this.Controls)
                {
                    if (!this.parts.ContainsValue(ctrl))
                    {
                        this.Show(ctrl, this.CabSmartInfo);
                    }
                }
            }
        }

        /// <summary>
        /// Set the smartpart properties, such as the container bgcolor and smartpart's forecolor.
        /// </summary>
        /// <param name="smartpart">It is a control that acts as a view</param>
        /// <param name="smartPartInfo">The popup smart part info.</param>
        private void SetSmartPartBehaviour(Control smartpart, DockingClientPanelSmartPartInfo smartPartInfo)
        {
            this.CabSmartInfoDefault = (DockingClientPanelSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<DockingClientPanelSmartPartInfo>(this.CabSmartInfoDefault, smartPartInfo);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = smartPartInfo;

            this.BackColor = this.CabSmartInfo.BGColor;
            this.ForeColor = this.CabSmartInfo.FGColor;
        }
        
        #endregion

        #region ProtectedMembers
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
        /// Called when [apply smart part info].
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnApplySmartPartInfo(Control smartPart, DockingClientPanelSmartPartInfo smartPartInfo)
        {
            PopulateControls();
            if (this.parts.ContainsValue(smartPart))
            {
                SetSmartPartBehaviour(smartPart, smartPartInfo);
            }
        }

        /// <summary>
        /// Closes the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnClose(Control smartPart)
        {
            parts.Remove(smartPart.Name);
            this.Controls.Remove(smartPart);
            smartPart.Disposed -= ControlDisposed;
            ActivateTopMost(smartPart);
        }

        /// <summary>
        /// Hides the SmartPart, and displays the Top Most Control present in the Control List
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnHide(Control smartPart)
        {
            smartPart.Hide();
            ActivateTopMost(smartPart);
        }

        /// <summary>
        /// Shows the SmartPart
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnShow(Control smartPart, DockingClientPanelSmartPartInfo smartPartInfo)
        {
            if (!this.Controls.Contains(smartPart))
            {
                parts.Add(smartPart.Name, smartPart);
                smartPart.Dock = DockStyle.Fill;
                this.Controls.Add(smartPart);

                //Set the smartpart properties using custom smartpartinfo.
                SetSmartPartBehaviour(smartPart, smartPartInfo);
                smartPart.Disposed += new EventHandler(ControlDisposed);
                Activate(smartPart);
            }
        }

        /// <summary>
        /// Hooks up the controls added at design-time.
        /// </summary>
        protected override void OnCreateControl()
        {
            base.OnCreateControl();
            PopulateControls();
        }

        /// <summary>
        /// Raises the SmartPartActivated EventHandler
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
        /// Raises the SmartPartClosing EventHandler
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

        #region IComposableWorkspace<Control,SmartPartInfo> Members

        DockingClientPanelSmartPartInfo IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return SmartPartInfo.ConvertTo<DockingClientPanelSmartPartInfo>(source);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.OnActivate(Control smartPart)
        {
            OnActivate(smartPart);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, DockingClientPanelSmartPartInfo smartPartInfo)
        {
            OnApplySmartPartInfo(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.OnClose(Control smartPart)
        {
            OnClose(smartPart);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.OnHide(Control smartPart)
        {
            OnHide(smartPart);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.OnShow(Control smartPart, DockingClientPanelSmartPartInfo smartPartInfo)
        {
            OnShow(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            OnSmartPartActivated(e);
        }

        void IComposableWorkspace<Control, DockingClientPanelSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<DockingClientPanelSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(DockingClientPanelSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(DockingClientPanelSmartPartInfo));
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
            if (this.SmartParts.Contains(smartPart))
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
                if (!typeof(DockingClientPanelSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = DockingClientPanelSmartPartInfo.ConvertTo<DockingClientPanelSmartPartInfo>(smartPartInfo);
                }

                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}
