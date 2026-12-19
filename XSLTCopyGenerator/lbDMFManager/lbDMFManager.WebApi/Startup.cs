using DevExpress.ExpressApp.Security;
using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl.EFCore.AuditTrail;
using Microsoft.EntityFrameworkCore;
using DevExpress.Persistent.BaseImpl.EF.PermissionPolicy;
using DevExpress.Data.Filtering;
using System.Security.Principal;
using System.Security.Claims;
using Microsoft.Identity.Web;
using System.Text;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;
using DevExpress.ExpressApp.WebApi.Services;
using Microsoft.AspNetCore.OData;
using lbDMFManager.WebApi.JWT;
using DevExpress.ExpressApp.Security.Authentication.ClientServer;
using DevExpress.ExpressApp.MultiTenancy;
using Microsoft.Extensions.DependencyInjection;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.ApplicationBuilder;

namespace lbDMFManager.WebApi;

public class Startup {
    public Startup(IConfiguration configuration) {
        Configuration = configuration;
    }

    public IConfiguration Configuration { get; }

    // This method gets called by the runtime. Use this method to add services to the container.
    // For more information on how to configure your application, visit https://go.microsoft.com/fwlink/?LinkID=398940
    public void ConfigureServices(IServiceCollection services) {
        services.AddScoped<IAuthenticationTokenProvider, JwtTokenProviderService>();

        // 1. Force the DbContext factory to use native SQLite
        services.AddDbContextFactory<lbDMFManager.Module.BusinessObjects.lbDMFManagerEFCoreDbContext>((serviceProvider, options) => {
            // CRITICAL FIX: Only apply SQLite if another provider hasn't hijacked the configuration builder yet
            if (!options.IsConfigured)
            {
                string connectionString = Configuration.GetConnectionString("ConnectionString");
                options.UseSqlite(connectionString);
                options.UseChangeTrackingProxies();
                options.UseObjectSpaceLinkProxies();
                options.UseLazyLoadingProxies();
                // CRITICAL: Force the service provider container mapping here too
                options.UseXafServiceProviderContainer(serviceProvider);
            }
        }, ServiceLifetime.Scoped);

        // 2. Force the separate auditing DbContext factory to use native SQLite as well
        services.AddDbContextFactory<lbDMFManager.Module.BusinessObjects.lbDMFManagerAuditingDbContext>((serviceProvider, options) => {
            if (!options.IsConfigured)
            {
                string connectionString = Configuration.GetConnectionString("ConnectionString");
                options.UseSqlite(connectionString);
                options.UseChangeTrackingProxies();
                options.UseObjectSpaceLinkProxies();
                options.UseLazyLoadingProxies();
                // CRITICAL: Force the service provider container mapping here too
                options.UseXafServiceProviderContainer(serviceProvider);
            }
        }, ServiceLifetime.Scoped);

        services.AddXafWebApi(builder => {
            builder.ConfigureOptions(options => {
                // Make your business objects available in the Web API and generate the GET, POST, PUT, and DELETE HTTP methods for it.
                // options.BusinessObject<YourBusinessObject>();
            });

            builder.Modules
                .AddReports(options => {
                    options.ReportDataType = typeof(DevExpress.Persistent.BaseImpl.EF.ReportDataV2);
                })
                .AddValidation()
                .Add<lbDMFManager.Module.lbDMFManagerModule>();


            builder.AddMultiTenancy()
#if !RELEASE
                            .WithTenantDatabaseUpdater()
#endif
                            .WithHostDbContext((serviceProvider, options) => {
                                // CRITICAL GUARD CLAUSE: Prevents multi-provider conflicts with hidden XAF loops
                                if (!options.IsConfigured)
                                {
                                    string connectionString = Configuration.GetConnectionString("ConnectionString");
#if EASYTEST
                                    connectionString = Configuration.GetConnectionString("EasyTestConnectionString");
#endif
                                    options.UseSqlite(connectionString);
                                    options.UseChangeTrackingProxies();
                                    options.UseLazyLoadingProxies();
                                    // CRITICAL: Force the service provider container mapping here too
                                    options.UseXafServiceProviderContainer(serviceProvider);
                                }
                            })
                            .WithMultiTenancyModelDifferenceStore(options => {
#if !RELEASE
                                options.UseTenantSpecificModel = false;
#endif
                            })
                            .WithTenantResolver<TenantByEmailResolver>();

            builder.ObjectSpaceProviders
                .AddSecuredEFCore(options => options.PreFetchReferenceProperties())
                    .WithAuditedDbContext(contexts => {
                        contexts.Configure<lbDMFManager.Module.BusinessObjects.lbDMFManagerEFCoreDbContext, lbDMFManager.Module.BusinessObjects.lbDMFManagerAuditingDbContext>(
                            (serviceProvider, businessObjectDbContextOptions) => {
                                if (!businessObjectDbContextOptions.IsConfigured)
                                {
                                    string connectionString = serviceProvider.GetRequiredService<IConnectionStringProvider>().GetConnectionString();
                                    businessObjectDbContextOptions.UseSqlite(connectionString);
                                    businessObjectDbContextOptions.UseChangeTrackingProxies();
                                    businessObjectDbContextOptions.UseObjectSpaceLinkProxies();
                                    businessObjectDbContextOptions.UseLazyLoadingProxies();
                                    // CRITICAL: Connect XAF Service Provider
                                    businessObjectDbContextOptions.UseXafServiceProviderContainer(serviceProvider);
                                }
                            },
                            (serviceProvider, auditHistoryDbContextOptions) => {
                                if (!auditHistoryDbContextOptions.IsConfigured)
                                {
                                    string connectionString = serviceProvider.GetRequiredService<IConnectionStringProvider>().GetConnectionString();
                                    auditHistoryDbContextOptions.UseSqlite(connectionString);
                                    auditHistoryDbContextOptions.UseChangeTrackingProxies();
                                    auditHistoryDbContextOptions.UseObjectSpaceLinkProxies();
                                    auditHistoryDbContextOptions.UseLazyLoadingProxies();
                                    // CRITICAL: Connect XAF Service Provider
                                    auditHistoryDbContextOptions.UseXafServiceProviderContainer(serviceProvider);
                                }
                            }
                        );
                    })
                    .AddNonPersistent();

            builder.Security
                .UseIntegratedMode(options => {
                    options.Lockout.Enabled = true;

                    options.RoleType = typeof(PermissionPolicyRole);
                    // ApplicationUser descends from PermissionPolicyUser and supports the OAuth authentication. For more information, refer to the following topic: https://docs.devexpress.com/eXpressAppFramework/402197
                    // If your application uses PermissionPolicyUser or a custom user type, set the UserType property as follows:
                    options.UserType = typeof(lbDMFManager.Module.BusinessObjects.ApplicationUser);
                    // ApplicationUserLoginInfo is only necessary for applications that use the ApplicationUser user type.
                    // If you use PermissionPolicyUser or a custom user type, comment out the following line:
                    options.UserLoginInfoType = typeof(lbDMFManager.Module.BusinessObjects.ApplicationUserLoginInfo);
                    options.Events.OnSecurityStrategyCreated += securityStrategy => {
                        ((SecurityStrategy)securityStrategy).PermissionsReloadMode = PermissionsReloadMode.CacheOnFirstAccess;
                    };
                })
                .AddPasswordAuthentication(options => {
                    options.IsSupportChangePassword = true;
                })
                .AddAuthenticationProvider<lbDMFManager.Module.CustomAuthenticationProvider>();

            builder.AddBuildStep(application => {
                application.ApplicationName = "SetupApplication.lbDMFManager";
                application.CheckCompatibilityType = DevExpress.ExpressApp.CheckCompatibilityType.DatabaseSchema;
#if DEBUG
                if(System.Diagnostics.Debugger.IsAttached && application.CheckCompatibilityType == CheckCompatibilityType.DatabaseSchema) {
                    application.DatabaseUpdateMode = DatabaseUpdateMode.UpdateDatabaseAlways;
                    application.DatabaseVersionMismatch += (s, e) => {
                        e.Updater.Update();
                        e.Handled = true;
                    };
                }
#endif
            });
        }, Configuration);

        services
            .AddControllers()
            .AddOData((options, serviceProvider) => {
                options
                    .AddRouteComponents("api/odata", new EdmModelBuilder(serviceProvider).GetEdmModel(), Microsoft.OData.ODataVersion.V401, _routeServices => {
                        _routeServices.ConfigureXafWebApiServices();
                    })
                    .EnableQueryFeatures(100);
            });

        services.AddAuthentication()
            .AddJwtBearer(options => {
                options.TokenValidationParameters = new TokenValidationParameters() {
                    ValidateIssuerSigningKey = true,
                    //ValidIssuer = Configuration["Authentication:Jwt:Issuer"],
                    //ValidAudience = Configuration["Authentication:Jwt:Audience"],
                    ValidateIssuer = false,
                    ValidateAudience = false,
                    IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(Configuration["Authentication:Jwt:IssuerSigningKey"]))
                };
            })
            //Configure OAuth2 Identity Providers based on your requirements. For more information, see
            //https://docs.devexpress.com/eXpressAppFramework/402197/task-based-help/security/how-to-use-active-directory-and-oauth2-authentication-providers-in-blazor-applications
            //https://developers.google.com/identity/protocols/oauth2
            //https://docs.microsoft.com/en-us/azure/active-directory/develop/v2-oauth2-auth-code-flow
            //https://developers.facebook.com/docs/facebook-login/manually-build-a-login-flow
            .AddMicrosoftIdentityWebApi(
                jwtBearerOptions => {
                    jwtBearerOptions.TokenValidationParameters.NameClaimType = "preferred_username";
                },
                msIdentityOptions => {
                    Configuration.Bind("Authentication:AzureAd", msIdentityOptions);
                },
                jwtBearerScheme: "AzureAd");

        services.AddAuthorization(options => {
            options.DefaultPolicy = new AuthorizationPolicyBuilder(
                JwtBearerDefaults.AuthenticationScheme,
                "AzureAd")
                    .RequireAuthenticatedUser()
                    .RequireXafAuthentication()
                    .Build();
        });

        services.AddSwaggerGen(c => {
            c.EnableAnnotations();
            c.SwaggerDoc("v1", new OpenApiInfo {
                Title = "lbDMFManager API",
                Version = "v1",
                Description = @"Use AddXafWebApi(options) in the lbDMFManager.WebApi\Startup.cs file to make Business Objects available in the Web API."
            });
            c.AddSecurityDefinition("JWT", new OpenApiSecurityScheme() {
                Type = SecuritySchemeType.Http,
                Name = "Bearer",
                Scheme = "bearer",
                BearerFormat = "JWT",
                In = ParameterLocation.Header
            });
            c.AddSecurityRequirement(new OpenApiSecurityRequirement() {
                {
                    new OpenApiSecurityScheme() {
                        Reference = new OpenApiReference() {
                            Type = Microsoft.OpenApi.Models.ReferenceType.SecurityScheme,
                            Id = "JWT"
                        }
                    },
                    new string[0]
                },
            });
            var azureAdAuthorityUrl = $"{Configuration["Authentication:AzureAd:Instance"]}{Configuration["Authentication:AzureAd:TenantId"]}";
            c.AddSecurityDefinition("AzureAd", new OpenApiSecurityScheme {
                Type = SecuritySchemeType.OAuth2,
                Flows = new OpenApiOAuthFlows() {
                    AuthorizationCode = new OpenApiOAuthFlow() {
                        AuthorizationUrl = new Uri($"{azureAdAuthorityUrl}/oauth2/v2.0/authorize"),
                        TokenUrl = new Uri($"{azureAdAuthorityUrl}/oauth2/v2.0/token"),
                        Scopes = new Dictionary<string, string> {
                            // Configure scopes corresponding to https://docs.microsoft.com/en-us/azure/active-directory/develop/quickstart-configure-app-expose-web-apis
                            { @"[Enter the scope name in the lbDMFManager.WebApi\Startup.cs file]", @"[Enter the scope description in the lbDMFManager.WebApi\Startup.cs file]" }
                        }
                    }
                }
            });
            c.AddSecurityRequirement(new OpenApiSecurityRequirement() {
                {
                    new OpenApiSecurityScheme {
                        Reference = new OpenApiReference {
                            Type = Microsoft.OpenApi.Models.ReferenceType.SecurityScheme,
                            Id = "AzureAd"
                        },
                        In = ParameterLocation.Header
                    },
                    new string[0]
                }
            });
        });

        services.Configure<Microsoft.AspNetCore.Mvc.JsonOptions>(o => {
            //The code below specifies that the naming of properties in an object serialized to JSON must always exactly match
            //the property names within the corresponding CLR type so that the property names are displayed correctly in the Swagger UI.
            //XPO is case-sensitive and requires this setting so that the example request data displayed by Swagger is always valid.
            //Comment this code out to revert to the default behavior.
            //See the following article for more information: https://learn.microsoft.com/en-us/dotnet/api/system.text.json.jsonserializeroptions.propertynamingpolicy
            o.JsonSerializerOptions.PropertyNamingPolicy = null;
        });
    }

    // This method gets called by the runtime. Use this method to configure the HTTP request pipeline.
    public void Configure(IApplicationBuilder app, IWebHostEnvironment env) {
        if(env.IsDevelopment()) {
            app.UseDeveloperExceptionPage();
            app.UseSwagger();
            app.UseSwaggerUI(c => {
                c.SwaggerEndpoint("/swagger/v1/swagger.json", "lbDMFManager WebApi v1");
                c.OAuthClientId(Configuration["Authentication:AzureAd:ClientId"]);
                c.OAuthUsePkce();
            });
        }
        else {
            app.UseExceptionHandler("/Error");
            app.UseSwagger();
            app.UseSwaggerUI(c => {
                c.SwaggerEndpoint("/swagger/v1/swagger.json", "lbDMFManager WebApi v1");
                c.OAuthClientId(Configuration["Authentication:AzureAd:ClientId"]);
                c.OAuthUsePkce();
            });
            // The default HSTS value is 30 days. To change this for production scenarios, see: https://aka.ms/aspnetcore-hsts.
            app.UseHsts();
        }
        app.UseHttpsRedirection();
        app.UseRequestLocalization();
        app.UseStaticFiles();
        app.UseRouting();
        app.UseAuthentication();
        app.UseAuthorization();
        app.UseEndpoints(endpoints => {
            endpoints.MapControllers();
            endpoints.MapXafEndpoints();
        });
    }
}
