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
using System.ComponentModel;
using System.Drawing;
using System.Windows.Forms;
using System.Collections.ObjectModel;
using System.Runtime.InteropServices;

using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;

using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using System.Collections;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
    /// <summary>
    /// Represents panel derived control for showing controls in splash.
    /// </summary>
	[ToolboxBitmap(typeof(SplashPanelWorkspace), "ToolboxIcons.SplashPanelWorkspace.bmp")]
    public class SplashPanelWorkspace : 
        Panel, 
        IComposableWorkspace<Control, SplashPanelSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields
        
        private bool m_bActivatingSmartPart = false;
        private bool m_bNeedApplySmartInfo = false;
        private SplashPanelSmartPartInfo CabSmartInfo = new SplashPanelSmartPartInfo();
        private SplashPanelSmartPartInfo CabSmartInfoDefault = new SplashPanelSmartPartInfo();
        private Dictionary<String, SplashPanel> controls = new Dictionary<string, SplashPanel>();
        private WorkspaceComposer<Control, SplashPanelSmartPartInfo> composer;
        private WorkItem m_WorkItem;

        #endregion

        #region Constructor
        /// <summary>
        /// Initializes a new instance of the <see cref="SplashPanelWorkspace"/> class.
        /// </summary>
        public SplashPanelWorkspace()
        {
            composer = new WorkspaceComposer<Control, SplashPanelSmartPartInfo>(this);
            this.CabSmartInfoDefault.DesktopAlignment = SplashAlignment.Center;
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

        #region Private
        /// <summary>
		/// EventHandler for disposing the control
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
        /// Activates the TopMost Control if it doesn't equal to smartPart.
        /// </summary>
        private void ActivateTopmost(Control smartPart)
        {
            IEnumerator enumerator = this.controls.Keys.GetEnumerator();
            while (enumerator.MoveNext())
            {
                string name = enumerator.Current as string;
                if (name != smartPart.Name)
                {
                    SplashPanel sp = this.controls[name];
                    if(sp != null && !sp.IsDisposed && sp.Controls.Count > 0)
                        Activate(sp.Controls[0]);
                }
            }
        }

        /// <summary>
        /// Gets the SplashPanel object for the corresponding smartpart.
        /// </summary>
        /// <param name="smartPart">Control</param>
        /// <returns>SplashPanel</returns>
        public SplashPanel GetSplashPanelFromSmartPart(Control smartPart)
        {
            SplashPanel sp = null;
            if (this.controls.ContainsKey(smartPart.Name))
            {
                sp = this.controls[smartPart.Name];
            }
            return sp;
        }

        /// <summary>
        /// Gets SplashPanels, which were shown.
        /// </summary>
        /// <returns></returns>
        public SplashPanel[] GetSplashPanels()
        {
            int i = 0;
            SplashPanel[] array = new SplashPanel[this.controls.Count];

            foreach( KeyValuePair<string, SplashPanel> pair in this.controls)
            {
                array[i] = pair.Value;
                i++;
            }

            return array;
        }

        private const int GWL_EXSTYLE = -20; //0xFFFFFFEC
        private const int WS_EX_TRANSPARENT = 32; //0x00000020;
        [DllImport("user32.dll", CharSet = CharSet.Auto, CallingConvention = CallingConvention.Winapi)]
        private static extern int GetWindowLong(IntPtr hWnd, int nIndex);

        /// <summary>
        /// Creates a new SplashPanel for the Control and adds up in its internal collection list
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        /// <returns></returns>
        private SplashPanel SetSplashPanel(Control smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            SplashPanel sp = new SplashPanel();
            
            int stylesEx = GetWindowLong(smartPart.Handle, GWL_EXSTYLE);
            if((stylesEx & WS_EX_TRANSPARENT) > 0)
                smartPart.BackColor = Color.Transparent;
            
            sp.Controls.Add(smartPart);
            smartPart.Dock = DockStyle.Fill;
            SetSplashPanelProperties(sp, smartPartInfo);

            return sp;
        }

        private void SplashDisplayed(object sender, EventArgs e)
        {
            SplashPanel sp = sender as SplashPanel;
            if(sp != null && sp.Controls.Count > 0)
            {
                Activate(sp.Controls[0]);
            }
        }

        /// <summary>
        /// Sets the SplashPanelProperties for the smartpart
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        private void SetSplashPanelProperties(SplashPanel smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            this.CabSmartInfoDefault = (SplashPanelSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<SplashPanelSmartPartInfo>(this.CabSmartInfoDefault, smartPartInfo);

            if (m_bNeedApplySmartInfo)
                this.CabSmartInfo = this.CabSmartInfoDefault;
            else
                this.CabSmartInfo = smartPartInfo;

            smartPart.Text = !m_bActivatingSmartPart ?  this.CabSmartInfo.Title : smartPart.Text;
            smartPart.BackgroundColor = this.CabSmartInfo.BackgroundColor;
            smartPart.ShowAnimation = this.CabSmartInfo.ShowAnimantion;
            smartPart.ShowInTaskbar = this.CabSmartInfo.ShowInTaskBar;
            smartPart.TimerInterval = this.CabSmartInfo.TimerInterval;
            smartPart.AnimationSpeed = this.CabSmartInfo.AnimationSpeed;
            smartPart.SlideStyle = this.CabSmartInfo.SlideStyle;
            smartPart.ShowAsTopMost = true;
            smartPart.SuspendAutoCloseWhenMouseOver = false;

            if (this.CabSmartInfo.DesktopAlignment.HasValue)
            {
                smartPart.DesktopAlignment = this.CabSmartInfo.DesktopAlignment.Value;
            }
            else
            {
                smartPart.DesktopAlignment = this.CabSmartInfoDefault.DesktopAlignment.Value;
            }
        }
 
	    #endregion

        #region Protected Members
        /// <summary>
        /// Activates the corresponding SplashPanel for the given control
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnActivate(Control smartPart)
        {
            SplashPanel sp = GetSplashPanelFromSmartPart(smartPart);
            if (sp != null)
            {
                sp.SplashDisplayed -= new EventHandler(SplashDisplayed);

                sp.BringToFront();
                sp.ShowSplash();

                sp.SplashDisplayed += new EventHandler(SplashDisplayed);
            }
        }

        /// <summary>
        /// Applies the SmartPartInfo to the corresponding control
        /// </summary>
        /// <param name="smartPart"></param>
        /// <param name="smartPartInfo"></param>
        protected virtual void OnApplySmartPartInfo(Control smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            SplashPanel sp = GetSplashPanelFromSmartPart(smartPart);
            if (sp != null)
            {
                SetSplashPanelProperties(sp, smartPartInfo);
            }
        }

        /// <summary>
        /// Closes the correponding SplashPanel
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnClose(Control smartPart)
        {
            SplashPanel sp = GetSplashPanelFromSmartPart(smartPart);
            if (sp != null)
            {
                this.Controls.Remove(sp);
                this.controls.Remove(smartPart.Name);
                smartPart.Disposed -= ControlDisposed;
                sp.SplashDisplayed -= new EventHandler(SplashDisplayed);
                ActivateTopmost(smartPart);
            }
        }

        /// <summary>
        /// Hides the corresponding smartpart and shows the topmost control present in the list
        /// </summary>
        /// <param name="smartPart"></param>
        protected virtual void OnHide(Control smartPart)
        {
            SplashPanel sp = GetSplashPanelFromSmartPart(smartPart);
            if (sp != null)
            {
                sp.HideSplash();
                ActivateTopmost(smartPart);
            }
        }

        /// <summary>
        /// Shows the smartpart after applying the smartpartinfo, if the smartpart is already present use the Activate method to show it.
        /// </summary>
        /// <param name="smartPart">smartPart</param>
        /// <param name="smartPartInfo">smartPartInfo</param>
        protected virtual void OnShow(Control smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            if (!this.controls.ContainsKey(smartPart.Name))
            {
                SplashPanel sp = SetSplashPanel(smartPart, smartPartInfo);
                sp.Size = this.Size;
                this.Controls.Add(sp);
                sp.BringToFront();

                if (this.CabSmartInfo.IsModal)
                {
                    sp.ShowSplash(new Point(), this.Parent as Form, this.CabSmartInfo.IsModal);
                }
                else
                {
                    if (this.CabSmartInfo.DesktopAlignment != SplashAlignment.Custom)
                    {
                        sp.ShowSplash();
                    }
                    else
                    {
                        sp.ShowSplash(this.CabSmartInfo.CustomPoint, this.Parent as Form, this.CabSmartInfo.IsModal);
                    }
                }

                sp.SplashDisplayed += new EventHandler(SplashDisplayed);
                smartPart.Disposed += new EventHandler(ControlDisposed);
                this.controls.Add(smartPart.Name, sp);
            }
            
            Activate(smartPart);
        }

        /// <summary>
        /// Raises the SmartPartClosing eventhandler
        /// </summary>
        /// <param name="e"></param>
        protected void OnSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            if (SmartPartClosing != null)
            {
                SmartPartClosing(this, e);
            }
        }

        /// <summary>
        /// Raises the SmartPartActivated eventhandler
        /// </summary>
        /// <param name="e"></param>
        protected void OnSmartPartActivated(WorkspaceEventArgs e)
        {
            if (SmartPartActivated != null)
            {
                SmartPartActivated(this, e);
            }
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing)
            {
                IEnumerator enumerator = this.controls.Keys.GetEnumerator();
                while (enumerator.MoveNext())
                {
                    string name = enumerator.Current as string;
                    SplashPanel sp = this.controls[name];
                    sp.SplashDisplayed -= new EventHandler(SplashDisplayed);
                    sp.Controls[0].Disposed -= ControlDisposed;
                    sp.Dispose();                    
                }
                
                this.controls.Clear();
            }

            base.Dispose(disposing);
        }
        
        #endregion

        #region IComposableWorkspace<Control,SplashPanelSmartPartInfo> Members

        SplashPanelSmartPartInfo IComposableWorkspace<Control, SplashPanelSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return SplashPanelSmartPartInfo.ConvertTo<SplashPanelSmartPartInfo>(source);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.OnActivate(Control smartPart)
        {
            OnActivate(smartPart);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            OnApplySmartPartInfo(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.OnClose(Control smartPart)
        {
            OnClose(smartPart);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.OnHide(Control smartPart)
        {
            OnHide(smartPart);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.OnShow(Control smartPart, SplashPanelSmartPartInfo smartPartInfo)
        {
            OnShow(smartPart, smartPartInfo);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            OnSmartPartActivated(e);
        }

        void IComposableWorkspace<Control, SplashPanelSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<SplashPanelSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(SplashPanelSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(SplashPanelSmartPartInfo));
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
                if (!typeof(SplashPanelSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = SplashPanelSmartPartInfo.ConvertTo<SplashPanelSmartPartInfo>(smartPartInfo);
                }
                                
                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}
