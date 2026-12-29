using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace TaskPulseWeb.Models
{
    [Table("Tasks")]
    public class TaskItem
    {
        [Key]
        public int TaskID { get; set; }
        public string Title { get; set; } = string.Empty;
        public string TaskType { get; set; } = string.Empty;
        public string Priority { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;

        public int? AssignedTo { get; set; }
        [ForeignKey("AssignedTo")]
        public User? AssignedUser { get; set; }

        public int? SprintID { get; set; }
        [ForeignKey("SprintID")]
        public Sprint? Sprint { get; set; }

        [Column(TypeName = "decimal(5,2)")]
        public decimal EstimatedHours { get; set; }

        [Column(TypeName = "decimal(5,2)")]
        public decimal? ActualHours { get; set; } = 0;

        public DateTime DueDate { get; set; }
    }
}