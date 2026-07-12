using System;
using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl.EF;

namespace lbDMFManager.Module.BusinessObjects
{
    // Inheriting from EF BaseObject ensures standard XAF infrastructure compatibility
	public partial class report_element_types : BaseObject {

        public report_element_types() : base() { }
        
        public override void OnCreated() { base.OnCreated(); }

	}
}
