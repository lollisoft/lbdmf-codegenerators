using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class anwendungen {
		int _id;

		/// <summary>
		/// The unique id of the anwendungen.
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
        [Column("titel")]
        [System.ComponentModel.DisplayName(@"titel")]
        public virtual string titel { get; set; }

		
			
		
        [StringLength(255)]
        [Column("modulename")]
        [System.ComponentModel.DisplayName(@"modulename")]
        public virtual string modulename { get; set; }

		
			
		
        [StringLength(255)]
        [Column("functor")]
        [System.ComponentModel.DisplayName(@"functor")]
        public virtual string functor { get; set; }

		
			
		
        [StringLength(255)]
        [Column("interface")]
        [System.ComponentModel.DisplayName(@"interface")]
        public virtual string interface1 { get; set; }

		
	
				
		[Browsable(true)]
        [InverseProperty("anwendungenid")]
        [System.ComponentModel.DisplayName(@"actions")]
		public virtual ObservableCollection<actions> actions_anwendungenid { get; set; } = new ObservableCollection<actions>();

				
		[Browsable(true)]
        [InverseProperty("anwendungid")]
        [System.ComponentModel.DisplayName(@"anwendungen_formulare")]
		public virtual ObservableCollection<anwendungen_formulare> anwendungen_formulare_anwendungid { get; set; } = new ObservableCollection<anwendungen_formulare>();

				
        [InverseProperty("anwendungid")]
        [System.ComponentModel.DisplayName(@"anwendungs_parameter")]
		public virtual ObservableCollection<anwendungs_parameter> anwendungs_parameter_anwendungid { get; set; } = new ObservableCollection<anwendungs_parameter>();

				
        [InverseProperty("anwendungid")]
        [System.ComponentModel.DisplayName(@"formulare")]
		public virtual ObservableCollection<formulare> formulare_anwendungid { get; set; } = new ObservableCollection<formulare>();

				
		[Browsable(true)]
        [InverseProperty("anwendungenid")]
        [System.ComponentModel.DisplayName(@"user_anwendungen")]
		public virtual ObservableCollection<user_anwendungen> user_anwendungen_anwendungenid { get; set; } = new ObservableCollection<user_anwendungen>();

				
		[Browsable(true)]
        [InverseProperty("lastapp")]
        [System.ComponentModel.DisplayName(@"users")]
		public virtual ObservableCollection<users> users_lastapp { get; set; } = new ObservableCollection<users>();

				
        [InverseProperty("anwendungenid")]
        [System.ComponentModel.DisplayName(@"dbtable")]
		public virtual ObservableCollection<dbtable> dbtable_anwendungenid { get; set; } = new ObservableCollection<dbtable>();

		
			}
}
