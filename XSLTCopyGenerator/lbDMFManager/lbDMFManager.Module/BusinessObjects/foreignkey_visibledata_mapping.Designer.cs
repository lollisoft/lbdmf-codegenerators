using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class foreignkey_visibledata_mapping {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("fkname")]
        [System.ComponentModel.DisplayName(@"fkname")]
        public virtual string fkname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fktable")]
        [System.ComponentModel.DisplayName(@"fktable")]
        public virtual string fktable { get; set; }

		
			
		
        [StringLength(255)]
        [Column("pkname")]
        [System.ComponentModel.DisplayName(@"pkname")]
        public virtual string pkname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("pktable")]
        [System.ComponentModel.DisplayName(@"pktable")]
        public virtual string pktable { get; set; }

		
	
		
			}
}
