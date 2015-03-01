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

using Microsoft.Practices.CompositeUI.Commands;

using Syncfusion.Windows.Forms.Tools;

namespace Syncfusion.CAB.WinForms.Commands
{
    /// <summary>
    /// Class for managing the relationship between a <b>XpTaskBarItem</b> instance and a <see cref="Command"/>.
    /// </summary>
    public class XPTaskBarCommandAdapter : EventCommandAdapter<XPTaskBarItem>
    {
        /// <summary>
        /// Initializes a new instance of <see cref="XpTaskBarItemCommandAdapter"/> class.
        /// </summary>
        public XPTaskBarCommandAdapter()
            : base()
        {
        }

        /// <summary>
        /// Initializes the command adapter with the specified <see cref="XpTaskBarItem"/>.
        /// </summary>
        /// <param name="item">XpTaskBarItem</param>
        /// <param name="eventName">The name of the event.</param>
        public XPTaskBarCommandAdapter(XPTaskBarItem item, string eventName)
            : base(item, eventName)
        {
        }

        protected override void OnCommandChanged(Command command)
        {
            base.OnCommandChanged(command);

            foreach (KeyValuePair<XPTaskBarItem, List<string>> pair in this.Invokers)
            {
                pair.Key.Enabled = (command.Status == CommandStatus.Enabled);
            }
        }
    }
}
