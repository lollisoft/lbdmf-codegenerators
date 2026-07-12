using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class formular_actions {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("event")]
        [System.ComponentModel.DisplayName(@"event")]
        public virtual string event1 { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"actions")]
		public virtual actions action { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"formulare")]
		public virtual formulare formular { get; set; }

			}
}
