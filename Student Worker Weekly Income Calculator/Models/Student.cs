/***************************************************************
* Name         : FinalProject
* Author       : Dakota Foreman
* Created      : 4/10/2026
* Course       : CIS 169 - C#
* Version      : 1.0
* OS           : Windows 11
* IDE          : Visual Studio 2026 Community
* Copyright    : This is my own original work based on
*                      specifications issued by our instructor
* Description  : Student class that holds Name and ID for StudentWorkerModel
*                      Input :  Constructor
*                      Output: ToString for testing
* Academic Honesty: I attest that this is my original work.
* I have not used unauthorized source code, either modified or
* unmodified. I have not given other fellow student(s) access
* to my program.
* I have not used AI for this project.
***************************************************************/
/** Problem Description:
 * 
 * Employers need a website to calculate student worker pays. They also need the website to find any errors in the payments so they can fix them.
 * 
**/

using System.ComponentModel.DataAnnotations;

namespace FinalProject.Models
{
    public class Student // Parent class Student
    {
        [Required(ErrorMessage = "Please Input a Value for Name")] // Required and Error Message for no input
        public string? Name {  get; set; } // Nullable for the correct error message to show up

        [Required(ErrorMessage = "Please Input a Value for ID")]
        public int? ID { get; set; }

        public Student() // Default constructor
        {
            Name = "N/A";
            ID = 0;
        }

        public Student(string name, int id) // Main constructor
        {
            Name = name;
            ID = id;
        }

        public override string ToString() // Overriden ToString method
        {
            return $"Name: {Name} ID: {ID}";
        }
    }
}
