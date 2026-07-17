using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class dbprimarykey {
		int _id;

		/// <summary>
		/// The unique id of the dbprimarykey.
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
        [Column("tablecatalog")]
        [System.ComponentModel.DisplayName(@"tablecatalog")]
        public virtual string tablecatalog { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tableschema")]
        [System.ComponentModel.DisplayName(@"tableschema")]
        public virtual string tableschema { get; set; }

		
			
		
        [StringLength(255)]
        [Column("tablename")]
        [System.ComponentModel.DisplayName(@"tablename")]
        public virtual string tablename { get; set; }

		
			
		
        [StringLength(255)]
        [Column("columnname")]
        [System.ComponentModel.DisplayName(@"columnname")]
        public virtual string columnname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("columnname2")]
        [System.ComponentModel.DisplayName(@"columnname2")]
        public virtual string columnname2 { get; set; }

		
			
		
		
		        [StringLength(255)]
        [Column("keysequence")]
        [System.ComponentModel.DisplayName(@"keysequence")]
        public virtual int keysequence { get; set; }
		
		
		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"dbtable")]
		public virtual dbtable dbtableid { get; set; }

			}
}

