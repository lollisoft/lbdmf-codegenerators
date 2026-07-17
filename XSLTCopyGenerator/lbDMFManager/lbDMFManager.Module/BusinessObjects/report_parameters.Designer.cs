using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class report_parameters {
		int _id;

		/// <summary>
		/// The unique id of the report_parameters.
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
        public virtual int value1 { get; set; }
		
		
		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"reports")]
		public virtual reports reportid { get; set; }

			}
}
