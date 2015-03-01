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
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.ObjectBuilder;
using Microsoft.Practices.CompositeUI.Services;
using Syncfusion.Windows.Forms;
using System.ComponentModel;
using System.Windows.Forms;

namespace Syncfusion.CAB.WinForms.SmartPartInfos
{
    /// <summary>
    /// Custom smartpart information for GroupBarWorkspace.
    /// </summary>
    public class GroupBarSmartPartInfo : SmartPartInfo
    {
        #region Private Members

        private bool m_bActiveGroupBarItem = false;
        private bool m_bBarHighlight = true;
        private Icon m_barIcon = null;
        private string m_barText = "";
        private bool m_bShowStack = false;
        private bool m_bShowStackChevron = false;
        private Font m_Font;
        private Icon m_navigationPaneIcon = null;
        private Color m_topBorderColor = new Color();
        private Color m_bottomBorderColor = new Color();
        private Color m_leftBorderColor = new Color();
        private Color m_rightBorderColor = new Color();
        private VisualStyle m_style = Syncfusion.Windows.Forms.VisualStyle.Default;
        private Office2007Theme m_Office2007Theme = Syncfusion.Windows.Forms.Office2007Theme.Blue;
        private int m_GroupBarItemHeight = 22;
        private int m_HeaderHeight = 26;
        private Font m_HeaderFont;
        private Color m_HeaderBackColor = SystemColors.ControlDark;
        private Color m_HeaderForeColor = Color.White;
        private int m_padding;
               
        #endregion

        #region Public Members
        /// <summary>
        /// Gets or sets a value indicating whether [active group bar item].
        /// </summary>
        /// <value><c>true</c> if [active group bar item]; otherwise, <c>false</c>.</value>
        public bool ActiveGroupBarItem
        {
            get
            {
                return m_bActiveGroupBarItem;
            }
            set
            {
                m_bActiveGroupBarItem = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeActiveGroupBarItem()
        {
            return m_bActiveGroupBarItem != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetActiveGroupBarItem()
        {
            m_bActiveGroupBarItem = false;
        }

        /// <summary>
        /// Gets or sets a value indicating whether [bar high lightning].
        /// </summary>
        /// <value><c>true</c> if [bar high lightning]; otherwise, <c>false</c>.</value>
        public bool BarHighLighting
        {
            get
            {
                return m_bBarHighlight;
            }
            set
            {
                m_bBarHighlight = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBarHighLighting()
        {
            return m_bBarHighlight != true;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBarHighLighting()
        {
            m_bBarHighlight = true;
        }
       
        /// <summary>
        /// Gets or sets a value of Padding for GroupBar items.
        /// </summary>
        public int Padding
        {
            get { return m_padding; }
            set { m_padding = value; }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializePadding()
        {
            return m_padding != 0;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetPadding()
        {
            m_padding = 0;
        }

        /// <summary>
        /// Gets or sets the bar icon.
        /// </summary>
        /// <value>The bar icon.</value>
        public System.Drawing.Icon BarIcon
        {
            get
            {
                return m_barIcon;
            }
            set
            {
                m_barIcon = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBarIcon()
        {
            return m_barIcon != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBarIcon()
        {
            m_barIcon = null;
        }

        /// <summary>
        /// Gets or sets the bar display text.
        /// </summary>
        /// <value>The bar display text.</value>
        public string BarDisplayText
        {
            get
            {
                return m_barText;
            }
            set
            {
                m_barText = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBarDisplayText()
        {
            return m_barText != string.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBarDisplayText()
        {
            m_barText = string.Empty;
        }

        /// <summary>
        /// Gets or sets a value indicating whether [stack mode with chevron].
        /// </summary>
        /// <value>
        /// <c>true</c> if [stack mode with chevron]; otherwise,<c> false</c>.
        /// </value>
        [DefaultValue(false)]
        public bool StackModeWithChevron
        {
            get
            {
                return m_bShowStackChevron;
            }
            set
            {
                m_bShowStackChevron = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeStackModeWithChevron()
        {
            return m_bShowStackChevron != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetStackModeWithChevron()
        {
            m_bShowStackChevron = false;
        }

        /// <summary>
        /// Gets or sets a value indicating whether [stack mode].
        /// </summary>
        /// <value><c>true</c> if [stack mode]; otherwise, <c>false</c>.</value>
        [Category("Layout")]
        [DefaultValue(false)]
        public bool StackMode
        {
            get
            {
                return m_bShowStack;
            }
            set
            {
                m_bShowStack = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeStackMode()
        {
            return m_bShowStack != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetStackMode()
        {
            m_bShowStack = false;
        }

        /// <summary>
        /// Gets or sets the navigation pane icon. If StackMode property is true, then only this property will works.
        /// </summary>
        /// <value>The navigation pane icon.</value>
        [Category("Layout")]
        public System.Drawing.Icon NavigationPaneIcon
        {
            get
            {
                return m_navigationPaneIcon;
            }
            set
            {
                m_navigationPaneIcon = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeNavigationPaneIcon()
        {
            return m_navigationPaneIcon != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetNavigationPaneIcon()
        {
            m_navigationPaneIcon = null;
        }

        /// <summary>
        /// Gets or sets the color of the top border.
        /// </summary>
        /// <value>The color of the top border.</value>
        [Category("Layout")]
        public Color TopBorderColor
        {
            get
            {
                return m_topBorderColor;
            }
            set
            {
                m_topBorderColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeTopBorderColor()
        {
            return m_topBorderColor != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetTopBorderColor()
        {
            m_topBorderColor = Color.Empty;
        }

        /// <summary>
        /// Gets or sets the color of the bottom border.
        /// </summary>
        /// <value>The color of the bottom border.</value>
        [Category("Layout")]
        public Color BottomBorderColor
        {
            get
            {
                return m_bottomBorderColor;
            }
            set
            {
                m_bottomBorderColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBottomBorderColor()
        {
            return m_bottomBorderColor != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBottomBorderColor()
        {
            m_bottomBorderColor = Color.Empty;
        }

        /// <summary>
        /// Gets or sets the color of the left border.
        /// </summary>
        /// <value>The color of the left border.</value>
        [Category("Layout")]
        public Color LeftBorderColor
        {
            get
            {
                return m_leftBorderColor;
            }
            set
            {
                m_leftBorderColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeLeftBorderColor()
        {
            return m_leftBorderColor != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetLeftBorderColor()
        {
            m_leftBorderColor = Color.Empty;
        }

        /// <summary>
        /// Gets or sets the color of the right border.
        /// </summary>
        /// <value>The color of the right border.</value>
        [Category("Layout")]
        public Color RightBorderColor
        {
            get
            {
                return m_rightBorderColor;
            }
            set
            {
                m_rightBorderColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeRightBorderColor()
        {
            return m_rightBorderColor != Color.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetRightBorderColor()
        {
            m_rightBorderColor = Color.Empty;
        }

        /// <summary>
        /// Gets or sets the container visual style.
        /// </summary>
        /// <value>The visual style.</value>
        [Category("Appearance")]
        public VisualStyle VisualStyle
        {
            get
            {
                return m_style;
            }
            set
            {
                m_style = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeVisualStyle()
        {
            return m_style != Syncfusion.Windows.Forms.VisualStyle.Default;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetVisualStyle()
        {
            m_style = Syncfusion.Windows.Forms.VisualStyle.Default;
        }

        /// <summary>
        /// Gets/Sets the Height of GroupBar Items
        /// </summary>
        [Category("Appearance")]
        [DefaultValue(22)]
        public int GroupBarItemHeight
        {
            get
            {
                return m_GroupBarItemHeight;
            }
            set
            {
                m_GroupBarItemHeight = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeGroupBarItemHeight()
        {
            return m_GroupBarItemHeight != 22;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetGroupBarItemHeight()
        {
            m_GroupBarItemHeight = 22;
        }

        /// <summary>
        /// Gets/Sets the Office2007theme for the docked windows
        /// </summary>
        [Category("Appearance")]
        [DefaultValue(Office2007Theme.Blue)]
        public Office2007Theme Office2007Theme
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
            return m_Office2007Theme != Syncfusion.Windows.Forms.Office2007Theme.Blue;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetOffice2007Theme()
        {
            m_Office2007Theme = Syncfusion.Windows.Forms.Office2007Theme.Blue;
        }

        /// <summary>
        /// Gets/Sets the HeaderHeight
        /// </summary>
        [Category("Appearance")]
        [DefaultValue(26)]
        public int HeaderHeight
        {
            get
            {
                return m_HeaderHeight;
            }
            set
            {
                m_HeaderHeight = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeHeaderHeight()
        {
            return m_HeaderHeight != 26;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetHeaderHeight()
        {
            m_HeaderHeight = 26;
        }

        /// <summary>
        /// Gets/Sets the Header BackColor
        /// </summary>
        [Category("Appearance")]
        public Color HeaderBackColor
        {
            get
            {
                return m_HeaderBackColor;
            }
            set
            {
                m_HeaderBackColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeHeaderBackColor()
        {
            return m_HeaderBackColor != SystemColors.ControlDark;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetHeaderBackColor()
        {
            m_HeaderBackColor = SystemColors.ControlDark;
        }

        /// <summary>
        /// Gets/Sets the HeaderForeColor
        /// </summary>
        [Category("Appearance")]
        public Color HeaderForeColor
        {
            get
            {
                return m_HeaderForeColor;
            }
            set
            {
                m_HeaderForeColor = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeHeaderForeColor()
        {
            return m_HeaderForeColor != Color.White;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetHeaderForeColor()
        {
            m_HeaderForeColor = Color.White;
        }

        /// <summary>
        /// Gets/Sets the Font
        /// </summary>
        [Category("Appearance")]
        public Font Font
        {
            get
            {
                return m_Font;
            }
            set
            {
                m_Font = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeFont()
        {
            return m_Font != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetFont()
        {
            m_Font = null;
        }

        /// <summary>
        /// Gets/Sets the HeaderFont
        /// </summary>
        [Category("Appearance")]
        public Font HeaderFont
        {
            get
            {
                return m_HeaderFont;
            }
            set
            {
                m_HeaderFont = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeHeaderFont()
        {
            return m_HeaderFont != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetHeaderFont()
        {
            m_HeaderFont = null;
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
