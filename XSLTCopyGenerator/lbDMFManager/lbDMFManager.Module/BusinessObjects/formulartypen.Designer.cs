using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class formulartypen {
		int _id;

		/// <summary>
		/// The unique id of the formulartypen.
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
        [Column("handlermodule")]
        [System.ComponentModel.DisplayName(@"handlermodule")]
        public virtual string handlermodule { get; set; }

		
			
		
        [StringLength(255)]
        [Column("handlerfunctor")]
        [System.ComponentModel.DisplayName(@"handlerfunctor")]
        public virtual string handlerfunctor { get; set; }

		
			
		
        [StringLength(255)]
        [Column("handlerinterface")]
        [System.ComponentModel.DisplayName(@"handlerinterface")]
        public virtual string handlerinterface { get; set; }

		
			
		
        [StringLength(255)]
        [Column("namespace")]
        [System.ComponentModel.DisplayName(@"namespace")]
        public virtual string namespace1 { get; set; }

		
			
		
        [StringLength(255)]
        [Column("beschreibung")]
        [System.ComponentModel.DisplayName(@"beschreibung")]
        public virtual string beschreibung { get; set; }

		
	
				
        [InverseProperty("typ")]
        [System.ComponentModel.DisplayName(@"formulare")]
		public virtual ObservableCollection<formulare> formulare_typ { get; set; } = new ObservableCollection<formulare>();

		
			}
}
