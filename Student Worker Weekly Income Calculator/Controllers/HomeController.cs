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
* Description  : Controller that handles the HttpGet and HttpPost actions
*                      Input :  None
*                      Output: FinalMessage string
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

using FinalProject.Models;
using Microsoft.AspNetCore.Mvc;

namespace FinalProject.Controllers
{
    public class HomeController : Controller
    {
        [HttpGet]
        public IActionResult Index() // FinalMessage set on page load to avoid errors
        {
            ViewBag.FinalMessage = "0";
            return View();
        }

        [HttpPost]

        public IActionResult Index(FinalProject.Models.StudentWorkerModel student) // On submit if the values are valid the final message is set to what WeeklySalary() returns and the view is returned with the model
        {
            if (ModelState.IsValid)
            {
                ViewBag.FinalMessage = student.WeeklySalary();
            } else
            {
                ViewBag.FinalMessage = "0"; // if not valid set the final message to 0
            }
            return View(student);
        }
    }
}
