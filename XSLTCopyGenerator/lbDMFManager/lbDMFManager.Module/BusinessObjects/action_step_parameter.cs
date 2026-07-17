using System;
using System.ComponentModel;
using DevExpress.ExpressApp;
using DevExpress.Persistent.Base;
using DevExpress.Persistent.BaseImpl.EF;

namespace lbDMFManager.Module.BusinessObjects
{
    // Inheriting from EF BaseObject ensures standard XAF infrastructure compatibility
	public partial class action_step_parameter : IXafEntityObject, IObjectSpaceLink {

        public action_step_parameter() : base() { }
        
		[Browsable(false)]
		[System.ComponentModel.DataAnnotations.Schema.NotMapped] 
		public IObjectSpace ObjectSpace { get; set; }

        public void OnCreated()
        {

        }

        public void OnLoaded()
        {

        }

        public void OnSaving()
        {

        }

	}
}
