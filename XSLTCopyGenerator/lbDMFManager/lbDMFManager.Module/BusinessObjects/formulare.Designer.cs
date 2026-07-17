using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class formulare {
		int _id;

		/// <summary>
		/// The unique id of the formulare.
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
        [Column("menuname")]
        [System.ComponentModel.DisplayName(@"menuname")]
        public virtual string menuname { get; set; }

		
			
		
		
		        [StringLength(255)]
        [Column("menuorder")]
        [System.ComponentModel.DisplayName(@"menuorder")]
        public virtual int menuorder { get; set; }
		
		
		
			
		
        [StringLength(255)]
        [Column("eventname")]
        [System.ComponentModel.DisplayName(@"eventname")]
        public virtual string eventname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("menuhilfe")]
        [System.ComponentModel.DisplayName(@"menuhilfe")]
        public virtual string menuhilfe { get; set; }

		
			
		
        [StringLength(255)]
        [Column("toolbarimage")]
        [System.ComponentModel.DisplayName(@"toolbarimage")]
        public virtual string toolbarimage { get; set; }

		
			
		
		
		
		
		
			
		
		
		
		
		
	
				
		[Browsable(true)]
        [InverseProperty("formularid")]
        [System.ComponentModel.DisplayName(@"anwendungen_formulare")]
		public virtual ObservableCollection<anwendungen_formulare> anwendungen_formulare_formularid { get; set; } = new ObservableCollection<anwendungen_formulare>();

				
		[Browsable(true)]
        [InverseProperty("idformular")]
        [System.ComponentModel.DisplayName(@"anwendungsberechtigungen")]
		public virtual ObservableCollection<anwendungsberechtigungen> anwendungsberechtigungen_idformular { get; set; } = new ObservableCollection<anwendungsberechtigungen>();

				
        [InverseProperty("formular")]
        [System.ComponentModel.DisplayName(@"formular_actions")]
		public virtual ObservableCollection<formular_actions> formular_actions_formular { get; set; } = new ObservableCollection<formular_actions>();

				
        [InverseProperty("formularid")]
        [System.ComponentModel.DisplayName(@"formular_parameters")]
		public virtual ObservableCollection<formular_parameters> formular_parameters_formularid { get; set; } = new ObservableCollection<formular_parameters>();

				
        [InverseProperty("formularid")]
        [System.ComponentModel.DisplayName(@"formularfields")]
		public virtual ObservableCollection<formularfields> formularfields_formularid { get; set; } = new ObservableCollection<formularfields>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"anwendungen")]
		public virtual anwendungen anwendungid { get; set; }

		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"formulartypen")]
		public virtual formulartypen typ { get; set; }

			}
}
