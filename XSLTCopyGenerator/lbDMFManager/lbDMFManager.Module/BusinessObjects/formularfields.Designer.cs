using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class formularfields {
		int _id;

		/// <summary>
		/// The unique id of the formularfields.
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
        [Column("tablename")]
        [System.ComponentModel.DisplayName(@"tablename")]
        public virtual string tablename { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
			
		
        [StringLength(255)]
        [Column("isfk")]
        [System.ComponentModel.DisplayName(@"isfk")]
        public virtual bool isfk { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fkname")]
        [System.ComponentModel.DisplayName(@"fkname")]
        public virtual string fkname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("fktable")]
        [System.ComponentModel.DisplayName(@"fktable")]
        public virtual string fktable { get; set; }

		
			
		
        [StringLength(255)]
        [Column("dbtype")]
        [System.ComponentModel.DisplayName(@"dbtype")]
        public virtual string dbtype { get; set; }

		
	
		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"formulare")]
		public virtual formulare formularid { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"dbtype")]
		public virtual dbtype dbtypeid { get; set; }

			}
}
