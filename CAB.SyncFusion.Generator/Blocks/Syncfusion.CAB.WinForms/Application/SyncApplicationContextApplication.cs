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

namespace Syncfusion.CAB.WinForms
{
    /// <summary>
    /// A CAB shell application class used to start an application using a specified ApplicationContext.
    /// </summary>
    /// <typeparam name="TWorkItem">The type of the root application work item.</typeparam>
    /// <typeparam name="TShell">The type for the shell to use.</typeparam>
    public class SyncApplicationContextApplication<TWorkItem, TShell> : SyncWindowsFormsApplicationBase<TWorkItem,TShell>
        where TWorkItem:WorkItem,new()
        where TShell : ApplicationContext
    {

        # region Start

        /// <summary>
        /// Calls <see cref="Application.Run(ApplicationContext)"/> to start the application.
        /// </summary>
        protected override void Start()
        {
            System.Windows.Forms.Application.Run(this.Shell);
        }

        # endregion
    }
}
