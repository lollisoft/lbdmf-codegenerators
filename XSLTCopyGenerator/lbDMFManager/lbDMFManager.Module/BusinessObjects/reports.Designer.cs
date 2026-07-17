using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class reports {
		int _id;

		/// <summary>
		/// The unique id of the reports.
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
        [Column("description")]
        [System.ComponentModel.DisplayName(@"description")]
        public virtual string description { get; set; }

		
	
				
		[Browsable(true)]
        [InverseProperty("reportid")]
        [System.ComponentModel.DisplayName(@"report_elements")]
		public virtual ObservableCollection<report_elements> report_elements_reportid { get; set; } = new ObservableCollection<report_elements>();

				
        [InverseProperty("reportid")]
        [System.ComponentModel.DisplayName(@"report_parameters")]
		public virtual ObservableCollection<report_parameters> report_parameters_reportid { get; set; } = new ObservableCollection<report_parameters>();

		
			}
}
