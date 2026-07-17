using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class codegentarget {
		int _id;

		/// <summary>
		/// The unique id of the codegentarget.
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

		
	
		
			}
}
