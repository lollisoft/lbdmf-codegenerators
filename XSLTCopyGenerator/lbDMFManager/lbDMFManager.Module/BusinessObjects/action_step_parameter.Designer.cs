using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class action_step_parameter {
		int _id;

		/// <summary>
		/// The unique id of the action_step_parameter.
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
        [Column("name")]
        [System.ComponentModel.DisplayName(@"name")]
        public virtual string name { get; set; }

		
			
		
        [StringLength(255)]
        [Column("value")]
        [System.ComponentModel.DisplayName(@"value")]
        public virtual string value1 { get; set; }

		
			
		
        [StringLength(255)]
        [Column("interface")]
        [System.ComponentModel.DisplayName(@"interface")]
        public virtual string interface1 { get; set; }

		
			
		
        [StringLength(255)]
        [Column("description")]
        [System.ComponentModel.DisplayName(@"description")]
        public virtual string description { get; set; }

		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"action_steps")]
		public virtual action_steps action_step_id { get; set; }

			}
}
