using System;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Persistent.Base;

namespace lbDMFManager.Module.BusinessObjects
{
	public partial class users {
		int _id;

		/// <summary>
		/// The unique id of the users.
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
        [Column("vorname")]
        [System.ComponentModel.DisplayName(@"vorname")]
        public virtual string vorname { get; set; }

		
			
		
        [StringLength(255)]
        [Column("userid")]
        [System.ComponentModel.DisplayName(@"userid")]
        public virtual string userid { get; set; }

		
			
		
        [StringLength(255)]
        [Column("passwort")]
        [System.ComponentModel.DisplayName(@"passwort")]
        public virtual string passwort { get; set; }

		
			
		
		
		
		
		
	
				
		[Browsable(true)]
        [InverseProperty("iduser")]
        [System.ComponentModel.DisplayName(@"anwendungsberechtigungen")]
		public virtual ObservableCollection<anwendungsberechtigungen> anwendungsberechtigungen_iduser { get; set; } = new ObservableCollection<anwendungsberechtigungen>();

				
        [InverseProperty("userid")]
        [System.ComponentModel.DisplayName(@"user_anwendungen")]
		public virtual ObservableCollection<user_anwendungen> user_anwendungen_userid { get; set; } = new ObservableCollection<user_anwendungen>();

		
		
		[Browsable(true)]
        [System.ComponentModel.DisplayName(@"anwendungen")]
		public virtual anwendungen lastapp { get; set; }

			}
}
