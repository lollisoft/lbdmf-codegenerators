using System;
using Microsoft.EntityFrameworkCore;

namespace lbDMFManager.Module.BusinessObjects
{
    public partial class lbDMFManagerEFCoreDbContext 
    {
        // --- Automatically Generated Business Entity Tables ---
	        public virtual DbSet<action_parameters> action_parameterss { get; set; }
	        public virtual DbSet<action_step_parameter> action_step_parameters { get; set; }
	        public virtual DbSet<action_step_transitions> action_step_transitionss { get; set; }
	        public virtual DbSet<action_steps> action_stepss { get; set; }
	        public virtual DbSet<action_types> action_typess { get; set; }
	        public virtual DbSet<actions> actionss { get; set; }
	        public virtual DbSet<anwendungen> anwendungens { get; set; }
	        public virtual DbSet<anwendungen_formulare> anwendungen_formulares { get; set; }
	        public virtual DbSet<anwendungs_parameter> anwendungs_parameters { get; set; }
	        public virtual DbSet<anwendungsberechtigungen> anwendungsberechtigungens { get; set; }
	        public virtual DbSet<applevel_plugin_registry> applevel_plugin_registrys { get; set; }
	        public virtual DbSet<codegentarget> codegentargets { get; set; }
	        public virtual DbSet<column_types> column_typess { get; set; }
	        public virtual DbSet<foreignkey_visibledata_mapping> foreignkey_visibledata_mappings { get; set; }
	        public virtual DbSet<formular_actions> formular_actionss { get; set; }
	        public virtual DbSet<formular_parameters> formular_parameterss { get; set; }
	        public virtual DbSet<formulare> formulares { get; set; }
	        public virtual DbSet<formularfields> formularfieldss { get; set; }
	        public virtual DbSet<formulartypen> formulartypens { get; set; }
	        public virtual DbSet<regressiontest> regressiontests { get; set; }
	        public virtual DbSet<report_element_types> report_element_typess { get; set; }
	        public virtual DbSet<report_elements> report_elementss { get; set; }
	        public virtual DbSet<report_parameters> report_parameterss { get; set; }
	        public virtual DbSet<report_texts> report_textss { get; set; }
	        public virtual DbSet<reports> reportss { get; set; }
	        public virtual DbSet<translations> translationss { get; set; }
	        public virtual DbSet<user_anwendungen> user_anwendungens { get; set; }
	        public virtual DbSet<users> userss { get; set; }
	        public virtual DbSet<dbtype> dbtypes { get; set; }
	        public virtual DbSet<dbtable> dbtables { get; set; }
	        public virtual DbSet<dbcolumn> dbcolumns { get; set; }
	        public virtual DbSet<dbforeignkey> dbforeignkeys { get; set; }
	        public virtual DbSet<dbprimarykey> dbprimarykeys { get; set; }
	
		// This method automatically executes right inside the main OnModelCreating pipeline
        partial void CustomizeGeneratedMapping(ModelBuilder modelBuilder)
        {
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<action_parameters>().ToTable("action_parameters");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<action_step_parameter>().ToTable("action_step_parameter");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<action_step_transitions>().ToTable("action_step_transitions");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<action_steps>().ToTable("action_steps");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<action_types>().ToTable("action_types");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<actions>().ToTable("actions");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<anwendungen>().ToTable("anwendungen");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<anwendungen_formulare>().ToTable("anwendungen_formulare");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<anwendungs_parameter>().ToTable("anwendungs_parameter");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<anwendungsberechtigungen>().ToTable("anwendungsberechtigungen");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<applevel_plugin_registry>().ToTable("applevel_plugin_registry");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<codegentarget>().ToTable("codegentarget");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<column_types>().ToTable("column_types");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<foreignkey_visibledata_mapping>().ToTable("foreignkey_visibledata_mapping");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<formular_actions>().ToTable("formular_actions");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<formular_parameters>().ToTable("formular_parameters");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<formulare>().ToTable("formulare");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<formularfields>().ToTable("formularfields");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<formulartypen>().ToTable("formulartypen");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<regressiontest>().ToTable("regressiontest");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<report_element_types>().ToTable("report_element_types");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<report_elements>().ToTable("report_elements");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<report_parameters>().ToTable("report_parameters");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<report_texts>().ToTable("report_texts");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<reports>().ToTable("reports");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<translations>().ToTable("translations");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<user_anwendungen>().ToTable("user_anwendungen");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<users>().ToTable("users");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<dbtype>().ToTable("dbtype");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<dbtable>().ToTable("dbtable");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<dbcolumn>().ToTable("dbcolumn");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<dbforeignkey>().ToTable("dbforeignkey");
	            // 1. Forces EF Core to map this class to its own standalone physical DB table (TPT)
            modelBuilder.Entity<dbprimarykey>().ToTable("dbprimarykey");
	
            // 2. Global Safety Pass: Scans ALL generated relationships to disable cascading delete collisions
            foreach (var entityType in modelBuilder.Model.GetEntityTypes())
            {
                foreach (var foreignKey in entityType.GetForeignKeys())
                {
                    foreignKey.DeleteBehavior = DeleteBehavior.Restrict;
                }
            }
        }
        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            // This wrapper is essential to prevent conflicting registrations between runtime and testing utilities
            if (!optionsBuilder.IsConfigured)
            {
                // Fallback option for design-time tools if needed
                optionsBuilder.UseSqlite("Data Source=C:\\XafDemoData\\lbDMFManager.db;");
            }
        }
    }
}
