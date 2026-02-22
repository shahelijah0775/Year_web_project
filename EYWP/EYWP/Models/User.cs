using System;
using System.ComponentModel.DataAnnotations;

namespace HistoryProject.Models
{
    public class User
    {
        public int Id { get; set; }

        [Required]
        [StringLength(100)]
        public string Name { get; set; }

        [Required]
        [StringLength(100)]
        public string Email { get; set; }

        [Required]
        public string PasswordHash { get; set; }

        public DateTime CreatedAt { get; set; }

        public int EssaysWritten { get; set; }
        public double AverageScore { get; set; }
    }
}