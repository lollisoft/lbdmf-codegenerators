using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class report_elements {
		int _id;

		/// <summary>
		/// The unique id of the report_elements.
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
        [Column("x")]
        [System.ComponentModel.DisplayName(@"x")]
        public virtual int x { get; set; }
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("y")]
        [System.ComponentModel.DisplayName(@"y")]
        public virtual int y { get; set; }
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("w")]
        [System.ComponentModel.DisplayName(@"w")]
        public virtual int w { get; set; }
		
		
		
			
		
		
		        [StringLength(255)]
        [Column("h")]
        [System.ComponentModel.DisplayName(@"h")]
        public virtual int h { get; set; }
		
		
		
			
		
        [StringLength(255)]
        [Column("description")]
        [System.ComponentModel.DisplayName(@"description")]
        public virtual string description { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
				
		[Browsable(true)]
        [InverseProperty("elementid")]
        [System.ComponentModel.DisplayName(@"report_texts")]
		public virtual ObservableCollection<report_texts> report_texts_elementid { get; set; } = new ObservableCollection<report_texts>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"report_element_types")]
		public virtual report_element_types typ { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"reports")]
		public virtual reports reportid { get; set; }

			}
}
