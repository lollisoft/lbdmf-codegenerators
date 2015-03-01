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
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.UIElements;
using Microsoft.Practices.CompositeUI.Commands;
using Microsoft.Practices.CompositeUI.Utility;

using Syncfusion.Windows.Forms.Tools;

namespace Syncfusion.CAB.WinForms.UIElements
{
    /// <summary>
    /// Adapter that wraps the <see cref="ToolStripItem"/> collection for use as an <see cref="IUIElementAdapter"/>.
    /// </summary>
    public class RibbonControlItemCollectionAdapter : UIElementAdapter<ToolStripItem>
    {
        private RibbonControlAdv ribbonControlAdv;

        /// <summary>
        /// Initializes a new instance of this class
        /// </summary>
        /// <param name="ribbonControlAdv"></param>
        public RibbonControlItemCollectionAdapter(RibbonControlAdv ribbonControlAdv)
        {
            this.ribbonControlAdv = ribbonControlAdv;
        }

        #region UIElementAdapter Members

        /// <summary>
        /// adds the ToolStripTabItem to the RibbonControl
        /// </summary>
        /// <param name="uiElement"></param>
        /// <returns></returns>
        protected override ToolStripItem Add(ToolStripItem uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");
            this.ribbonControlAdv.Header.AddMainItem(uiElement);
            return uiElement;
        }

        /// <summary>
        /// RibbonControl automatically disposes the ToolStripTabItems once when it is disposed
        /// </summary>
        /// <param name="uiElement"></param>
        protected override void Remove(ToolStripItem uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");

			int idx = 0;
			IRibbonItems mainItems = this.ribbonControlAdv.Header.MainItems;

			foreach( ToolStripItem tsi in mainItems )
			{
				if( tsi == uiElement )
				{
					mainItems.RemoveAt( idx );
					break;
				}

				++idx;
			}
        }

        #endregion

    }

}
