using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class dbforeignkey {
		int _id;

		/// <summary>
		/// The unique id of the dbforeignkey.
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
        [Column("pkcatalog")]
        [System.ComponentModel.DisplayName(@"pkcatalog")]
        public virtual string pkcatalog { get; set; }

		
			
		
        [StringLength(255)]
        [Column("pkschema")]
        [System.ComponentModel.DisplayName(@"pkschema")]
        public virtual string pkschema { get; set; }

		
			
		
        [StringLength(255)]
        [Column("pktable")]
        [System.ComponentModel.DisplayName(@"pktable")]
        public virtual string pktable { get; set; }

		
			
		
        [StringLength(255)]
        [Column("pkcolumn")]
        [System.ComponentModel.DisplayName(@"pkcolumn")]
        public virtual string pkcolumn { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fkcatalog")]
        [System.ComponentModel.DisplayName(@"fkcatalog")]
        public virtual string fkcatalog { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fkschema")]
        [System.ComponentModel.DisplayName(@"fkschema")]
        public virtual string fkschema { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fktable")]
        [System.ComponentModel.DisplayName(@"fktable")]
        public virtual string fktable { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fkcolumn")]
        [System.ComponentModel.DisplayName(@"fkcolumn")]
        public virtual string fkcolumn { get; set; }

		
			
		
		
		        [StringLength(255)]
        [Column("keysequence")]
        [System.ComponentModel.DisplayName(@"keysequence")]
        public virtual int keysequence { get; set; }
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("updaterule")]
        [System.ComponentModel.DisplayName(@"updaterule")]
        public virtual int updaterule { get; set; }
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("deleterule")]
        [System.ComponentModel.DisplayName(@"deleterule")]
        public virtual int deleterule { get; set; }
		
		
		
			
		
		
		
		
		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"dbtable")]
		public virtual dbtable dbtableid { get; set; }

			}
}
