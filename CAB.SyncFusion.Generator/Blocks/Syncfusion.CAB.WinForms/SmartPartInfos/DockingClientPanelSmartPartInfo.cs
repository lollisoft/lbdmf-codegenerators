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
using System.ComponentModel;
using System.Drawing;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;

namespace Syncfusion.CAB.WinForms.SmartPartInfos
{
    /// <summary>
    /// A <see cref=" SmartPartInfo"/> that describes how a specific smartpartinfo will be shown.
    /// </summary>
    public class DockingClientPanelSmartPartInfo : SmartPartInfo
    {
        /// <summary>
        /// Initializes a new instace of DockingClientPanelSmartPartInfo class.
        /// </summary>
        public DockingClientPanelSmartPartInfo()
        {
        }

        #region Fields, Properties

        private Color m_bgColorFlag = Color.Empty;
        private Color m_fgColorFlag = Color.Empty;

        /// <summary>
        /// Gets or sets background Color.
        /// </summary>
        public Color BGColor
        {
            get
            {
                return m_bgColorFlag;
            }
            set
            {
                m_bgColorFlag = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBGColor()
        {
            return m_bgColorFlag != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBGColor()
        {
            m_bgColorFlag = Color.Empty;
        }

        /// <summary>
        /// Gets or sets foreground Color.
        /// </summary>
        public Color FGColor
        {
            get
            {
                return m_fgColorFlag;
            }
            set
            {
                m_fgColorFlag = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeFGColor()
        {
            return m_fgColorFlag != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetFGColor()
        {
            m_fgColorFlag = Color.Empty;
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
}
