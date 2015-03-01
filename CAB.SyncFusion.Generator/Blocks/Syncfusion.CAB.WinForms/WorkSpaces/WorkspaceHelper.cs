#region Copyright Syncfusion Inc. 2001 - 2010
// Copyright Syncfusion Inc. 2001 - 2010. All rights reserved.
// Use of this code is subject to the terms of our license.
// A copy of the current license can be obtained at any time by e-mailing
// licensing@syncfusion.com. Any infringement will be prosecuted under
// applicable laws. 
#endregion
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Reflection;
using System.Windows.Forms;
using Microsoft.Practices.CompositeUI.SmartParts;
using Microsoft.Practices.CompositeUI.Utility;
using Microsoft.Practices.CompositeUI.WinForms.Properties;
using Syncfusion.Windows.Forms.Tools;
using Syncfusion.CAB.WinForms.SmartPartInfos;

namespace Syncfusion.CAB.WinForms
{
    /// <summary>
    /// Implementation of this interface provides some specific functionality for the workspace.
    /// </summary>
    public interface ISyncWorkspaceExtender
    {
        /// <summary>
        /// Shows the smart part within the workspace using the specified smart part info.
        /// </summary>
        /// <param name="smartPart">Smart part that should be displayed.</param>
        /// <param name="smartPartInfo">Smart part info to applied to the smart part.</param>
        /// <param name="usePersistState">Indicates how to apply values of smartpartinfo
        /// to persist state for the workspace. True - apply non-default values of smartpartinfo only, 
        /// False - completely override persist state with smartpartinfo.</param>
        void Show(object smartPart, ISmartPartInfo smartPartInfo, bool usePersistState);
    }

    /// <summary>
    /// Provides specific helper methods for workspaces. 
    /// </summary>
    public class WorkspaceHelper
    {
        /// <summary>
        /// Applys non-default values of applyInfo to workSpaceInfo values. Default and non-default values of workSpaceInfo
        /// will be overridden. But default values of applyInfo won't override workSpace values.
        /// Note: ShouldSerialize and Reset methods have to be implemented for all properties in 
        /// custom smartpartinfos to be able to override data.
        /// </summary>
        /// <param name="workSpaceInfo">SmartPartInfo to which new values will be applyed.</param>
        /// <param name="applyInfo">SmartPartInfo to apply.</param>
        /// <returns>Returns new smartpartinfo, based on workspaceInfo and applyInfo.</returns>
        public static ISmartPartInfo ApplyNonDefaultSmartPartInfo<TSmartPartInfo>(ISmartPartInfo workSpaceInfo, ISmartPartInfo applyInfo)
            where TSmartPartInfo : ISmartPartInfo, new()
        {           
            Type workSpaceInfoType = workSpaceInfo.GetType();
            Type applyInfoType = applyInfo.GetType();

            if (!typeof(TSmartPartInfo).IsAssignableFrom(applyInfo.GetType()))
            {
                applyInfo = SmartPartInfo.ConvertTo<TSmartPartInfo>(applyInfo);
            }

            TSmartPartInfo newInfo = (TSmartPartInfo)workSpaceInfo;

            string defMethodString = "ShouldSerialize";
            BindingFlags propFlags = BindingFlags.Public | BindingFlags.GetProperty | BindingFlags.Instance;
            BindingFlags methodFlags = BindingFlags.NonPublic | BindingFlags.Instance;
            
            PropertyInfo[] propInfo = applyInfoType.GetProperties(propFlags);
            foreach(PropertyInfo pInfo in propInfo)
            {
                if (!pInfo.CanRead)
                    continue;

                string propName = pInfo.Name;
                bool shouldSerializeValue = false;
                
                MethodInfo mInfo = applyInfoType.GetMethod(defMethodString + propName, methodFlags);
                if (mInfo != null)
                {
                    shouldSerializeValue = (bool)mInfo.Invoke(applyInfo, new object[] { });
                }

                if (shouldSerializeValue)
                {
                    PropertyInfo info = workSpaceInfoType.GetProperty(propName, propFlags);
                    info.SetValue(newInfo, pInfo.GetValue(applyInfo, new object[] { }), new object[] { });
                }
            }

            return (ISmartPartInfo)newInfo;
        }
    }
}
