using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class action_step_transitions {
		int _id;

		/// <summary>
		/// The unique id of the action_step_transitions.
		/// </summary>
        [Browsable(false)]
		// Tells EF Core and the DB engine: This is a standard native auto-increment column
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
     	[Key]
        public virtual int ID { get; set; }

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("expression")]
        [System.ComponentModel.DisplayName(@"expression")]
        public virtual string expression { get; set; }

		
			
		
        [StringLength(255)]
        [Column("description")]
        [System.ComponentModel.DisplayName(@"description")]
        public virtual string description { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"action_steps")]
		public virtual action_steps dst_actionid { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"action_steps")]
		public virtual action_steps src_actionid { get; set; }

			}
}
