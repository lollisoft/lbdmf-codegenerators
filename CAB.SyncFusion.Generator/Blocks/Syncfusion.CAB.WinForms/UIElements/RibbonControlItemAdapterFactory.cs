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

using Syncfusion.Windows.Forms.Tools;

using Microsoft.Practices.CompositeUI.UIElements;
using Microsoft.Practices.CompositeUI.Utility;

namespace Syncfusion.CAB.WinForms.UIElements
{
    /// <summary>
    /// A <see cref="IUIElementAdapterFactory"/> that produces adapters for the UIElements associated with the RibbonControlAdv.
    /// </summary>
    public class RibbonControlItemAdapterFactory : IUIElementAdapterFactory
    {
        #region IUIElementAdapterFactory Members

        /// <summary>
        /// returns the appropriate adapter for the object
        /// </summary>
        /// <param name="uiElement"></param>
        /// <returns></returns>
        public IUIElementAdapter GetAdapter(object uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");
            if (uiElement is RibbonControlAdv)
                return new RibbonControlItemCollectionAdapter(uiElement as RibbonControlAdv);
            else if (uiElement is RibbonPanel)
                return new RibbonPanelItemCollectionAdapter(uiElement as RibbonPanel);
            throw new ArgumentException("uiElement");
        }

        /// <summary>
        /// Checks the support to the object passed
        /// </summary>
        /// <param name="uiElement"></param>
        /// <returns></returns>
        public bool Supports(object uiElement)
        {
            if (uiElement is RibbonControlAdv)
                return true;
            else if (uiElement is RibbonPanel)
                return true;
            return false;
        }

        #endregion
    }
}
