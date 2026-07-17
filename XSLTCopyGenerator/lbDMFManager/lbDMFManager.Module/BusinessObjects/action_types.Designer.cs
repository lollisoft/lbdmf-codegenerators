using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class action_types {
		int _id;

		/// <summary>
		/// The unique id of the action_types.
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
        [Column("bezeichnung")]
        [System.ComponentModel.DisplayName(@"bezeichnung")]
        public virtual string bezeichnung { get; set; }

		
			
		
        [StringLength(255)]
        [Column("action_handler")]
        [System.ComponentModel.DisplayName(@"action_handler")]
        public virtual string action_handler { get; set; }

		
			
		
        [StringLength(255)]
        [Column("module")]
        [System.ComponentModel.DisplayName(@"module")]
        public virtual string module { get; set; }

		
	
				
		[Browsable(true)]
        [InverseProperty("type")]
        [System.ComponentModel.DisplayName(@"action_steps")]
		public virtual ObservableCollection<action_steps> action_steps_type { get; set; } = new ObservableCollection<action_steps>();

				
		[Browsable(true)]
        [InverseProperty("typ")]
        [System.ComponentModel.DisplayName(@"actions")]
		public virtual ObservableCollection<actions> actions_typ { get; set; } = new ObservableCollection<actions>();

		
			}
}
