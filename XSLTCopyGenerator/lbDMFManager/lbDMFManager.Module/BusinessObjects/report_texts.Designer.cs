using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class report_texts {
		int _id;

		/// <summary>
		/// The unique id of the report_texts.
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
        [Column("line")]
        [System.ComponentModel.DisplayName(@"line")]
        public virtual int line { get; set; }
		
		
		
			
		
        [StringLength(255)]
        [Column("text")]
        [System.ComponentModel.DisplayName(@"text")]
        public virtual string text { get; set; }

		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"report_elements")]
		public virtual report_elements elementid { get; set; }

			}
}
