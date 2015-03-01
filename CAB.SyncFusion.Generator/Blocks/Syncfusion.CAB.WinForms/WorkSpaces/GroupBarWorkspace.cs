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
using System.Text;
using System.Collections.ObjectModel;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using Microsoft.Practices.CompositeUI.Services;
using Syncfusion.Windows.Forms;
using Syncfusion.CAB.WinForms.SmartPartInfos;
using Syncfusion.Windows.Forms.Tools;

namespace Syncfusion.CAB.WinForms.WorkSpaces
{
    /// <summary>
    /// GroupBar styled workspace inherits from IComposableWorkspace interface and GroupBar control.
    /// </summary>
    [ToolboxBitmap(typeof(GroupBarWorkspace), "ToolboxIcons.GroupBarWorkspace.bmp")]
    public partial class GroupBarWorkspace : 
        GroupBar,
        IComposableWorkspace<Control, GroupBarSmartPartInfo>,
        ISyncWorkspaceExtender
    {
        #region Fields, Properties, and Constructor

        private Dictionary<String, GroupBarItem> groupBarItems = new Dictionary<String, GroupBarItem>();
        private WorkspaceComposer<Control, GroupBarSmartPartInfo> _composer;
        private bool populateGroupBarViews = false;
        private bool m_bNeedApplySmartInfo = false;
        private bool m_bActivatingSmartPart = false;
        private bool m_bActivatingItem = false;
        private GroupBarSmartPartInfo CabSmartInfo = new GroupBarSmartPartInfo();
        private GroupBarSmartPartInfo CabSmartInfoDefault = new GroupBarSmartPartInfo();
        private WorkItem m_WorkItem;

        /// <summary>
        /// Initializes a new instance of the <see cref="GroupBarWorkspace"/> class.
        /// </summary>
        public GroupBarWorkspace()
        {
            _composer = new WorkspaceComposer<Control, GroupBarSmartPartInfo>(this);
            this.Name = "GroupBarWorkspace";
            InitializeComponent();
            this.Anchor = AnchorStyles.Top | AnchorStyles.Right | AnchorStyles.Left | AnchorStyles.Bottom;
            this.BorderStyle = BorderStyle.FixedSingle;
            this.StackedMode = false;
            this.ShowChevron = false;
            this.Dock = DockStyle.None;
            this.CabSmartInfoDefault.Font = this.Font;
            this.CabSmartInfoDefault.HeaderFont = this.HeaderFont;
            this.Padding = new Padding(7);

            this.GroupBarItemSelected += new EventHandler(GroupBarWorkspace_GroupBarItemSelected);
        }

        void GroupBarWorkspace_GroupBarItemSelected(object sender, EventArgs e)
        {
            OnSmartPartActivated(new WorkspaceEventArgs(GetControlFromGroupBarItem(this.GroupBarItems[this.SelectedItem])));
        }
 
        /// <summary>
        /// Sets the work item.
        /// </summary>
        /// <value>The work item.</value>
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

        #region GroupBarWorkspaceMethods

        /// <summary>
        /// Populates the groupbar workspace with groupbar items.
        /// </summary>
        private void PopulateGroupBarItem()
        {
            int count;
            if (!populateGroupBarViews)
            {
                if (this.Controls.Count > 0 && this.Controls.Count != this.groupBarItems.Count)
                {
                    foreach (Control item in this.Controls)
                    {
                        for (count = 0; count < this.GroupBarItems.Count; count++)
                        {
                            if (this.GroupBarItems[count].Client == item && !(this.groupBarItems.ContainsKey(item.Name)))
                            {
                                groupBarItems.Add(item.Name, this.GroupBarItems[count]);
                                this.Show(item, this.CabSmartInfo);
                            }
                        }
                    }
                }

                if (this.Controls.Count == this.groupBarItems.Count)
                    populateGroupBarViews = true;
            }
        }

        /// <summary>
        /// Controls the disposed.
        /// </summary>
        /// <param name="sender">The sender.</param>
        /// <param name="e">The <see cref="System.EventArgs"/> instance containing the event data.</param>
        private void ControlDisposed(object sender, EventArgs e)
        {
            Control control = sender as Control;
            if (control != null && this.groupBarItems.ContainsKey(control.Name))
            {
                _composer.ForceClose(control);
            }
        }

        /// <summary>
        /// Creates the group bar item.
        /// </summary>
        /// <param name="smartpart">The smartpart.</param>
        /// <returns></returns>
        private GroupBarItem CreateGroupBarItem(Control smartpart)
        {
            GroupBarItem gbItem = new GroupBarItem();
            Control current = smartpart;
            int count;

            if (smartpart != null && this.Controls.Contains(smartpart))
            {
                for (count = 0; count < this.GroupBarItems.Count; count++)
                {
                    if (this.GroupBarItems[count].Client == smartpart)
                        gbItem = this.GroupBarItems[count];
                }
                return gbItem;
            }
            else
            {
                gbItem.Client = smartpart;

                this.GroupBarItems.Add(gbItem);
                this.groupBarItems.Add(smartpart.Name, gbItem);
                return gbItem;
            }
        }

        /// <summary>
        /// Hooks up the controls added at design-time.
        /// </summary>
        protected override void OnCreateControl()
        {
            base.OnCreateControl();
            PopulateGroupBarItem();
        }

        /// <summary>
        /// Finds the group bar item.
        /// </summary>
        /// <param name="smartpart">The smartpart.</param>
        /// <returns></returns>
        private GroupBarItem FindGroupBarItem(Control smartpart)
        {
            GroupBarItem gbItem = null;
            for (int count = 0; count < this.GroupBarItems.Count; count++)
            {
                if (this.GroupBarItems[count].Client == smartpart)
                    return this.GroupBarItems[count];
            }
            return gbItem;
        }

        /// <summary>
        /// Gets the index for group bar item.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <returns></returns>
        private int GetIndexForGroupBarItem(Control smartPart)
        {
            int i = -1;
            for (int count = 0; count < this.GroupBarItems.Count; count++)
            {
                if (this.GroupBarItems[count].Client == smartPart)
                {
                    i = count;
                    break;
                }
            }
            return i;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="index"></param>
        /// <param name="up">If True - moving to the beggining of the collection, 
        /// else - to it's end.</param>
        /// <returns></returns>
        private int GetNextVisibleGroupBarItem(int index, bool up)
        {
            int itemIndex = -1;
            int count = 0;

            if (up)
            {
                itemIndex = index - 1;
                
                while (index != itemIndex && count != this.GroupBarItems.Count)
                {
                    if (itemIndex < 0)
                        itemIndex = this.GroupBarItems.Count - 1;

                    if (this.GroupBarItems[itemIndex].Visible)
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

                while (index != itemIndex && count != this.GroupBarItems.Count)
                {
                    if (itemIndex > (this.GroupBarItems.Count - 1))
                        itemIndex = 0;

                    if (this.GroupBarItems[itemIndex].Visible)
                    {
                        break;
                    }

                    itemIndex++;
                    count++;
                }
            }

            if(count == this.GroupBarItems.Count)
            {
                itemIndex = -1;
            }

            return itemIndex;
        }

        /// <summary>
        /// Gets the control from group bar item.
        /// </summary>
        /// <param name="gbItem">The gb item.</param>
        /// <returns></returns>
        private Control GetControlFromGroupBarItem(GroupBarItem gbItem)
        {
            if (gbItem != null && gbItem.Client != null)
            {
                return gbItem.Client as Control;
            }
            return null;
        }

        /// <summary>
        /// Gets the smart part.
        /// </summary>
        /// <param name="smartPart">The smart part.</param>
        /// <returns></returns>
        private Control GetSmartPart(object smartPart)
        {
            Control sp = smartPart as Control;
            if (sp == null) throw new ArgumentException("SmartPart was not a Control");
            return sp;
        }

        /// <summary>
        /// Sets the smart part behaviour.
        /// </summary>
        /// <param name="smartpart">The smartpart.</param>
        /// <param name="groupBarSmartPartInfo">The smart info.</param>
        private void SetSmartPartBehaviour(Control smartpart, GroupBarSmartPartInfo groupBarSmartPartInfo)
        {
            GroupBarItem gbItem = new GroupBarItem();
            gbItem = FindGroupBarItem(smartpart);
            if (gbItem != null)
            {
                this.CabSmartInfoDefault = (GroupBarSmartPartInfo)WorkspaceHelper.ApplyNonDefaultSmartPartInfo<GroupBarSmartPartInfo>(this.CabSmartInfoDefault, groupBarSmartPartInfo);

                if (m_bNeedApplySmartInfo)
                    this.CabSmartInfo = this.CabSmartInfoDefault;
                else
                    this.CabSmartInfo = groupBarSmartPartInfo;

                if (!m_bActivatingSmartPart)
                {
                    int val = 0;
                    if (this.CabSmartInfo.BarDisplayText == "" && this.CabSmartInfo.Title == "")
                    {
                        for (int groupBarItem = this.GroupBarItems.Count - 1; groupBarItem > -1; groupBarItem--)
                        {
                            string split = this.GroupBarItems[groupBarItem].Text;

                            if (split.Length >= 12 && split.Substring(0, 12) == "GroupBarItem")
                            {
                                string t = split.Substring(12, split.Length - 12);
                                val = int.Parse(t);
                                val++;
                                break;
                            }
                        }

                        gbItem.Text = "GroupBarItem" + val.ToString();
                    }
                    else if (this.CabSmartInfo.Title != "")
                    {
                        gbItem.Text = this.CabSmartInfo.Title;
                    }
                    else if (this.CabSmartInfo.BarDisplayText != "")
                    {
                        gbItem.Text = this.CabSmartInfo.BarDisplayText;
                    }
                }

                if (this.CabSmartInfo.StackModeWithChevron)
                {
                    this.StackedMode = true;
                    this.ShowChevron = true;
                }
                else
                    this.ShowChevron = false;

                this.BarHighlight = this.CabSmartInfo.BarHighLighting;

                if (!this.CabSmartInfo.TopBorderColor.IsEmpty ||
                    !this.CabSmartInfo.BottomBorderColor.IsEmpty ||
                    !this.CabSmartInfo.LeftBorderColor.IsEmpty ||
                    !this.CabSmartInfo.RightBorderColor.IsEmpty)
                {
                    this.DrawClientBorder = true;
                    BorderColors color = new BorderColors();
                    color.Top = this.CabSmartInfo.TopBorderColor;
                    color.Left = this.CabSmartInfo.LeftBorderColor;
                    color.Right = this.CabSmartInfo.RightBorderColor;
                    color.Bottom = this.CabSmartInfo.BottomBorderColor;
                    
                    gbItem.ClientBorderColors = color;
                }

                if (this.CabSmartInfo.BarIcon != null)
                {
                    gbItem.Icon = this.CabSmartInfo.BarIcon;
                }

                if (this.CabSmartInfo.NavigationPaneIcon != null)
                {
                    this.StackedMode = true;
                    gbItem.NavigationPaneIcon = this.CabSmartInfo.NavigationPaneIcon;
                }

                this.GroupBarItemHeight = this.CabSmartInfo.GroupBarItemHeight;
                this.StackedMode = this.CabSmartInfo.StackMode;
                this.VisualStyle = this.CabSmartInfo.VisualStyle;
                this.Office2007Theme = this.CabSmartInfo.Office2007Theme;
                this.HeaderHeight = this.CabSmartInfo.HeaderHeight;
                this.HeaderBackColor = this.CabSmartInfo.HeaderBackColor;
                this.HeaderForeColor = this.CabSmartInfo.HeaderForeColor;
                gbItem.Padding = this.CabSmartInfo.Padding;

                if (this.CabSmartInfo.Font != null)
                {
                    this.Font = this.CabSmartInfo.Font;
                }
                else
                {
                    this.Font = this.CabSmartInfoDefault.Font;
                }

                if (this.CabSmartInfo.HeaderFont != null)
                {
                    this.HeaderFont = this.CabSmartInfo.HeaderFont;
                }
                else
                {
                    this.HeaderFont = this.CabSmartInfoDefault.HeaderFont;
                }
            }
        }

        /// <summary>
        /// Throws an excpetion if the specified smartpart not in container.
        /// </summary>
        /// <param name="spcontrol">The spcontrol.</param>
        private void ThrowIfNotInContainer(Control spcontrol)
        {
            if (!groupBarItems.ContainsKey(spcontrol.Name))
            {
                throw new ArgumentException("SmartPart does not exist in the container, make sure it has been shown before closing/hiding it");
            }
        }

        /// <summary>
        /// Gets / sets an integer that represents the index of the current selected <see cref="GroupBarItem"/>.
        /// </summary>
        /// <value>An integer value that specifies the zero-based index of the GroupBarItem.</value>
        [
        Description("The zero based index of the current selected GroupBarItem."),
        Category("Behavior"),
        DefaultValue(-1)
        ]
        public new int SelectedItem
        {
            get { return base.SelectedItem; }
            set
            {
                if(base.SelectedItem != value)
                {
                    base.SelectedItem = value;

                    if(!m_bActivatingItem)
                    {
                        this.Activate(this.GetControlFromGroupBarItem(this.GroupBarItems[value]));
                    }
                }
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="index">Index of the current GroupBarItem.</param>
        /// <param name="up">Indicates whether move to the top of the GroupBarItemCollection</param>
        private void ActivateNextVisibleItem(int index, bool up)
        {
            index = this.GetNextVisibleGroupBarItem(index, true);
            if (index != -1)
            {
                Control nextSmartPart = this.GetControlFromGroupBarItem(this.GroupBarItems[index]);
                if (nextSmartPart != null)
                {
                    this.Activate(nextSmartPart);
                }
            }
        }

        #endregion

        #region Protected virtual implementations

        /// <summary>
        /// Raises the <see cref="E:SmartPartActivated"/> event.
        /// </summary>
        /// <param name="e">The <see cref="Microsoft.Practices.CompositeUI.SmartParts.WorkspaceEventArgs"/> instance containing the event data.</param>
        protected virtual void OnSmartPartActivated(WorkspaceEventArgs e)
        {
            if (SmartPartActivated != null)
            {
                SmartPartActivated(this, e);
            }
        }

        /// <summary>
        /// Raises the <see cref="SmartPartClosing"/> event.
        /// </summary>
        protected virtual void OnSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            if (SmartPartClosing != null)
            {
                SmartPartClosing(this, e);
            }
        }

        #endregion

        #region IComposableWorkspace<Control, GroupBarSmartPartInfo> Members

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.OnActivate"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.OnActivate(Control smartPart)
        {
            this.GroupBarItemSelected -= GroupBarWorkspace_GroupBarItemSelected;

            GroupBarItem gbItem = this.groupBarItems[smartPart.Name];
            for (int count = 0; count < this.GroupBarItems.Count; count++)
            {
                if (gbItem == this.GroupBarItems[count])
                {
                    gbItem.Visible = true;

                    m_bActivatingItem = true;
                    this.SelectedItem = count;
                    m_bActivatingItem = false;

                    break;
                }
            }

            this.GroupBarItemSelected += GroupBarWorkspace_GroupBarItemSelected;
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.OnApplySmartPartInfo"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.OnApplySmartPartInfo(Control smartPart, GroupBarSmartPartInfo groupBarSmartPartInfo)
        {
            if (this.Controls.Contains(smartPart) && this.groupBarItems.ContainsKey(smartPart.Name))
            {
                SetSmartPartBehaviour(smartPart, groupBarSmartPartInfo);

                if (this.CabSmartInfo.ActiveGroupBarItem)
                    Activate(smartPart);
            }
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.OnShow"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.OnShow(Control smartPart, GroupBarSmartPartInfo groupBarSmartPartInfo)
        {
            this.GroupBarItemSelected -= GroupBarWorkspace_GroupBarItemSelected;

            PopulateGroupBarItem();
            GroupBarItem barItem = CreateGroupBarItem(smartPart);
            SetSmartPartBehaviour(smartPart, groupBarSmartPartInfo);
            if (this.CabSmartInfo.ActiveGroupBarItem)
            {
                Activate(smartPart);
            }

            this.GroupBarItemSelected -= GroupBarWorkspace_GroupBarItemSelected;
            smartPart.Disposed += ControlDisposed;
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.OnHide"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.OnHide(Control smartPart)
        {
            try
            {
                if (this.Controls.Contains(smartPart))
                {
                    int key = GetIndexForGroupBarItem(smartPart);
                    this.GroupBarItems[key].Visible = false;
                    this.Controls[smartPart.Name].Hide();

                    if (this.CabSmartInfo.ActiveGroupBarItem)
                    {
                        this.ActivateNextVisibleItem(key, true);
                    }
                }
            }
            catch (Exception e)
            {
                MessageBox.Show(e.Message);
            }
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.OnClose"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.OnClose(Control smartPart)
        {
            try
            {
                ThrowIfNotInContainer(smartPart);
                foreach (GroupBarItem g in this.GroupBarItems)
                {
                    if (smartPart == g.Client && groupBarItems.ContainsKey(smartPart.Name))
                    {
                        this.GroupBarItemSelected -= GroupBarWorkspace_GroupBarItemSelected;
                        groupBarItems.Remove(smartPart.Name);
                        g.Client = null;
                        int key = this.GroupBarItems.IndexOf(g);
                        this.GroupBarItems.Remove(g);
                        this.GroupBarItemSelected += GroupBarWorkspace_GroupBarItemSelected;

                        if (this.CabSmartInfo.ActiveGroupBarItem)
                        {
                            this.ActivateNextVisibleItem(key, true);
                        }

                        break;
                    }
                }
                smartPart.Disposed -= ControlDisposed;
            }
            catch (Exception e)
            {
                MessageBox.Show(e.Message, "Warning", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.RaiseSmartPartActivated"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.RaiseSmartPartActivated(WorkspaceEventArgs e)
        {
            OnSmartPartActivated(e);
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.RaiseSmartPartClosing"/> for more information.
        /// </summary>
        void IComposableWorkspace<Control, GroupBarSmartPartInfo>.RaiseSmartPartClosing(WorkspaceCancelEventArgs e)
        {
            OnSmartPartClosing(e);
        }

        /// <summary>
        /// See <see cref="IComposableWorkspace{TSmartPart, TSmartPartInfo}.ConvertFrom"/> for more information.
        /// </summary>
        GroupBarSmartPartInfo IComposableWorkspace<Control, GroupBarSmartPartInfo>.ConvertFrom(ISmartPartInfo source)
        {
            return GroupBarSmartPartInfo.ConvertTo<GroupBarSmartPartInfo>(source);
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
        public void ApplySmartPartInfo(object smartPart, ISmartPartInfo SmartPartInfo)
        {
            _composer.ApplySmartPartInfo(smartPart, SmartPartInfo);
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
                smartPartInfo = m_WorkItem.GetSmartPartInfo<GroupBarSmartPartInfo>(smartPart);
                if ((smartPartInfo == null) && (provider != null))
                {
                    smartPartInfo = provider.GetSmartPartInfo(typeof(GroupBarSmartPartInfo));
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
                smartPartInfo = provider.GetSmartPartInfo(typeof(GroupBarSmartPartInfo));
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
        /// <param name="SmartPartInfo">The popup smart part info.</param>
        public void Show(object smartPart, ISmartPartInfo SmartPartInfo)
        {
            if (this.SmartParts.Contains(smartPart))
            {
                m_bActivatingSmartPart = true;
            }

            _composer.Show(smartPart, SmartPartInfo);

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
        /// A snapshot of the smart parts currently contained in the workspace.
        /// </summary>
        /// <value></value>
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
                if (!typeof(GroupBarSmartPartInfo).IsAssignableFrom(smartPartInfo.GetType()))
                {
                    smartPartInfo = GroupBarSmartPartInfo.ConvertTo<GroupBarSmartPartInfo>(smartPartInfo);
                }
                
                this.Show(smartPart, smartPartInfo);
            }
        }

        #endregion
    }
}
