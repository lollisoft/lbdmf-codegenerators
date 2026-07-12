using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class applevel_plugin_registry {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("anwendungid")]
        [System.ComponentModel.DisplayName(@"anwendungid")]
        public virtual int anwendungid { get; set; }
		
		
		
	
		
			}
}
