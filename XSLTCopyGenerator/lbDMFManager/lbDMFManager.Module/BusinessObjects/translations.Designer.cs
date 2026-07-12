using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class translations {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("text")]
        [System.ComponentModel.DisplayName(@"text")]
        public virtual string text { get; set; }

		
			
		
        [StringLength(255)]
        [Column("translated")]
        [System.ComponentModel.DisplayName(@"translated")]
        public virtual string translated { get; set; }

		
			
		
        [StringLength(255)]
        [Column("language")]
        [System.ComponentModel.DisplayName(@"language")]
        public virtual string language { get; set; }

		
	
		
			}
}
