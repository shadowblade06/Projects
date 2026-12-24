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
* Description  : StudentWorkerModel class that inherits Student for Name and ID
*                      Input :  Constructor
*                      Output: FinalMessage string and informational strings for testing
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
    public class StudentWorkerModel : Student // StudentWorkerModel Inherits Student
    {
        [Required(ErrorMessage ="Please Input a Value for HourlyPay")] // Error message for empty entry
        [Range(7.25,14.75)] // Valid Range
        public double? HourlyPay { get; set; } // Optional for the website to pick up on null instead of ""

        [Required(ErrorMessage = "Please Input a Value for HoursWorked")]
        [Range(1, 15)]
        public double? HoursWorked { get; set; }

        public StudentWorkerModel() : base() // Default constructor that inherits Student's default constructor
        {
            HourlyPay = null;
            HoursWorked = null;
        }

        public StudentWorkerModel(string name, int id, double hourlyPay, double hoursWorked) : base(name, id) // Main constructor that inherits Student's main constructor (mainly used for unit testing)
        {
            HourlyPay = hourlyPay;
            HoursWorked = hoursWorked;
        }

        public string WeeklySalary() // Main function used for the web page
        {
            if (HoursWorked < 1 || HoursWorked > 15 || HourlyPay < 7.25 || HourlyPay > 14.75) // if statement with the OR operator to check for each range (Mainly for unit testing)
            {
                return "0";
            }
            else
            {
                double salary = HourlyPay.Value * HoursWorked.Value; // .Value used to force the program to assume there is a value here
                return $"{Name}'s Weekly Salary: {salary.ToString("C2")}";
            }
        }

        public string WeeklySalary(double hourlyPay, double hoursWorked) // Overloaded function that takes inputs instead of the web pages inputs, tested with TestOverLoadWeeklySalary() in the unit test
        {
            return $"HourlyPay: {hourlyPay} HoursWorked: {hoursWorked} WeeklySalary: {hourlyPay * hoursWorked}";
        }

        public override string ToString() // Overriden function tested with TestToString() in the unit test
        {
            return $"Name: {Name} ID: {ID} HourlyPay: {HourlyPay} HoursWorked: {HoursWorked}";
        }
    }
}
