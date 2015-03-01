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

using Syncfusion.Windows.Forms.Tools;

using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.UIElements;

namespace Syncfusion.CAB.WinForms.UIElements
{
    /// <summary>
    /// An adapter that wraps the XPTaskBar for the use as an <see cref="IUIElementAdapter"/>.
    /// </summary>
    public class XPTaskBarItemCollectionAdapter : IUIElementAdapter
    {
        private XPTaskBar xpTaskBar;
        private XPTaskBarBox xpTaskBarBox;

        #region Constructor

        /// <summary>
        /// Initializes a new instance of the XPTaskBarItemCollectionAdapter class. If XPTaskBar is used to register in the 
        /// UIExtensionSite this constructor should be used.
        /// 
        /// eg:
        /// workitem.UIExtensionSites.RegisterSite("XPTaskBar",xpTaskBarInstance);
        /// xpTaskBarInstance is the XPTaskBar object which is to be registered in the UIExtensionSite
        /// </summary>
        /// <param name="xpTaskBar"></param>
        public XPTaskBarItemCollectionAdapter(XPTaskBar xpTaskBar)
        {
            Guard.ArgumentNotNull(xpTaskBar, "xpTaskBar");
            this.xpTaskBar = xpTaskBar;
        }

        /// <summary>
        /// Initializes a new instance of XPTaskBarItemCollectionAdapter class. If XPTaskBarBox is used to register in the 
        /// UIExtensionSite this constructor should be used.
        /// 
        /// eg:
        /// workitem.UIExtensionSites.RegisterSite("XPTaskBarBox",xpTaskBarBoxInstance);
        /// xpTaskBarBoxInstance is the XPTaskBarBox object which is to be registered in the UIExtensionSite
        /// </summary>
        /// <param name="xpTaskBarBox"></param>
        public XPTaskBarItemCollectionAdapter(XPTaskBarBox xpTaskBarBox)
        {
            Guard.ArgumentNotNull(xpTaskBarBox, "xpTaskBarBox");
            this.xpTaskBar = xpTaskBarBox.Parent as XPTaskBar;
            this.xpTaskBarBox = xpTaskBarBox;
        }

        #endregion

        #region IUIElementAdapter Members

        /// <summary>
        /// Adds an control to the <see cref="XPTaskBar"/> associated with the adapter.
        /// </summary>
        /// <param name="uiElement">The control to be added to the XPTaskBar.</param>
        /// <returns>Returns the item that was added.</returns>
        public object Add(object uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");
            ThrowArgumentExcaptionIfTypeNotSupported(uiElement);            

            if (uiElement is XPTaskBarBox)
                this.xpTaskBar.Controls.Add(uiElement as XPTaskBarBox);
            else if (uiElement is XPTaskBarItem)
                this.xpTaskBarBox.Items.Add(uiElement);
            else if (uiElement is Panel)
            {
                this.xpTaskBarBox.Controls.Add(uiElement as Control);
                this.xpTaskBarBox.PreferredChildPanelHeight = ((Panel)uiElement).Height;
            }
            return uiElement;
        }

        /// <summary>
        /// Removes the specified control from the associated <see cref="XPTaskBar"/>
        /// </summary>
        /// <param name="uiElement">The control to be removed from the XPTaskBar.</param>
        public void Remove(object uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");
            ThrowArgumentExcaptionIfTypeNotSupported(uiElement);
            
            if (uiElement is XPTaskBarBox)
                this.xpTaskBar.Controls.Remove(uiElement as XPTaskBarBox);
            else if (uiElement is XPTaskBarItem)
                this.xpTaskBarBox.Items.Remove(uiElement);
            else if (uiElement is Panel)
                this.xpTaskBarBox.Controls.Remove(uiElement as Control);
        }

        private static void ThrowArgumentExcaptionIfTypeNotSupported(object uiElement)
        {
            Type elementType = uiElement.GetType();
            if (elementType != typeof(XPTaskBarBox) &&
               elementType != typeof(XPTaskBarItem) &&
               elementType != typeof(Panel))
            {
                throw new ArgumentException("uiElement");
            }
        }

        #endregion
    }
}
