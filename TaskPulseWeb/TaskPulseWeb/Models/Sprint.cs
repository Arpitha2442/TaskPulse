using System.ComponentModel.DataAnnotations;

namespace TaskPulseWeb.Models
{
    public class Sprint
    {
        [Key]
        public int SprintID { get; set; }
        public string SprintName { get; set; } = string.Empty;
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public string Status { get; set; } = string.Empty;
    }
}