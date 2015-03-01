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

using Microsoft.Practices.CompositeUI.SmartParts;

using Syncfusion.Windows.Forms.Tools;
using System.ComponentModel;
using Syncfusion.Windows.Forms;

namespace Syncfusion.CAB.WinForms.SmartPartInfos
{
    /// <summary>
    /// Provides smart part  information for an Dockable WorkSpace.
    /// </summary>
    public class DockingSmartPartInfo : SmartPartInfo
    {
        #region Private Members
        private DockLabelAlignmentStyle _labelAlignment = DockLabelAlignmentStyle.Default;
        private DockingStyle _dockStyle = DockingStyle.Left;
        private DockTabAlignmentStyle dockTabAlignmentStyle = DockTabAlignmentStyle.Bottom;
        private int height;
        private int width;
        private string parentName = null;
        private bool autoHideOnLoad = false;
        private int m_ImageIndex;
        private CaptionButtonInfo[] m_CaptionButtonInfo;
        private VisualStyle? m_VisualStyle;
        private Office2007Theme? m_Office2007Theme;
        private bool m_DragCancel;
        private bool m_FreezeResizing;
        private bool m_FloatOnLoad = false;
        private string _dockLabel;

        #endregion

        #region Constructors
        /// <summary>
        /// Initializes a new instance of the <see cref="DockingSmartPartInfo"/> class.
        /// </summary>
        public DockingSmartPartInfo()
            : base()
        {
        }

        /// <summary>
        /// Initializes a new instance of the <see cref="DockingSmartPartInfo"/> class.
        /// </summary>
        /// <param name="title">The title.</param>
        /// <param name="description">The description.</param>
        public DockingSmartPartInfo(string title, string description)
            : base(title, description)
        {
        }

        /// <summary>
        /// Initializes a new instance of the <see cref="DockingSmartPartInfo"/> class.
        /// </summary>
        /// <param name="title">The title.</param>
        /// <param name="description">The description.</param>
        /// <param name="dockLabelAlignment">The dock label alignment.</param>
        /// <param name="dockStyle">The dock style.</param>
        public DockingSmartPartInfo(string title, string description, DockLabelAlignmentStyle dockLabelAlignment, DockingStyle dockStyle)
            : this(title, description)
        {
            _labelAlignment = dockLabelAlignment;
            _dockStyle = dockStyle;
        }
        #endregion

        #region Properties
        /// <summary>
        /// Gets or sets the Dock label alignment.
        /// </summary>
        /// <value>The Dock label alignment.</value>
        [Category("Layout")]
        public DockLabelAlignmentStyle LabelAlignment
        {
            get { return _labelAlignment; }
            set { _labelAlignment = value; }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeLabelAlignment()
        {
            return _labelAlignment != DockLabelAlignmentStyle.Default;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetLabelAlignment()
        {
            _labelAlignment = DockLabelAlignmentStyle.Left;
        }

        /// <summary>
        /// Gets or sets the docking style of the docked window.
        /// </summary>
        /// <value>The docking style.</value>
        [Category("Layout")]
        public DockingStyle DockStyle
        {
            get { return _dockStyle; }
            set { _dockStyle = value; }
        }
        public string DockLabel
        {
            get
            {
                return _dockLabel;
            }
            set
            {
                _dockLabel = value;
            }
        }


        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeDockStyle()
        {
            return _dockStyle != DockingStyle.Left; 
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetDockStyle()
        {
            _dockStyle = DockingStyle.Left;
        }

        /// <summary>
        /// Gets or sets the dock tab alignment style, It accepts the DockTabAlignmentStyle enumerator values{Bottom,Top,Left and Right}.
        /// </summary>
        /// <value>The dock tab alignment style.</value>
        [Category("Layout")]
        public DockTabAlignmentStyle DockTabAlignmentStyle
        {
            get { return this.dockTabAlignmentStyle; }
            set { dockTabAlignmentStyle = value; }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeDockTabAlignmentStyle()
        {
            return dockTabAlignmentStyle != DockTabAlignmentStyle.Bottom;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetDockTabAlignmentStyle()
        {
            dockTabAlignmentStyle = DockTabAlignmentStyle.Bottom;
        }

        /// <summary>
        /// Gets/sets the name of the parent control to which the control should be docked. If this is not specified
        /// default HostControl of the DockingManager will be used.
        /// </summary>
        public string ParentName
        {
            get
            {
                return parentName;
            }
            set
            {
                parentName = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeParentName()
        {
            return parentName != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetParentName()
        {
            parentName = null;
        }

        /// <summary>
        /// Gets/sets whether the control should autohide on load.
        /// </summary>
        [Category("Layout")]
        public bool AutoHideOnLoad
        {
            get
            {
                return autoHideOnLoad;
            }
            set
            {
                autoHideOnLoad = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeAutoHideOnLoad()
        {
            return autoHideOnLoad != false; 
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetAutoHideOnLoad()
        {
            autoHideOnLoad = false;
        }

        /// <summary>
        /// Gets/sets the dock mode of the control to be floating
        /// </summary>
        [Category("Layout")]
        public bool FloatOnLoad
        {
            get
            {
                return m_FloatOnLoad;
            }
            set
            {
                m_FloatOnLoad = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeFloatOnLoad()
        {
            return m_FloatOnLoad != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetFloatOnLoad()
        {
            m_FloatOnLoad = false;
        }

        /// <summary>
        /// Gets/Sets the Height of the docking control
        /// </summary>
        [Category("Layout")]
        public int Height
        {
            get
            {
                return height;
            }
            set
            {
                height = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeHeight()
        {
            return height != 0;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetHeight()
        {
            height = 0;
        }

        /// <summary>
        /// Gets/Sets the Width of the docking control
        /// </summary>
        [Category("Layout")]
        public int Width
        {
            get
            {
                return width;
            }
            set
            {
                width = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeWidth()
        {
            return width != 0;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetWidth()
        {
            width = 0;
        }

        /// <summary>
        /// Gets/Sets the ImageIndex for the Docked Control
        /// </summary>
        public int ImageIndex
        {
            get 
            {
                return m_ImageIndex;
            }
            set
            {
                m_ImageIndex = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeImageIndex()
        {
            return m_ImageIndex != 0;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetImageIndex()
        {
            m_ImageIndex = 0;
        }

        /// <summary>
        /// Gets/Sets the Custom CaptionButton for the Docked Control
        /// </summary>
        public CaptionButtonInfo[] CaptionButtonInfo
        {
            get
            {
                return m_CaptionButtonInfo;
            }
            set
            {
                m_CaptionButtonInfo = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeCaptionButtonInfo()
        {
            return m_CaptionButtonInfo != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetCaptionButtonInfo()
        {
            m_CaptionButtonInfo = null;
        }

        /// <summary>
        /// Gets/Sets the VisualStyle for the Docked Controls
        /// </summary>
        [Category("Layout")]
        public VisualStyle? VisualStyle
        {
            get
            {
                return m_VisualStyle;
            }
            set
            {
                m_VisualStyle = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeVisualStyle()
        {
            return m_VisualStyle.HasValue;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetVisualStyle()
        {
            m_VisualStyle = null;
        }

        /// <summary>
        /// Gets/Sets the Office2007 ColorScheme for the Docked Controls
        /// </summary>
        [Category("Layout")]
        [DefaultValue(Office2007ColorScheme.Blue)]
        public Office2007Theme? Office2007Theme
        {
            get
            {
                return m_Office2007Theme;
            }
            set
            {
                m_Office2007Theme = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeOffice2007Theme()
        {
            return m_Office2007Theme.HasValue;
        }
        
        /// <summary>
        /// 
        /// </summary>
        protected void ResetOffice2007Theme()
        {
            m_Office2007Theme = null;
        }
        
        /// <summary>
        /// Gets/Sets the Office2007 ColorScheme for the Docked Controls
        /// </summary>
        [Category("Layout")]
        [DefaultValue(false)]
        public bool DragCancel
        {
            get
            {
                return m_DragCancel;
            }
            set
            {
                m_DragCancel = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeDragCancel()
        {
            return m_DragCancel != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetDragCancel()
        {
            m_DragCancel = false;
        }

        /// <summary>
        /// FreezeResize the Docked Controls.
        /// </summary>
        [Category("Layout")]
        [DefaultValue(false)]
        public bool FreezeResizing
        {
            get
            {
                return m_FreezeResizing;
            }
            set
            {
                m_FreezeResizing = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeFreezeResizing()
        {
            return m_FreezeResizing != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetFreezeResizing()
        {
            m_DragCancel = false;
        }

        private bool isMDIChild = false;
        /// <summary>
        /// Gets or sets a value indicating whether this instance is MDI child.
        /// </summary>
        /// <value>
        /// 	<c>true</c> if this instance is MDI child; otherwise, <c>false</c>.
        /// </value>
        public bool IsMDIChild
        {
            get { return isMDIChild; }
            set { isMDIChild = value; }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeIsMDIChild()
        {
            return isMDIChild != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetIsMDIChild()
        {
            isMDIChild = false;
        }

        #region ISmartPartInfo members

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeDescription()
        {
            return this.Description != string.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetDescription()
        {
            this.Description = string.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeTitle()
        {
            return this.Title != string.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetTitle()
        {
            this.Title = string.Empty;
        }

        #endregion

        #endregion
    }

  
    /// <summary>
    /// Defines the properties that are to be used in CaptionButtons
    /// </summary>
    public class CaptionButtonInfo
    {
        private bool m_UseCaptionButton;
        /// <summary>
        /// Gets a boolean value, "true" to add the CaptionButton, "false" to remove the CaptionButton
        /// </summary>
        public bool UseCaptionButton
        {
            get
            {
                return m_UseCaptionButton;
            }
        }

        protected bool ShouldSerializeUseCaptionButton()
        {
            return m_UseCaptionButton != false;
        }

        private CaptionButton m_CaptionButton;
        /// <summary>
        /// Gets the CaptionButtonObject which is to be added/deleted from the CaptionButtonCollection
        /// </summary>
        public CaptionButton CaptionButton
        {
            get
            {
                return m_CaptionButton;
            }
        }

        protected bool ShouldSerializeCaptionButton()
        {
            return m_CaptionButton != null;
        }

        /// <summary>
        /// Initializes a new instance of the <see cref="CaptionButtonInfo"/> class.
        /// </summary>
        /// <param name="useCaptionButton">if set to <c>true</c> [use caption button].</param>
        /// <param name="captionButton">The caption button.</param>
        public CaptionButtonInfo(bool useCaptionButton, CaptionButton captionButton)
        {
            this.m_UseCaptionButton = useCaptionButton;
            this.m_CaptionButton = captionButton;
        }
    }
}
