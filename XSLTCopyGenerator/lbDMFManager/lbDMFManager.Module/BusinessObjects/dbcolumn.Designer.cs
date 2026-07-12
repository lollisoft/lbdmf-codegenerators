using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class dbcolumn {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("columnname")]
        [System.ComponentModel.DisplayName(@"columnname")]
        public virtual string columnname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("columnremarks")]
        [System.ComponentModel.DisplayName(@"columnremarks")]
        public virtual string columnremarks { get; set; }

		
			
		
        [StringLength(255)]
        [Column("typename")]
        [System.ComponentModel.DisplayName(@"typename")]
        public virtual string typename { get; set; }

		
			
		
		
		        [StringLength(255)]
        [Column("columnsize")]
        [System.ComponentModel.DisplayName(@"columnsize")]
        public virtual int columnsize { get; set; }
		
		
		
			
		
        [StringLength(255)]
        [Column("nullable")]
        [System.ComponentModel.DisplayName(@"nullable")]
        public virtual bool nullable { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tablename")]
        [System.ComponentModel.DisplayName(@"tablename")]
        public virtual string tablename { get; set; }

		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"dbtable")]
		public virtual dbtable dbtableid { get; set; }

			}
}
