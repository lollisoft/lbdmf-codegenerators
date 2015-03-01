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
using System.ComponentModel;

using Syncfusion.Drawing;
using Syncfusion.Windows.Forms.Tools;

using Microsoft.Practices.CompositeUI.SmartParts;

namespace Syncfusion.CAB.WinForms.SmartPartInfos
{
    /// <summary>
    /// A <see cref=" SmartPartInfo"/> that describes how a specific smartpartinfo will be shown.
    /// </summary>
    public class SplashPanelSmartPartInfo : SmartPartInfo
    {
        /// <summary>
        /// Initializes the SplashPanelSmartPartInfo class
        /// </summary>
        public SplashPanelSmartPartInfo()
        {
        }

        #region Private members

        private BrushInfo m_BrushInfo = null;
        private bool m_ShowAnimation = true;
        private bool m_ShowInTaskBar = false;
        private bool m_ShowAsTopMost = true;
        private bool m_SuspendAutoCloseWhenMouseOver = false;
        private bool m_isModal = false;
        private SplashAlignment? m_DesktopAlignment;
        private SlideStyle m_SlideStyle = SlideStyle.Default;
        private int m_TimerInterval = 5000;
        private int m_AnimationSpeed = 50;
        private Point m_Pt = Point.Empty;
        
        #endregion

        #region Properties
        /// <summary>
        /// Gets/Sets the BackGrounColor for the SplashPanel
        /// </summary>
        [Category("Layout")]
        public BrushInfo BackgroundColor
        {
            get
            {
                if (m_BrushInfo == null)
                    m_BrushInfo = new Syncfusion.Drawing.BrushInfo(Syncfusion.Drawing.GradientStyle.Vertical, System.Drawing.SystemColors.Highlight, System.Drawing.SystemColors.HighlightText);
                return m_BrushInfo;
            }
            set
            {
                m_BrushInfo = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeBackgroundColor()
        {
            return m_BrushInfo != null;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetBackgroundColor()
        {
            m_BrushInfo = null;
        }

        /// <summary>
        /// Gets/Sets the ShowAnimation boolean property
        /// </summary>
        [Category("Layout")]
        [DefaultValue(true)]
        public bool ShowAnimantion
        {
            get
            {
                return m_ShowAnimation;
            }
            set
            {
                m_ShowAnimation = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeShowAnimantion()
        {
            return m_ShowAnimation != true;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetShowAnimantion()
        {
            m_ShowAnimation = true;
        }

        /// <summary>
        /// Indicates whether the SplashPanel should be shown in the TaskBar
        /// </summary>
        [Category("Layout")]
        [DefaultValue(false)]
        public bool ShowInTaskBar
        {
            get
            {
                return m_ShowInTaskBar;
            }
            set
            {
                m_ShowInTaskBar = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeShowInTaskBar()
        {
            return m_ShowInTaskBar != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetShowInTaskBar()
        {
            m_ShowInTaskBar = false;
        }

        /// <summary>
        /// Indicates the SplashPanel to Shown in the TopMost window
        /// </summary>
        [Category("Layout")]
        [DefaultValue(true)]
        private bool ShowAsTopMost
        {
            get
            {
                return m_ShowAsTopMost;
            }
            set
            {
                m_ShowAsTopMost = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeShowAsTopMost()
        {
            return m_ShowAsTopMost != true;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetShowAsTopMost()
        {
            m_ShowAsTopMost = true;
        }

        /// <summary>
        /// Indicates whether the SplashPanel should be closed when mouse is over it
        /// </summary>
        [Category("Layout")]
        [DefaultValue(false)]
        private bool SuspendAutoCloseWhenMouseOver
        {
            get
            {
                return m_SuspendAutoCloseWhenMouseOver;
            }
            set
            {
                m_SuspendAutoCloseWhenMouseOver = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeSuspendAutoCloseWhenMouseOver()
        {
            return m_SuspendAutoCloseWhenMouseOver != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetSuspendAutoCloseWhenMouseOver()
        {
            m_SuspendAutoCloseWhenMouseOver = false;
        }

        /// <summary>
        /// Gets/Sets the DesktopAlignment for the SplashPanel
        /// </summary>
        [Category("Layout")]
        public SplashAlignment? DesktopAlignment
        {
            get
            {
                return this.m_DesktopAlignment;
            }
            set
            {
                this.m_DesktopAlignment = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeDesktopAlignment()
        {
            return m_DesktopAlignment.HasValue;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetDesktopAlignment()
        {
            m_DesktopAlignment = null;
        }

        /// <summary>
        /// Gets/Sets the SlideStyle property
        /// </summary>
        [Category("Layout")]
        [DefaultValue(SlideStyle.Default)]
        public SlideStyle SlideStyle
        {
            get
            {
                return m_SlideStyle;
            }
            set
            {
                m_SlideStyle = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeSlideStyle()
        {
            return m_SlideStyle != SlideStyle.Default;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetSlideStyle()
        {
            m_SlideStyle = SlideStyle.Default;
        }

        /// <summary>
        /// Gets/Sets the Display time interval for the SplashPanel
        /// </summary>
        [Category("Layout")]
        [DefaultValue(5000)]
        public int TimerInterval
        {
            get
            {
                return this.m_TimerInterval;
            }
            set
            {
                this.m_TimerInterval = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeTimerInterval()
        {
            return m_TimerInterval != 5000;
        }
        
        /// <summary>
        /// 
        /// </summary>
        protected void ResetTimerInterval()
        {
            m_TimerInterval = 5000;
        }

        /// <summary>
        /// Gets/Sets the animation speed for the SplashPanel
        /// </summary>
        [Category("Layout")]
        [DefaultValue(50)]
        public int AnimationSpeed
        {
            get
            {
                return this.m_AnimationSpeed;
            }
            set
            {
                this.m_AnimationSpeed = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeAnimationSpeed()
        {
            return m_AnimationSpeed != 50;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetAnimationSpeed()
        {
            m_AnimationSpeed = 50;
        }

        /// <summary>
        /// Indicates the Custom Point of location where the Splash Panel is to be displayed if the 
        /// DesktopAlignment property is set to Custom
        /// </summary>
        [Category("Layout")]
        [DefaultValue(typeof(Point), "Empty")]
        public Point CustomPoint
        {
            get
            {
                return m_Pt;
            }
            set
            {
                m_Pt = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeCustomPoint()
        {
            return m_Pt != Point.Empty;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetCustomPoint()
        {
            m_Pt = Point.Empty;
        }

        /// <summary>
        /// Indicates whether the Splash Panel is a Modal/Modeless dialog
        /// </summary>
        [Category("Layout")]
        [DefaultValue(false)]
        public bool IsModal
        {
            get
            {
                return m_isModal;
            }
            set
            {
                m_isModal = value;
            }
        }

        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        protected bool ShouldSerializeIsModal()
        {
            return m_isModal != false;
        }

        /// <summary>
        /// 
        /// </summary>
        protected void ResetIsModal()
        {
            m_isModal = false;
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
