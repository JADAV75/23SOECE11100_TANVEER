using System.ComponentModel.DataAnnotations;

namespace WebApplication1.Models
{
    public class student
    {
        public int studentid { get; set; }

        [Required(ErrorMessage = "Name is required")]
        public string studentname { get; set; }

        [Required(ErrorMessage = "City is required")]
        public string studentcity { get; set; }
    }
}
