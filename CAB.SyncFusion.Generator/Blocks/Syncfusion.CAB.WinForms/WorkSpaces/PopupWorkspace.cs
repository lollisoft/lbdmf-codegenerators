#region Copyright Syncfusion Inc. 2001 - 2010
// Copyright Syncfusion Inc. 2001 - 2010. All rights reserved.
// Use of this code is subject to the terms of our license.
// A copy of the current license can be obtained at any time by e-mailing
// licensing@syncfusion.com. Any infringement will be prosecuted under
// applicable laws. 
#endregion
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Collections.ObjectModel;
using System.Text;
using System.Windows.Forms;
using System.Collections;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Syncfusion.Windows.Forms;
using Syncfusion.CAB.WinForms.SmartPartInfos;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
    /// <summary>
    /// This is a custom workspace inherits Syncfusion's PopupControlContainer.
    /// </summary>
	[ToolboxBitmap(typeof(PopupWorkspace), "ToolboxIcons.PopupWorkspace.bmp")]
    public class PopupWorkspace : 
        PopupControlContainer,
        IComposableWorkspace<Control, PopupSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields
        private bool m_bActivatingSmartPart = false;
        private bool m_bNeedApplySmartInfo = false;
        private PopupSmartPartInfo CabSmartInfo = new PopupSmartPartInfo();
        private PopupSmartPartInfo CabSmartInfoDefault = new PopupSmartPartInfo();
        private WorkspaceComposer<Control, PopupSmartPartInfo> _composer;
        private WorkItem m_WorkItem;

        /// <summary>
        /// This parts field acts like a hastable. It stores the smartparts.
        /// </summary>      
        private Dictionary<string, Control> parts = new Dictionary<string, Control>();        

        #endregion

        #region Constructors & Properties

        /// <summary>
        /// Initializes a new instance of the <see cref="PopupWorkspace"/> class.
        /// </summary>
        public PopupWorkspace()
        {            
            _composer = new WorkspaceComposer<Control, PopupSmartPartInfo>(this);
            this.Name = "PopupContainerWorkspace";
            this.BorderStyle = BorderStyle.FixedSingle;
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
                _composer.WorkItem = value;
            }
        }
        #endregion

        #region IComposableWorkspace<Control,PopupSmartPartInfo> Members

        PopupSmartPartInfo IComposableWorkspace<Control, PopupSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return PopupSmartPartInfo.ConvertTo<PopupSmartPartInfo>(source);
        }

        void IComposableWorkspace<Control, PopupSmartPartInfo>.OnActivate(Control smartPart)
        {
            smartPart.BringToFront();

            this.Anchor = AnchorStyles.Top | AnchorStyles.Right | AnchorStyles.Bottom | AnchorStyles.Left;

            smartPart.Visible = true;

            smartPart.Show();
        }

        /// <summary>
        /// Called when [apply smart part info].
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <param name="PopupSmartPartInfo">The CAB smart part info.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, PopupSmartPartInfo PopupSmartPartInfo)
        {
            PopulateControls();
            if (this.parts.ContainsValue(smartPart))
            {
                SetSmartPartBehaviour(smartPart, PopupSmartPartInfo);
            }
        }

        /// <summary>
        /// When overridden in a derived class, closes and removes the smartPart
        /// from the workspace.
        /// </summary>
        /// <param name="smartPart">The smart part to close.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.OnClose(Control smartPart)
        {
            if (smartPart != null && this.Controls.Contains(smartPart))
            {
                parts.Remove(smartPart.Name);
                this.Controls.Remove(smartPart);
                smartPart.Disposed -= ControlDisposed;
                
                if(smartPart.IsHandleCreated)
                    ActivateTopMost(smartPart);
            }
        }

        /// <summary>
        /// Controls the disposed.
        /// </summary>
        /// <param name="sender">The sender.</param>
        /// <param name="e">The <see cref="System.EventArgs"/> instance containing the event data.</param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control smartPart = sender as Control;

            if (smartPart != null)
            {
                _composer.ForceClose(smartPart);
            }
        }

        /// <summary>
        /// When overridden in a derived class, hides the smartPart
        /// on the workspace.
        /// </summary>
        /// <param name="smartPart">The smart part to hide.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.OnHide(Control smartPart)
        {
            smartPart.Hide();
            ActivateTopMost(smartPart);
        }

        /// <summary>
        /// Called when [show].
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <param name="PopupSmartPartInfo">The popup smart part info.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.OnShow(Control smartPart, PopupSmartPartInfo PopupSmartPartInfo)
        {
            Control sp = smartPart;
            
            // check if we already have the part in our container...
            if (!parts.ContainsKey(sp.Name))
            {
                // if we don't have it in our container... add it..
                parts.Add(sp.Name, sp);
                this.Controls.Add(smartPart);
            }
            
            //Set the smartpart properties using custom smartpartinfo.
            SetSmartPartBehaviour(smartPart, PopupSmartPartInfo);
            sp.Dock = DockStyle.Fill;
            sp.Visible = true;
            smartPart.Disposed += ControlDisposed;
            _composer.Activate(smartPart);
        }

        /// <summary>
        /// Raises the <see cref="IWorkspace.SmartPartActivated"/> event on the composed workspace.
        /// </summary>
        /// <param name="e">The <see cref="EventArgs"/> to use for the event.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            if (SmartPartActivated != null)
            {
                SmartPartActivated(this, e);
            }
        }

        /// <summary>
        /// Raises the <see cref="IWorkspace.SmartPartClosing"/> event on the composed workspace.
        /// </summary>
        /// <param name="e">The <see cref="EventArgs"/> to use for the event.</param>
        void IComposableWorkspace<Control, PopupSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            if (SmartPartClosing != null)
            {
                SmartPartClosing(this, e);
            }
        }

        #endregion

        #region IWorkspace Members

        /// <summary>
        /// Activates the smartPart on the workspace.
        /// </summary>
        /// <param name="smartPart">The smart part to activate.</param>
        public void Activate(object smartPart)
        {
            _composer.Activate(smartPart);
        }

        /// <summary>
        /// The currently active smart part.
        /// </summary>
        /// <value></value>
        public object ActiveSmartPart
        {
            get { return _composer.ActiveSmartPart; }
        }

        /// <summary>
        /// Applies the smart part info.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <param name="PopupSmartPartInfo">The popup smart part info.</param>
        public void ApplySmartPartInfo(object smartPart, ISmartPartInfo PopupSmartPartInfo)
        {
            _composer.ApplySmartPartInfo(smartPart, PopupSmartPartInfo);
        }

        /// <summary>
        /// Closes a smart part. Disposing the smart part is the responsibility of the caller.
        /// </summary>
        /// <param name="smartPart">Smart part to close.</param>
        public void Close(object smartPart)
        {
            _composer.Close(smartPart);
        }

        /// <summary>
        /// Hides a smart part from the UI.
        /// </summary>
        /// <param name="smartPart">Smart part to hide.</param>
        public void Hide(object smartPart)
        {
            _composer.Hide(smartPart);
        }

        /// <summary>
        /// Shows a smart part in the UI.
        /// </summary>
        /// <param name="smartPart">Smart part to show.</param>
        public void Show(object smartPart)
        {
            if (this.GetRegisteredSmartPartInfo(smartPart) != null)
            {
                _composer.Show(smartPart);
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<PopupSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(PopupSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(PopupSmartPartInfo));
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
        /// <param name="PopupSmartPartInfo">The popup smart part info.</param>
        public void Show(object smartPart, ISmartPartInfo PopupSmartPartInfo)
        {
            if (this.SmartParts.Contains(smartPart))
            {
                m_bActivatingSmartPart = true;
            }

            _composer.Show(smartPart, PopupSmartPartInfo);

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
            get { return _composer.SmartParts; }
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
                if (!typeof(PopupSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = PopupSmartPartInfo.ConvertTo<PopupSmartPartInfo>(smartPartInfo);
                }
                
                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion

        #region PopupWorkspace Methods

        /// <summary>
        /// Set the smartpart properties, such as the container bgcolor and smartpart's forecolor.
        /// </summary>
        /// <param name="smartpart">It is a control that acts as a view</param>
        /// <param name="PopupSmartPartInfo">The popup smart part info.</param>
        private void SetSmartPartBehaviour(Control smartpart, PopupSmartPartInfo PopupSmartPartInfo)
        {
            this.CabSmartInfoDefault = (PopupSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<PopupSmartPartInfo>(this.CabSmartInfoDefault, PopupSmartPartInfo);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = PopupSmartPartInfo;

            this.BackColor = this.CabSmartInfo.BGColor;
            this.ForeColor = this.CabSmartInfo.FGColor;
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

        private void ThrowIfNotInContainer(Control spcontrol)
        {
            if (!parts.ContainsValue(spcontrol))
            {
                throw new ArgumentException("SmartPart does not exist in the container, make sure it has been shown before closing/hiding it");
            }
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
                if (index != -1 && index != this.Controls.IndexOf(smartPart))
                    _composer.Activate(this.Controls[index]);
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

        #endregion
    }
}
