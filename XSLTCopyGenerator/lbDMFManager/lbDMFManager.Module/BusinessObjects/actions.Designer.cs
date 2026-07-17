using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class actions {
		int _id;

		/// <summary>
		/// The unique id of the actions.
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
        [Column("source")]
        [System.ComponentModel.DisplayName(@"source")]
        public virtual string source { get; set; }

		
			
		
        [StringLength(255)]
        [Column("target")]
        [System.ComponentModel.DisplayName(@"target")]
        public virtual string target { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
				
		[Browsable(true)]
        [InverseProperty("actionid")]
        [System.ComponentModel.DisplayName(@"action_parameters")]
		public virtual ObservableCollection<action_parameters> action_parameters_actionid { get; set; } = new ObservableCollection<action_parameters>();

				
        [InverseProperty("actionid")]
        [System.ComponentModel.DisplayName(@"action_steps")]
		public virtual ObservableCollection<action_steps> action_steps_actionid { get; set; } = new ObservableCollection<action_steps>();

				
		[Browsable(true)]
        [InverseProperty("action")]
        [System.ComponentModel.DisplayName(@"formular_actions")]
		public virtual ObservableCollection<formular_actions> formular_actions_action { get; set; } = new ObservableCollection<formular_actions>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"action_types")]
		public virtual action_types typ { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"anwendungen")]
		public virtual anwendungen anwendungenid { get; set; }

			}
}
