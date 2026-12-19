using DevExpress.ExpressApp;
using DevExpress.Data.Filtering;
using DevExpress.Persistent.Base;
using DevExpress.ExpressApp.Updating;
using DevExpress.ExpressApp.Security;
using DevExpress.ExpressApp.SystemModule;
using DevExpress.ExpressApp.MultiTenancy;
using DevExpress.ExpressApp.EF;
using DevExpress.Persistent.BaseImpl.EF;
using DevExpress.Persistent.BaseImpl.EF.MultiTenancy;
using DevExpress.Persistent.BaseImpl.EF.PermissionPolicy;
using lbDMFManager.Module.BusinessObjects;
using DevExpress.Persistent.BaseImpl.EFCore.AuditTrail;
using Microsoft.Extensions.DependencyInjection;

namespace lbDMFManager.Module.DatabaseUpdate;

// For more typical usage scenarios, be sure to check out https://docs.devexpress.com/eXpressAppFramework/DevExpress.ExpressApp.Updating.ModuleUpdater
public class Updater : ModuleUpdater {
    public Updater(IObjectSpace objectSpace, Version currentDBVersion) :
        base(objectSpace, currentDBVersion) {
    }
    public override void UpdateDatabaseAfterUpdateSchema() {
        base.UpdateDatabaseAfterUpdateSchema();
        //string name = "MyName";
        //EntityObject1 theObject = ObjectSpace.FirstOrDefault<EntityObject1>(u => u.Name == name);
        //if(theObject == null) {
        //    theObject = ObjectSpace.CreateObject<EntityObject1>();
        //    theObject.Name = name;
        //}
        if (!ObjectSpace.CanInstantiate(typeof(ApplicationUser))) {
            return;
        }

#if !RELEASE
        if (TenantName == null) {
            _ = CreateTenantSqlite("company1.com", "lbDMFManager_company1");
            _ = CreateTenantSqlite("company2.com", "lbDMFManager_company2");
            ObjectSpace.CommitChanges();
        }
#endif

        // The code below creates users and roles for testing purposes only.
        // In production code, you can create users and assign roles to them automatically, as described in the following help topic:
        // https://docs.devexpress.com/eXpressAppFramework/119064/data-security-and-safety/security-system/authentication
#if !RELEASE
        // If a role doesn't exist in the database, create this role
        var adminRole = CreateAdminRole();

        UserManager userManager = ObjectSpace.ServiceProvider.GetRequiredService<UserManager>();

        if (TenantName != null) {
            var defaultRole = CreateDefaultRole();

            string userName = $"User@{TenantName}";
            // If a user named 'userName' doesn't exist in the database, create this user
            if(userManager.FindUserByName<ApplicationUser>(ObjectSpace, userName) == null) {
                // Set a password if the standard authentication type is used
                string EmptyPassword = "";
                _ = userManager.CreateUser<ApplicationUser>(ObjectSpace, userName, EmptyPassword, (user) => {
                    // Add the Users role to the user
                    user.Roles.Add(defaultRole);
                });
            }
        }

        string adminUserName = TenantName != null ? $"Admin@{TenantName}" : "Admin";
        if(userManager.FindUserByName<ApplicationUser>(ObjectSpace, adminUserName) == null) {
            // Set a password if the standard authentication type is used
            string EmptyPassword = "";
            _ = userManager.CreateUser<ApplicationUser>(ObjectSpace, adminUserName, EmptyPassword, (user) => {
                // Add the Administrators role to the user
                user.Roles.Add(adminRole);
            });
        }

        if (TenantName == null)
        {
            InitializeHostDatabase();
        }
        else
        {
            InitializeTenantDatabase();
        }

        ObjectSpace.CommitChanges(); //This line persists created object(s).
#endif
    }

    private void InitializeHostDatabase()
    {
        // Optional: Put setup routines for administrative host tenants here if required.
    }

    private void InitializeTenantDatabase()
    {
        // 3. CREATE AUTOMATED ROLE FOR GUESTS & GUEST DOMAINS
        // This grants out-of-the-box system visibility to non-admins
        PermissionPolicyRole standardUserRole = ObjectSpace.FirstOrDefault<PermissionPolicyRole>(r => r.Name == "Default");
        if (standardUserRole == null)
        {
            standardUserRole = ObjectSpace.CreateObject<PermissionPolicyRole>();
            standardUserRole.Name = "Default";
            standardUserRole.IsAdministrative = false;
        }

        standardUserRole.AddNavigationPermission("Application/NavigationItems/Items/SimpleDesignGroup", SecurityPermissionState.Allow);
        standardUserRole.AddNavigationPermission("Application/NavigationItems/Items/ExpertDesignGroup", SecurityPermissionState.Allow);


        // 4. MAP FULL DATA ACCESS TO ALL GENERATED BUSINESS OBJECT ENTITIES
        // Explicitly grants Read, Write, Create, and Delete rights to the non-admin role
        ConfigureEntityPermission<action_parameters>(standardUserRole);
        ConfigureEntityPermission<action_step_parameter>(standardUserRole);
        ConfigureEntityPermission<action_step_transitions>(standardUserRole);
        ConfigureEntityPermission<action_steps>(standardUserRole);
        ConfigureEntityPermission<action_types>(standardUserRole);
        ConfigureEntityPermission<actions>(standardUserRole);
        ConfigureEntityPermission<anwendungen>(standardUserRole);
        ConfigureEntityPermission<anwendungen_formulare>(standardUserRole);
        ConfigureEntityPermission<anwendungs_parameter>(standardUserRole);
        ConfigureEntityPermission<anwendungsberechtigungen>(standardUserRole);
        ConfigureEntityPermission<applevel_plugin_registry>(standardUserRole);
        ConfigureEntityPermission<codegentarget>(standardUserRole);
        ConfigureEntityPermission<column_types>(standardUserRole);
        ConfigureEntityPermission<foreignkey_visibledata_mapping>(standardUserRole);
        ConfigureEntityPermission<formular_actions>(standardUserRole);
        ConfigureEntityPermission<formular_parameters>(standardUserRole);
        ConfigureEntityPermission<formulare>(standardUserRole);
        ConfigureEntityPermission<formularfields>(standardUserRole);
        ConfigureEntityPermission<formulartypen>(standardUserRole);
        ConfigureEntityPermission<regressiontest>(standardUserRole);
        ConfigureEntityPermission<report_element_types>(standardUserRole);
        ConfigureEntityPermission<report_elements>(standardUserRole);
        ConfigureEntityPermission<report_parameters>(standardUserRole);
        ConfigureEntityPermission<report_texts>(standardUserRole);
        ConfigureEntityPermission<reports>(standardUserRole);
        ConfigureEntityPermission<translations>(standardUserRole);
        ConfigureEntityPermission<user_anwendungen>(standardUserRole);
        ConfigureEntityPermission<users>(standardUserRole);
        ConfigureEntityPermission<dbtype>(standardUserRole);
        ConfigureEntityPermission<dbtable>(standardUserRole);
        ConfigureEntityPermission<dbcolumn>(standardUserRole);
        ConfigureEntityPermission<dbforeignkey>(standardUserRole);
        ConfigureEntityPermission<dbprimarykey>(standardUserRole);

        // 5. INJECT CUSTOM INITIAL SEED DATA / DEFAULT SYSTEM OBJECTS
        // Safeguard check to pre-populate an Anwendungen entry if the model schema is clean
        anwendungen defaultApp = ObjectSpace.FirstOrDefault<anwendungen>(x => true);
        if (defaultApp == null)
        {
            defaultApp = ObjectSpace.CreateObject<anwendungen>();
            defaultApp.name = "Prototyp_Basis_Anwendung";
            defaultApp.titel = "Basis System-Prototyp";
            // Your custom default DomainObject logic can easily append assignments right here
        }

        // Flush changes directly into the target tenant database container
        ObjectSpace.CommitChanges();
    }

    /// <summary>
    /// Helper utility to assign standardized Full Access configurations to custom business objects.
    /// </summary>
    private void ConfigureEntityPermission<TEntity>(PermissionPolicyRole role) where TEntity : class
    {
        // Checks if a permission record for this type already exists in the role array
        var permission = role.TypePermissions.FirstOrDefault(p => p.TargetType == typeof(TEntity));
        if (permission == null)
        {
            // Configures Full operational capabilities (Read, Write, Create, Delete)
            role.AddTypePermission<TEntity>(SecurityOperations.FullAccess, SecurityPermissionState.Allow);
        }
    }
    public override void UpdateDatabaseBeforeUpdateSchema() {
        base.UpdateDatabaseBeforeUpdateSchema();
    }

    private Tenant CreateTenantSqlite(string tenantName, string databaseName) {
        var tenant = ObjectSpace.FirstOrDefault<Tenant>(t => t.Name == tenantName);
        if (tenant == null) {
            tenant = ObjectSpace.CreateObject<Tenant>();
            tenant.Name = tenantName;
            tenant.ConnectionString = $"Data Source=C:\\XafDemoData\\{databaseName}.db;Cache=Shared;";
        }
        return tenant;
    }

    private Tenant CreateTenantSqlServer(string tenantName, string databaseName) {
        var tenant = ObjectSpace.FirstOrDefault<Tenant>(t => t.Name == tenantName);
        if (tenant == null) {
            tenant = ObjectSpace.CreateObject<Tenant>();
            tenant.Name = tenantName;
            tenant.ConnectionString = $"Integrated Security=SSPI;MultipleActiveResultSets=True;Data Source=LAPTOP-02RLMPT3;Initial Catalog={databaseName};TrustServerCertificate=true";
        }
        return tenant;
    }
    private PermissionPolicyRole CreateAdminRole() {
        PermissionPolicyRole adminRole = ObjectSpace.FirstOrDefault<PermissionPolicyRole>(r => r.Name == "Administrators");
        if(adminRole == null) {
            adminRole = ObjectSpace.CreateObject<PermissionPolicyRole>();
            adminRole.Name = "Administrators";
            adminRole.IsAdministrative = true;
        }
        return adminRole;
    }
    private PermissionPolicyRole CreateDefaultRole() {
        PermissionPolicyRole defaultRole = ObjectSpace.FirstOrDefault<PermissionPolicyRole>(role => role.Name == "Default");
        if(defaultRole == null) {
            defaultRole = ObjectSpace.CreateObject<PermissionPolicyRole>();
            defaultRole.Name = "Default";

            defaultRole.AddObjectPermissionFromLambda<ApplicationUser>(SecurityOperations.Read, cm => cm.ID == (Guid)CurrentUserIdOperator.CurrentUserId(), SecurityPermissionState.Allow);
            defaultRole.AddNavigationPermission(@"Application/NavigationItems/Items/Default/Items/MyDetails", SecurityPermissionState.Allow);
            defaultRole.AddMemberPermissionFromLambda<ApplicationUser>(SecurityOperations.Write, "ChangePasswordOnFirstLogon", cm => cm.ID == (Guid)CurrentUserIdOperator.CurrentUserId(), SecurityPermissionState.Allow);
            defaultRole.AddMemberPermissionFromLambda<ApplicationUser>(SecurityOperations.Write, "StoredPassword", cm => cm.ID == (Guid)CurrentUserIdOperator.CurrentUserId(), SecurityPermissionState.Allow);
            defaultRole.AddTypePermissionsRecursively<PermissionPolicyRole>(SecurityOperations.Read, SecurityPermissionState.Deny);
            defaultRole.AddObjectPermission<ModelDifference>(SecurityOperations.ReadWriteAccess, "UserId = ToStr(CurrentUserId())", SecurityPermissionState.Allow);
            defaultRole.AddObjectPermission<ModelDifferenceAspect>(SecurityOperations.ReadWriteAccess, "Owner.UserId = ToStr(CurrentUserId())", SecurityPermissionState.Allow);
			defaultRole.AddTypePermissionsRecursively<ModelDifference>(SecurityOperations.Create, SecurityPermissionState.Allow);
            defaultRole.AddTypePermissionsRecursively<ModelDifferenceAspect>(SecurityOperations.Create, SecurityPermissionState.Allow);
            defaultRole.AddTypePermission<AuditDataItemPersistent>(SecurityOperations.Read, SecurityPermissionState.Deny);
            defaultRole.AddObjectPermissionFromLambda<AuditDataItemPersistent>(SecurityOperations.Read, a => a.UserObject.Key == CurrentUserIdOperator.CurrentUserId().ToString(), SecurityPermissionState.Allow);
            defaultRole.AddTypePermission<AuditEFCoreWeakReference>(SecurityOperations.Read, SecurityPermissionState.Allow);
        }
        return defaultRole;
    }

    Guid? TenantId {
        get {
            return ObjectSpace.ServiceProvider.GetRequiredService<ITenantProvider>().TenantId;
        }
    }
    string TenantName {
        get {
            return ObjectSpace.ServiceProvider.GetRequiredService<ITenantProvider>().TenantName;
        }
    }
}
