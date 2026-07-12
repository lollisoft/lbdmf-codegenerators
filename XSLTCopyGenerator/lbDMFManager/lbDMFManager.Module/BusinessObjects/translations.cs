using System;
using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl.EF;

namespace lbDMFManager.Module.BusinessObjects
{
    // Inheriting from EF BaseObject ensures standard XAF infrastructure compatibility
	public partial class translations : BaseObject {

        public translations() : base() { }
        
        public override void OnCreated() { base.OnCreated(); }

	}
}
