using System;
using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl.EF;

namespace lbDMFManager.Module.BusinessObjects
{
    // Inheriting from EF BaseObject ensures standard XAF infrastructure compatibility
	public partial class applevel_plugin_registry : BaseObject {

        public applevel_plugin_registry() : base() { }
        
        public override void OnCreated() { base.OnCreated(); }

	}
}
