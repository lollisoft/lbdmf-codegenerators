using DevExpress.EasyTest.Framework;
using Xunit;
﻿using System.Diagnostics;
using System.IO;

[assembly: CollectionBehavior(DisableTestParallelization = true)]

// To run functional tests for ASP.NET Web Forms and ASP.NET Core Blazor XAF Applications,
// install browser drivers: https://www.selenium.dev/documentation/getting_started/installing_browser_drivers/.
//
// -For Google Chrome: download "chromedriver.exe" from https://chromedriver.chromium.org/downloads.
// -For Microsoft Edge: download "msedgedriver.exe" from https://developer.microsoft.com/en-us/microsoft-edge/tools/webdriver/.
//
// Selenium requires a path to the downloaded driver. Add a folder with the driver to the system's PATH variable.
//
// Refer to the following article for more information: https://docs.devexpress.com/eXpressAppFramework/403852/

namespace lbDMFManager.Module.E2E.Tests;

public class lbDMFManagerTests : IDisposable {
    const string BlazorAppName = "lbDMFManagerBlazor";
    const string WinAppName = "lbDMFManagerWin";
    const string Company1DBName = "Company1";
    const string AppDBName = "lbDMFManager";
    EasyTestFixtureContext FixtureContext { get; } = new EasyTestFixtureContext();

	public lbDMFManagerTests() {
        FixtureContext.RegisterApplications(
            new BlazorApplicationOptions(BlazorAppName, string.Format(@"{0}\..\..\..\..\lbDMFManager.Blazor.Server", Environment.CurrentDirectory)),
            new WinApplicationOptions(WinAppName, string.Format(@"{0}\..\..\..\..\lbDMFManager.Win\bin\EasyTest\net8.0-windows\lbDMFManager.Win.exe", Environment.CurrentDirectory))
        );
        FixtureContext.RegisterDatabases(new DatabaseOptions(AppDBName, "lbDMFManagerEasyTest", server: @"(localdb)\mssqllocaldb"));
        FixtureContext.RegisterDatabases(new DatabaseOptions(Company1DBName, $"{Company1DBName}", server: @"(localdb)\mssqllocaldb"));
	}
    public void Dispose() {
        FixtureContext.CloseRunningApplications();
    }
    [Theory]
    [InlineData(BlazorAppName)]
    public void TestBlazorApp(string applicationName) {
        FixtureContext.DropDB(AppDBName);
        var appContext = FixtureContext.CreateApplicationContext(applicationName);
        appContext.RunApplication();
        appContext.GetForm().FillForm(("User Name", "Admin"));
        appContext.GetAction("Log In").Execute();
        Assert.True(appContext.Navigate("My Details"));
        Assert.True(appContext.Navigate("Role"));
        Assert.True(appContext.Navigate("Users"));
        Assert.True(appContext.Navigate("Reports.Dashboards"));
        Assert.True(appContext.Navigate("Reports.Reports"));
        Assert.True(appContext.Navigate("Reports.Audit Event"));
        Assert.True(appContext.Navigate("State Machine.State Machine"));
    }
    [Theory]
    [InlineData(WinAppName)]
    public void TestWinApp(string applicationName) {
        FixtureContext.DropDB(AppDBName);
        var appContext = FixtureContext.CreateApplicationContext(applicationName);
        appContext.RunApplication();
        appContext.GetForm().FillForm(("User Name", "Admin"));
        appContext.GetAction("Log In").Execute();
        Assert.True(appContext.Navigate("My Details"));
        Assert.True(appContext.Navigate("Role"));
        Assert.True(appContext.Navigate("Users"));
        Assert.True(appContext.Navigate("Reports.Dashboards"));
        Assert.True(appContext.Navigate("KPI.Definition"));
        Assert.True(appContext.Navigate("KPI.Scorecard"));
        Assert.True(appContext.Navigate("Reports.Analysis"));
        Assert.True(appContext.Navigate("Reports.Reports"));
        Assert.True(appContext.Navigate("Scheduler Event"));
        Assert.True(appContext.Navigate("Reports.Audit Event"));
        Assert.True(appContext.Navigate("State Machine.State Machine"));
    }
    private void LogIn(IApplicationContext appContext, string userName) {
        appContext.GetForm().FillForm(("User Name", userName));
        appContext.GetAction("Log In").Execute();
    }
    private void LoginAndCheckServiceDatabase(IApplicationContext appContext) {
        LogIn(appContext, "Admin");

        appContext.Navigate("Tenants");
        Assert.True(appContext.GetGrid().RowExists(("Name", "company1.com")), "company1.com");
        Assert.Equal(2, appContext.GetGrid().GetRows("Name").Count);

        appContext.Navigate("Users");
        Assert.True(appContext.GetGrid().RowExists(("User Name", "Admin")), "Admin");
        Assert.Equal(1, appContext.GetGrid().GetRows("User Name").Count);

        Assert.False(appContext.Navigate("Scheduler Event"), "Navigate Scheduler Event");
    }
    private void LoginAndCheckCompany1Database(IApplicationContext appContext) {
        LogIn(appContext, "Admin@company1.com");

        Assert.False(appContext.Navigate("Tenants"), "Navigate Tenants");
        appContext.Navigate("Users");
        Assert.True(appContext.GetGrid().RowExists(("User Name", "Admin@company1.com")), "Admin@Company1.com");
        Assert.True(appContext.GetGrid().RowExists(("User Name", "User@company1.com")), "User@company1.com");
        Assert.Equal(2, appContext.GetGrid().GetRows("User Name").Count);

        Assert.True(appContext.Navigate("Scheduler Event"), "Navigate Scheduler Event");
    }
    private Process StartServerProcess(string processName, params string[] args) {
        string workingDirectory = Path.GetFullPath(@$"{Environment.CurrentDirectory}\..\..\..\..\{processName}\bin\EasyTest\net8.0");
        Process proc = new Process();
        proc.StartInfo.WindowStyle = ProcessWindowStyle.Minimized;
        string fileName = Path.Combine(workingDirectory, $"{processName}.exe");
        if(!File.Exists(fileName)) {
            throw new FileNotFoundException($"Could not start a server process. The {processName}.exe file is missing.\r\nPlease ensure that you have built the {processName} project.");
        }
        if (args.Count() > 0)
        {
            proc.StartInfo.Arguments = string.Concat(proc.StartInfo.Arguments, " ", string.Join(" ", args.Select(a => "\"" + a + "\"")));
        }
        proc.StartInfo.FileName = fileName;
        proc.StartInfo.WorkingDirectory = workingDirectory;
        proc.Start();
        return proc;
    }
    private static void StopServerProcess(string processName) {
        Process existProc = Process.GetProcessesByName(processName).FirstOrDefault();
        if(existProc != null) {
            var t = existProc.WaitForExitAsync().ConfigureAwait(false);
            existProc.Kill();
            t.GetAwaiter().GetResult();
        }
    }
    [Theory]
    [InlineData(WinAppName)]
    public void CheckLogInAndNavigation(string applicationName) {
        FixtureContext.DropDB(AppDBName);
        FixtureContext.DropDB(Company1DBName);
        try {
            StartServerProcess("lbDMFManager.MiddleTier");
            Thread.Sleep(20000);
            var appContext = FixtureContext.CreateApplicationContext(applicationName);
            appContext.RunApplication();
            LoginAndCheckServiceDatabase(appContext);

            appContext.GetAction("Log Off").Execute();
            LoginAndCheckCompany1Database(appContext);

            appContext.GetAction("Log Off").Execute();
            LoginAndCheckServiceDatabase(appContext);

            appContext.GetAction("Log Off").Execute();
            LoginAndCheckCompany1Database(appContext);

            appContext.CloseApplication();
        }
        finally {
            StopServerProcess("lbDMFManager.MiddleTier");
        }
    }
}
