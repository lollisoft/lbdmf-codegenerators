using System.Configuration;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.ApplicationBuilder;
using DevExpress.ExpressApp.Win.ApplicationBuilder;
using DevExpress.ExpressApp.Security;
using DevExpress.ExpressApp.Win;
using DevExpress.Persistent.Base;
using Microsoft.EntityFrameworkCore;
using DevExpress.ExpressApp.EFCore;
using DevExpress.EntityFrameworkCore.Security;
using DevExpress.XtraEditors;
using System.Net;
using System.Net.Http.Json;
using System.Net.Http.Headers;
using System.Net.Http;
using DevExpress.ExpressApp.Security.ClientServer;
using DevExpress.Persistent.BaseImpl.EF.PermissionPolicy;
using DevExpress.ExpressApp.MultiTenancy;
using Microsoft.Extensions.DependencyInjection;
using DevExpress.ExpressApp.Design;

namespace lbDMFManager.Win;

public class ApplicationBuilder : IDesignTimeApplicationFactory {
    public static WinApplication BuildApplication() {
        var builder = WinApplication.CreateBuilder();
        // Register custom services for Dependency Injection. For more information, refer to the following topic: https://docs.devexpress.com/eXpressAppFramework/404430/
        // builder.Services.AddScoped<CustomService>();
        // Register 3rd-party IoC containers (like Autofac, Dryloc, etc.)
        // builder.UseServiceProviderFactory(new DryIocServiceProviderFactory());
        // builder.UseServiceProviderFactory(new AutofacServiceProviderFactory());

        builder.UseApplication<lbDMFManagerWindowsFormsApplication>();
        builder.Modules
            //.AddAuditTrailEFCore()
            .AddCharts()
            .AddConditionalAppearance()
            .AddDashboards(options => {
                options.DashboardDataType = typeof(DevExpress.Persistent.BaseImpl.EF.DashboardData);
                options.DesignerFormStyle = DevExpress.XtraBars.Ribbon.RibbonFormStyle.Ribbon;
            })
            .AddFileAttachments()
            .AddKpi()
            .AddNotifications()
            .AddOffice()
            .AddPivotChart(options => {
                options.ShowAdditionalNavigation = true;
            })
            .AddPivotGrid()
            .AddReports(options => {
                options.EnableInplaceReports = true;
                options.ReportDataType = typeof(DevExpress.Persistent.BaseImpl.EF.ReportDataV2);
                options.ReportStoreMode = DevExpress.ExpressApp.ReportsV2.ReportStoreModes.XML;
                options.ShowAdditionalNavigation = true;
            })
            .AddScheduler()
#if DEBUG
            .AddScriptRecorder()
#endif
            .AddStateMachine(options => {
                options.StateMachineStorageType = typeof(DevExpress.Persistent.BaseImpl.EF.StateMachine.StateMachine);
            })
            .AddTreeListEditors()
            .AddValidation()
            .AddViewVariants(options => {
                options.ShowAdditionalNavigation = true;
            })
            .Add<lbDMFManager.Module.lbDMFManagerModule>()
        	.Add<lbDMFManagerWinModule>();

            builder.Get().PostConfigure<SecurityOptions>(options => {
                options.RoleType = typeof(PermissionPolicyRole);
                options.UserType = typeof(Module.BusinessObjects.ApplicationUser);
            });
        builder.AddMultiTenancy()
            .WithHostDbContext((serviceProvider, options) => {
                options.UseMiddleTier(serviceProvider.GetRequiredService<ISecurityStrategyBase>());
                options.UseChangeTrackingProxies();
            }, true)
            .WithMultiTenancyModelDifferenceStore(options => {
#if !RELEASE
                options.UseTenantSpecificModel = false;
#endif
            })
            .WithTenantResolver<TenantByEmailResolver>();

        builder.ObjectSpaceProviders
            .AddEFCore(options => options.PreFetchReferenceProperties())
                .WithDbContext<lbDMFManager.Module.BusinessObjects.lbDMFManagerEFCoreDbContext>((application, options) => {
                    options.UseMiddleTier(application.Security);
                    options.UseChangeTrackingProxies();
                    options.UseObjectSpaceLinkProxies();
                }, ServiceLifetime.Transient)
            .AddNonPersistent();
        builder.Security
            .UseMiddleTierMode(options => {
#if DEBUG
                options.WaitForMiddleTierServerReady();
#endif

                // --- FIXED: Read dynamically from app.config / appsettings.json instead of hardcoding ---
                string middleTierUri = System.Configuration.ConfigurationManager.AppSettings["XafMiddleTierServerUri"]
                                       ?? "http://localhost:5000/";
                options.BaseAddress = new Uri(middleTierUri);
                //options.BaseAddress = new Uri("http://localhost:5000/");
                options.Events.OnHttpClientCreated = client => client.DefaultRequestHeaders.Add("Accept", "application/json");
                options.Events.OnCustomAuthenticate = (sender, security, args) => {
                    args.Handled = true;
                    HttpResponseMessage msg = args.HttpClient.PostAsJsonAsync("api/Authentication/Authenticate", (AuthenticationStandardLogonParameters)args.LogonParameters).GetAwaiter().GetResult();
                    string token = (string)msg.Content.ReadFromJsonAsync(typeof(string)).GetAwaiter().GetResult();
                    if(msg.StatusCode == HttpStatusCode.Unauthorized) {
                        XafExceptions.Authentication.ThrowAuthenticationFailedFromResponse(token);
                    }
                    msg.EnsureSuccessStatusCode();
                    args.HttpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("bearer", token);
                };
            })
            .AddPasswordAuthentication()
            .AddAzureAD(opt => {
                opt.ClientId = ConfigurationManager.AppSettings["azureAD_ClientId"];
                opt.TenantId = ConfigurationManager.AppSettings["azureAD_TenantId"];
                opt.Instance = ConfigurationManager.AppSettings["azureAD_Instance"];
                opt.Scopes = new[] { ConfigurationManager.AppSettings["azureAD_Scopes"] };
                opt.SchemeName = ConfigurationManager.AppSettings["middleTierServer_SchemeName"];
            });
        builder.AddBuildStep(application => {
            application.DatabaseUpdateMode = DatabaseUpdateMode.Never;
        });
        var winApplication = builder.Build();
        return winApplication;
    }

    XafApplication IDesignTimeApplicationFactory.Create() {
        DevExpress.EntityFrameworkCore.Security.MiddleTier.ClientServer.MiddleTierClientSecurity.DesignModeUserType = typeof(lbDMFManager.Module.BusinessObjects.ApplicationUser);
        DevExpress.EntityFrameworkCore.Security.MiddleTier.ClientServer.MiddleTierClientSecurity.DesignModeRoleType = typeof(DevExpress.Persistent.BaseImpl.EF.PermissionPolicy.PermissionPolicyRole);
        return BuildApplication();
    }
}
