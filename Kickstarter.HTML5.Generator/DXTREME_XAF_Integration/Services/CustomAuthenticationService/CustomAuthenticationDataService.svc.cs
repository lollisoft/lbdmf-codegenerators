using BusinessObjectsLibrary;
using DataProvider;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.Security;
using DevExpress.Xpo;
using DevExpress.Xpo.Exceptions;
using System;
using System.Collections.Generic;
using System.Data.Services;
using System.Data.Services.Common;
using System.Linq;
using System.Reflection;
using System.ServiceModel;
using System.ServiceModel.Activation;
using System.ServiceModel.Web;
using System.Web;

namespace CustomAuthenticationService {
    [JSONPSupportBehaviorAttribute]
    [AspNetCompatibilityRequirements(RequirementsMode = AspNetCompatibilityRequirementsMode.Required)]
    [ServiceBehavior(InstanceContextMode = InstanceContextMode.PerCall, MaxItemsInObjectGraph = System.Int32.MaxValue, ConcurrencyMode = ConcurrencyMode.Multiple)]
    public class CustomAuthenticationDataService : XpoDataServiceV3, System.Data.Services.IRequestHandler {
        private DataServiceHelper _dataServiceHelper;

        static Dictionary<string, EntitySetRights> permissions = new Dictionary<string, EntitySetRights> 
        {
            { "Contact", EntitySetRights.All }
        };

        public CustomAuthenticationDataService()
            : this(new HttpContextWrapper(HttpContext.Current)) {
        }
        public CustomAuthenticationDataService(HttpContextBase httpContext)
            : this(httpContext, new CustomAuthenticationServiceHelper(), "CustomAuthenticationService") {
        }
        public CustomAuthenticationDataService(HttpContextBase httpContext, DataServiceHelper dataServiceHelper, string containerName) :
            base(new MyContext(containerName, dataServiceHelper.NamespaceName, dataServiceHelper.CreateDataLayer())) {
            if((httpContext == null) && (HttpContext.Current == null)) {
                throw new ArgumentNullException("context", "The context cannot be null if not running on a Web context.");
            }
            _dataServiceHelper = dataServiceHelper;
        }
        public static void InitializeService(DataServiceConfiguration config) {
            //config.SetEntitySetAccessRule("*", EntitySetRights.All);

            foreach (var permission in permissions) 
            {
                config.SetEntitySetAccessRule(permission.Key, permission.Value);
            }

            config.SetServiceOperationAccessRule("IsGranted", ServiceOperationRights.AllRead);
            config.SetServiceOperationAccessRule("IsUserAllowed", ServiceOperationRights.AllRead);
            config.SetServiceOperationAccessRule("CanReadMembers", ServiceOperationRights.AllRead);
            config.DataServiceBehavior.MaxProtocolVersion = DataServiceProtocolVersion.V3;
            config.DataServiceBehavior.AcceptProjectionRequests = true;
        }
        protected override void HandleException(HandleExceptionArgs args) {
            if(args.Exception.GetType() == typeof(ObjectLayerSecurityException)) {
                //Forbidden
                args.Exception = new DataServiceException(403, args.Exception.Message);
            }
            base.HandleException(args);
        }

        [WebGet]
        public bool IsGranted(string objectType, string memberName, string objectHandle, string operation) {
            Type type = XafTypesInfo.Instance.FindTypeInfo(objectType).Type;
            bool value = ((IRequestSecurity)SecuritySystem.Instance).IsGranted(new ClientPermissionRequest(type, memberName, objectHandle, operation));

            string key = objectType.Replace("BusinessObjectsLibrary.", "");

            if (permissions.ContainsKey(key) && permissions[key] == EntitySetRights.AllRead && operation == "Write") return false;
            if (permissions.ContainsKey(key) && permissions[key] == EntitySetRights.AllRead && operation == "Delete") return false;

            return value;
        }

        [WebGet]
        public IEnumerable<string> CanReadMembers(string objectType, string membersName, string targetObjectsHandle)
        {
            List<string> _membersName = new List<string>(membersName.Split(';'));
            List<string> _targetObjectsHandle = new List<string>(targetObjectsHandle.Split(';'));
            Type type = XafTypesInfo.Instance.FindTypeInfo(objectType).Type;

            List<IPermissionRequest> permissionRequests = new List<IPermissionRequest>();
            foreach (string memberName in _membersName)
            {
                foreach (string objectHandle in _targetObjectsHandle)
                {
                    permissionRequests.Add(new ClientPermissionRequest(type, memberName, objectHandle, SecurityOperations.Read));
                }
            }

            IList<bool> serverRequestResult = ((IRequestSecurity)SecuritySystem.Instance).IsGranted(permissionRequests);
            List<string> result = new List<string>();
            for (int i = 0; i < serverRequestResult.Count; i++)
            {
                ClientPermissionRequest request = (ClientPermissionRequest)permissionRequests[i];
                result.Add(request.ObjectType + ";" + request.TargetObjectHandle + ";" + request.MemberName + ";" + request.Operation + ";" + serverRequestResult[i].ToString());
            }
            return result;
        }
        [WebGet]
        public bool IsUserAllowed() {
            return true;
        }
    }
}
