using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class column_types {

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
        [Column("tablename")]
        [System.ComponentModel.DisplayName(@"tablename")]
        public virtual string tablename { get; set; }

		
			
		
        [StringLength(255)]
        [Column("controltype")]
        [System.ComponentModel.DisplayName(@"controltype")]
        public virtual string controltype { get; set; }

		
	
		
			}
}
