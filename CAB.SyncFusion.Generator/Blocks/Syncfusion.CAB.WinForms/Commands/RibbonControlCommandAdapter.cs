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
    /// Class for managing the relationship between a <b>RibbonControlAdv</b> instances and a <see cref="Command"/>.
    /// </summary>
    public class RibbonControlCommandAdapter : EventCommandAdapter<RibbonControlAdv>
    {
        /// <summary>
        /// Initializes an instance of the this class
        /// </summary>
        public RibbonControlCommandAdapter()
            : base()
        {
        }

        /// <summary>
        /// Initializes an instance of this class along with the base class to tag the appropriate eventname with the object invoker
        /// </summary>
        /// <param name="ribbonControlAdv"></param>
        /// <param name="eventName"></param>
        public RibbonControlCommandAdapter(RibbonControlAdv ribbonControlAdv, string eventName)
            : base(ribbonControlAdv, eventName)
        {
        }

        protected override void OnCommandChanged(Command command)
        {
            base.OnCommandChanged(command);

            foreach (KeyValuePair<RibbonControlAdv, List<string>> pair in this.Invokers)
            {
                pair.Key.Enabled = (command.Status == CommandStatus.Enabled);
            }
        }
    }
}
