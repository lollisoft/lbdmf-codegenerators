using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class action_steps {
		int _id;

		/// <summary>
		/// The unique id of the action_steps.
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
        [Column("a_order_nr")]
        [System.ComponentModel.DisplayName(@"a_order_nr")]
        public virtual int a_order_nr { get; set; }
		
		
		
			
		
        [StringLength(255)]
        [Column("what")]
        [System.ComponentModel.DisplayName(@"what")]
        public virtual string what { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
				
		[Browsable(true)]
        [InverseProperty("action_step_id")]
        [System.ComponentModel.DisplayName(@"action_step_parameter")]
		public virtual ObservableCollection<action_step_parameter> action_step_parameter_action_step_id { get; set; } = new ObservableCollection<action_step_parameter>();

				
		[Browsable(true)]
        [InverseProperty("dst_actionid")]
        [System.ComponentModel.DisplayName(@"action_step_transitions")]
		public virtual ObservableCollection<action_step_transitions> action_step_transitions_dst_actionid { get; set; } = new ObservableCollection<action_step_transitions>();

				
		[Browsable(true)]
        [InverseProperty("src_actionid")]
        [System.ComponentModel.DisplayName(@"action_step_transitions")]
		public virtual ObservableCollection<action_step_transitions> action_step_transitions_src_actionid { get; set; } = new ObservableCollection<action_step_transitions>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"action_types")]
		public virtual action_types type { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"actions")]
		public virtual actions actionid { get; set; }

			}
}
