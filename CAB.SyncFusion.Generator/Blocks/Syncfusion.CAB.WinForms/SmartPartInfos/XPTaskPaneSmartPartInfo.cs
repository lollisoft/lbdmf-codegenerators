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
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Syncfusion.Windows.Forms;

namespace Syncfusion.CAB.WinForms.SmartPartInfos
{
    /// <summary>
    /// Specifies the position of the tab page on a <see cref="XPTaskPaneWorkspace"/>.
    /// </summary>
    public enum TaskPagePosition
    {
        /// <summary>
        /// Place tab page at beginning.
        /// </summary>
        Beginning,
        /// <summary>
        /// Place tab page at end.
        /// </summary>
        End
    }

    /// <summary>
    /// A <see cref=" SmartPartInfo"/> that describes how a specific smartpartinfo will be shown.
    /// </summary>
    public class XPTaskPaneSmartPartInfo : SmartPartInfo
    {
        private TaskPagePosition m_Position = TaskPagePosition.End;
        private VisualStyle? m_VisualStyle;
        private Office2007Theme? m_office2007Theme;

        #region Constructor

        /// <summary>
        /// Initializes the XPTaskPaneSmartPartInfo class
        /// </summary>
        public XPTaskPaneSmartPartInfo()
        {
        }

        /// <summary>
        /// Initializes the XPTaskPaneSmartPartInfo class and sets the Title property
        /// </summary>
        /// <param name="title"></param>
        public XPTaskPaneSmartPartInfo(String title)
        {
            this.Title = title;
        }

        #endregion

        /// <summary>
        /// Specifies the position of the tab page.
        /// </summary>
        [Category("Position")]
        [DefaultValue(TaskPagePosition.End)]
        public TaskPagePosition TaskPagePosition
        {
            get
            {
                return m_Position;
            }
            set
            {
                m_Position = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeTaskPagePosition()
        {
            return m_Position != TaskPagePosition.End;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetFGColor()
        {
            m_Position = TaskPagePosition.End;
        }

        // <summary>
        /// Gets or sets the container visual style.
        /// </summary>
        [Category("Appearance")]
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
        /// Gets/Sets the Office2007theme for the workspace.
        /// </summary>
        [Category("Appearance")]
        public Office2007Theme? Office2007ColorScheme
        {
            get
            {
                return m_office2007Theme;
            }
            set
            {
                m_office2007Theme = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeOffice2007ColorScheme()
        {
            return m_office2007Theme.HasValue;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetOffice2007ColorScheme()
        {
            m_office2007Theme = null;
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
    }
}
