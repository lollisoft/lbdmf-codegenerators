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

using Microsoft.Practices.CompositeUI.UIElements;
using Microsoft.Practices.CompositeUI.Utility;

using Syncfusion.Windows.Forms.Tools;

namespace Syncfusion.CAB.WinForms.UIElements
{
    /// <summary>
    /// An adapter that wraps a <see cref="StatusBarAdvPanel"/> for use as an <see cref="IUIElementAdapter"/> and uses 
    /// the location of the wrapped item to determine where new items are positioned.
    /// </summary>
    public class StatusBarAdvPanelUIAdapter : UIElementAdapter<Control>
    {
        # region Member Variables

        private StatusBarAdvPanel statusBarAdvPanel;

        # endregion //Member Variables

        # region Constructor

        /// <summary>
        /// Initializes a new instance of the <see cref="StatusBarAdvPanelUIAdapter"/> class.
        /// </summary>
        /// <param name="uiElement">Panel whose owning collection will be updated with any added elements.</param>
        public StatusBarAdvPanelUIAdapter(StatusBarAdvPanel uiElement)
        {
            Guard.ArgumentNotNull(uiElement, "uiElement");

            this.statusBarAdvPanel = (StatusBarAdvPanel)uiElement;
        }

        # endregion //Constructor

        # region Methods

        # region Add

        /// <summary>
        /// Adds an control to the <see cref="StatusBarAdvPanel"/> associated with the adapter.
        /// </summary>
        /// <param name="uiElement">The control to be added to the StatusBarAdvPanel.</param>
        /// <returns>Returns the item that was added.</returns>
        protected override Control Add(Control uiElement)
        {
            this.statusBarAdvPanel.Controls.Add(uiElement);
            return uiElement;
        }

        # endregion //Add

        # region Remove

        /// <summary>
        /// Removes the specified control from the associated <see cref="StatusBarAdvPanel"/>
        /// </summary>
        /// <param name="uiElement">The control to be removed from the StatusBarAdvPanel.</param>
        protected override void Remove(Control uiElement)
        {
            if (!this.statusBarAdvPanel.Disposing)
                this.statusBarAdvPanel.Controls.Remove(uiElement);
        }

        # endregion //Remove

        # endregion //Methods
    }
}
