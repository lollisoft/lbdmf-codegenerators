<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2013  Lothar Behrens (lothar.behrens@lollisoft.de)

    This library is free software; you can redistribute it and/or
    modify it under the terms of the GNU Lesser General Public
    License as published by the Free Software Foundation; either
    version 2.1 of the License, or (at your option) any later version.

    This library is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
    Lesser General Public License for more details.

    You should have received a copy of the GNU Lesser General Public
    License along with this library; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA


    The author of this work will be reached by e-Mail or paper mail.
    e-Mail: lothar.behrens@lollisoft.de
    p-Mail: Lothar Behrens
            Ginsterweg 4
            
            65760 Eschborn (germany)
-->
<xsl:import href="../exsl.xsl"/>

<xsl:template name="ShellApplication.cs">
<xsl:param name="LoggingNamespaceName"/>
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="USE_DATASTORECLIENT"/>
<!-- Auth pattern to be implemented -->
<xsl:param name="SUPPORT_BROKERED_AUTH"/>//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

using System;
//using <xsl:value-of select="$ApplicationName"/>Module.Constants;
using CABDevExpress;
using CABDevExpress.UIElements;
using CABDevExpress.Workspaces;
using DevExpress.Skins;
using DevExpress.UserSkins;
using DevExpress.XtraBars.Ribbon;
using DevExpress.XtraEditors;
using Microsoft.Practices.CompositeUI;
using Microsoft.Practices.CompositeUI.WinForms;
using Microsoft.Practices.CompositeUI.Services;
using System.Security.Principal;
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
//using <xsl:value-of select="$ApplicationName"/>Security.Authorization;
</xsl:if>
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
using <xsl:value-of select="$ApplicationName"/>Security.Authorization;
</xsl:if>
using System.IO;
using System.Diagnostics;
using <xsl:value-of select="$ApplicationName"/>Security;
using ShellCommon;
using <xsl:value-of select="$LoggingNamespaceName"/>.DatabaseLogging.ServiceInterfaces;
using <xsl:value-of select="$LoggingNamespaceName"/>.Common.Logging.Interfaces;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
    public class lbDMFManagerAuthenticationService : IAuthenticationService
    {
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
        //TODO: Check when if this is only not required on local mode
		//usersService _usersService;
</xsl:if>

        WorkItem _rootWorkItem;

        public lbDMFManagerAuthenticationService(WorkItem rootWorkItem)
        {
            _rootWorkItem = rootWorkItem;
			
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
            //TODO: Check if non brokered auth but client server needs this and align settings
			//<xsl:value-of select="$ApplicationName"/>Module.<xsl:value-of select="$ApplicationName"/>ModuleInit.InitDAL();

			// Important after InitDAL!
			//_usersService = new usersService();
            //_usersService.Load();
</xsl:if>
        }

        public void Authenticate()
        {
<xsl:if test="$USE_DATASTORECLIENT='yes'">		
			LoginForm loginForm = new LoginForm();

			loginForm.OnValidateLogin += ValidateLogin;

            loginForm.OnRequestAccount += OnRequestAccount;

            loginForm.OnResetPassword += OnResetPassword;

            if (loginForm.ShowDialog() != System.Windows.Forms.DialogResult.OK)
            {
                throw new Exception("Authentification cancelled");
            }
</xsl:if>
}

        private bool OnResetPassword()
        {
            var resetPasswordForm = new ResetPasswordForm();

            if (resetPasswordForm.ShowDialog() == System.Windows.Forms.DialogResult.OK)
            {
                IResetPasswordService resetPasswordService = _rootWorkItem.Services.Get&lt;IResetPasswordService&gt;(true);

                return resetPasswordService.ResetPassword(resetPasswordForm.IsResetRequest, resetPasswordForm.IsResetComplete, resetPasswordForm.LoginName, resetPasswordForm.EMail, resetPasswordForm.Token, resetPasswordForm.Password);
            }

            return false;
        }

        bool OnRequestAccount()
        {
            var requestAccountForm = new RequestAccountForm();

            if (requestAccountForm.ShowDialog() == System.Windows.Forms.DialogResult.OK)
            {
                IRequestAccountService requestAccountService = _rootWorkItem.Services.Get&lt;IRequestAccountService&gt;(true);

                return requestAccountService.RequestAccount(requestAccountForm.UserId, requestAccountForm.EMail, "<xsl:value-of select="$ApplicationName"/>");
            }

            return false;
        }
		
		bool ValidateLogin(string user, string pass)
        {
<xsl:if test="$SUPPORT_BROKERED_AUTH='yes'">
            ISecureCredentials cred = _rootWorkItem.Services.Get&lt;ISecureCredentials&gt;(true);

            cred.SetCredentials(user, pass);

			Trace.TraceInformation("<xsl:value-of select="$ApplicationName"/> started");

            return user != "";
</xsl:if>
<xsl:if test="$SUPPORT_BROKERED_AUTH!='yes'">
            //TODO: Check if non brokered auth but client server needs this and align settings
			/*
			int count = _usersService.Count();

            for (int i = 0; i &lt; count; i++)
            {
                if (_usersService.GetByIndex(i)._userid == user &amp;&amp; _usersService.GetByIndex(i)._passwort == pass) 
                {
                    return true;
                }
            }

            return false;
			*/
			// Simple single user application
			return true;
</xsl:if>
        }
    }

#if UseRibbonForm
    public class <xsl:value-of select="$ApplicationName"/>ShellApplication : XtraFormApplication&lt;WorkItem, <xsl:value-of select="$ApplicationName"/>ShellRibbonForm&gt;
#else
    public class <xsl:value-of select="$ApplicationName"/>ShellApplication : XtraFormApplication&lt;WorkItem, <xsl:value-of select="$ApplicationName"/>ShellForm&gt;
#endif
    {
        [STAThread]
        public static void Main()
        {
            BonusSkins.Register();
            OfficeSkins.Register();
            SkinManager.EnableFormSkins();

			try
            {
                new <xsl:value-of select="$ApplicationName"/>ShellApplication().Run();
            }
            catch (Exception e)
            {

            }
		}

		
        protected override void AddServices()
        {
            base.AddServices();

            RootWorkItem.Services.Remove&lt;IAuthenticationService&gt;();

			try
            {
				lbDMFManagerAuthenticationService lbDMFManagerAuthenticationService = new lbDMFManagerAuthenticationService(RootWorkItem);

				RootWorkItem.Services.Add&lt;IAuthenticationService&gt;(lbDMFManagerAuthenticationService);

                SecureCredentials cred = new SecureCredentials();

                RootWorkItem.Services.Add&lt;ISecureCredentials&gt;(cred);
				
                LoggingServiceTracer logging = new LoggingServiceTracer(RootWorkItem);

                RootWorkItem.Services.Add&lt;ILoggingService&gt;(logging);
				
                ScreenCaptureService capture = new ScreenCaptureService();

                RootWorkItem.Services.Add&lt;IScreenCaptureService&gt;(capture);

                DesignCollaboration designCollaboration = new DesignCollaboration();

                RootWorkItem.Services.Add&lt;IDesignCollaboration&gt;(designCollaboration);

                ChangePasswordService changePasswordService = new ChangePasswordService(RootWorkItem);

                RootWorkItem.Services.Add&lt;IChangePasswordService&gt;(changePasswordService);

                RequestAccountService requestAccountService = new RequestAccountService(RootWorkItem);

                RootWorkItem.Services.Add&lt;IRequestAccountService&gt;(requestAccountService);

                ResetPasswordService resetPasswordService = new ResetPasswordService(RootWorkItem);

                RootWorkItem.Services.Add&lt;IResetPasswordService&gt;(resetPasswordService);

/*
				// Move after user login and allow user account to log.
				string loggingUser = "toBeDefined";
				string loggingPass = "toBeDefined";
                cred.SetCredentials(loggingUser, loggingPass);
                Trace.TraceInformation("<xsl:value-of select="$ApplicationName"/> started");
*/
			}
            catch (Exception e)
            {
                XtraMessageBox.Show("Required authentification service failed to initialize. Message:\n\n" + e.Message, "Error");
                Trace.WriteLine("Required authentification service failed to initialize: " + e.Message);
                throw;
            }
		}
		
        // This method is called just after your shell has been created (the root work item
        // also exists). Here, you might want to:
        //   - Attach UIElementManagers
        //   - Register the form with a name.
        //   - Register additional workspaces (e.g. a named WindowWorkspace)
        protected override void AfterShellCreated()
        {
            base.AfterShellCreated();

            XtraTabbedMdiWorkspace ContentWorkspace = new XtraTabbedMdiWorkspace(Shell);
            RootWorkItem.Items.Add(ContentWorkspace, WorkspaceNames.ShellContentWorkspace);
         
            //RootWorkItem.Items.Add(new MdiWorkspace(Shell), WorkspaceNames.ShellContentWorkspace);
            RootWorkItem.Items.Add(Shell.NavBarWorkspace, WorkspaceNames.ShellNavBarWorkspace);
            RootWorkItem.Items.Add(Shell.DockManagerWorkspace, WorkspaceNames.DockManagerWorkspace);

#if UseRibbonForm
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.Ribbon, Shell.Ribbon);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.MainMenu, Shell.homePage);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.MainStatus, Shell.mainStatusBar);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.RibbonApplicationMenu, new
                RibbonApplicationMenuUIAdapter(Shell.applicationMenu));

            RibbonPageGroup ribbonGroup = new RibbonPageGroup("File");
            RootWorkItem.UIExtensionSites[ExtensionSiteNames.MainMenu].Add&lt;RibbonPageGroup&gt;(ribbonGroup);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.File, ribbonGroup);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.RibbonPageHeader, new
                RibbonPageHeaderUIAdapter(Shell.Ribbon.PageHeaderItemLinks));
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.RibbonQuickAccessToolbar, new
                RibbonQuickAccessToolbarUIAdapter(Shell.Ribbon.Toolbar));
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.RibbonAppMenuBottomPane, new
                RibbonAppMenuBottomPaneSimpleButtonUIAdapter(RootWorkItem, Shell.applicationMenu));

            <xsl:value-of select="$ApplicationName"/>RibbonSkins.Add(RootWorkItem);
            //<xsl:value-of select="$ApplicationName"/>RibbonWindows.Add(RootWorkItem, Shell.xtraTabbedMdiManager, Shell);
            <xsl:value-of select="$ApplicationName"/>RibbonWindows.Add(RootWorkItem, ContentWorkspace);
#else
			RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.MainMenu, Shell.mainMenuBar);
			RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.MainStatus, Shell.mainStatusBar);
			RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.FileDropDown, Shell.barSubItemFile);
			RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.File, new BarItemWrapper(Shell.mainMenuBar.ItemLinks, Shell.barSubItemFile));
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.SkinsToolBar, Shell.skinsBar);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.ToolBar, Shell.mainBar);
            RootWorkItem.UIExtensionSites.RegisterSite(ExtensionSiteNames.WindowToolBar, Shell.windowToolBar);
            
            // There are two ways to add skins to the <xsl:value-of select="$ApplicationName"/> demo.
            // 1) SkinMenu: Bypasses the CAB framework and directly adds and
            //    manipulates the menu items. The SkinMenu is standard .NET 
            //    functionality and is more efficient and easier to understand.
            // 2) <xsl:value-of select="$ApplicationName"/>DynamicSkins: Uses the event broker to handle both the
            //    menu Popup event and the handling of the menu item click. This
            //    allows both dynamic menu item creation as well as more adherence
            //    to the CAB decoupled philosophy. It does not provide any
            //    additional functionality.
            //
            // SkinMenu and <xsl:value-of select="$ApplicationName"/>DynamicSkins are functionally equivalent.
            // The two methods give the developer a choice on how closely to
            // follow the CAB philosophy.
            //
            // To change between the two swap the comments on the following two
            // lines of code. The two lines can also both be uncommented and two
            // working skin menus will appear.
            RootWorkItem.UIExtensionSites[ExtensionSiteNames.MainMenu].Add(new SkinMenu(Shell.mainMenuBar));
            //<xsl:value-of select="$ApplicationName"/>DynamicSkins.Skins.AddSkins(RootWorkItem);
            RootWorkItem.UIExtensionSites[ExtensionSiteNames.MainMenu].Add(new WindowMenu(Shell.mainMenuBar, ContentWorkspace,  RootWorkItem));
#endif
            UIElementBuilder.LoadFromConfig(RootWorkItem);
        }

        #region HandleException

        public override void OnUnhandledException(object sender, UnhandledExceptionEventArgs e)
        {
            Exception ex = e.ExceptionObject as Exception;

            if (ex != null)
            {
                XtraMessageBox.Show(BuildExceptionString(ex));
            }
            else
            {
                XtraMessageBox.Show("An Exception has occured, unable to get details");
            }

            Environment.Exit(0);
        }

        private static string BuildExceptionString(Exception exception)
        {
            string errMessage = string.Empty;

            errMessage += exception.Message + Environment.NewLine + exception.StackTrace;

            while (exception.InnerException != null)
            {
                errMessage += BuildInnerExceptionString(exception.InnerException);
                exception = exception.InnerException;
            }

            return errMessage;
        }

        private static string BuildInnerExceptionString(Exception innerException)
        {
            string errMessage = string.Empty;

            errMessage += Environment.NewLine + " InnerException ";
            errMessage += Environment.NewLine + innerException.Message + Environment.NewLine + innerException.StackTrace;

            return errMessage;
        }

        #endregion
    }
}
</xsl:template>
</xsl:stylesheet>