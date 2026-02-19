using System.Data.Entity;
using HistoryProject.Models;

namespace HistoryProject.DAL
{
    public class HistoryContext : DbContext
    {
        public HistoryContext() : base("HistoryConnection")
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Essay> Essays { get; set; }
        public DbSet<Historian> Historians { get; set; }
        public DbSet<Source> Sources { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Entity<User>()
                .HasIndex(u => u.Email)
                .IsUnique();
        }
    }
}