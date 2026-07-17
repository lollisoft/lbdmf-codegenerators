using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class formular_parameters {
		int _id;

		/// <summary>
		/// The unique id of the formular_parameters.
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
        [Column("parametername")]
        [System.ComponentModel.DisplayName(@"parametername")]
        public virtual string parametername { get; set; }

		
			
		
        [StringLength(255)]
        [Column("parametervalue")]
        [System.ComponentModel.DisplayName(@"parametervalue")]
        public virtual string parametervalue { get; set; }

		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"formulare")]
		public virtual formulare formularid { get; set; }

			}
}
