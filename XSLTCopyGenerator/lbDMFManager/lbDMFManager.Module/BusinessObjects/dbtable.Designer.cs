using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class dbtable {

		/// <summary>
		/// The global identifier to link between systems.
		/// </summary>
        [Browsable(false)]
        public virtual Guid GlobalID { get; set; }

			
		
		
		
			
		
        [StringLength(255)]
        [Column("catalogname")]
        [System.ComponentModel.DisplayName(@"catalogname")]
        public virtual string catalogname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("schemaname")]
        [System.ComponentModel.DisplayName(@"schemaname")]
        public virtual string schemaname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tablename")]
        [System.ComponentModel.DisplayName(@"tablename")]
        public virtual string tablename { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tabletype")]
        [System.ComponentModel.DisplayName(@"tabletype")]
        public virtual string tabletype { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tableremarks")]
        [System.ComponentModel.DisplayName(@"tableremarks")]
        public virtual string tableremarks { get; set; }

		
			
		
		
		
		
		
	
				
        [InverseProperty("dbtableid")]
        [System.ComponentModel.DisplayName(@"dbcolumn")]
		public virtual ObservableCollection<dbcolumn> dbcolumn_dbtableid { get; set; } = new ObservableCollection<dbcolumn>();

				
        [InverseProperty("dbtableid")]
        [System.ComponentModel.DisplayName(@"dbforeignkey")]
		public virtual ObservableCollection<dbforeignkey> dbforeignkey_dbtableid { get; set; } = new ObservableCollection<dbforeignkey>();

				
        [InverseProperty("dbtableid")]
        [System.ComponentModel.DisplayName(@"dbprimarykey")]
		public virtual ObservableCollection<dbprimarykey> dbprimarykey_dbtableid { get; set; } = new ObservableCollection<dbprimarykey>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"anwendungen")]
		public virtual anwendungen anwendungenid { get; set; }

			}
}
