using System.Web.Mvc;
using WebApplication1.Models;

namespace WebApplication1.Controllers
{
    public class StudentController : Controller
    {
        // GET: /Student/AddStudent
        [HttpGet]
        public ActionResult AddStudent()
        {
            return View();
        }

        // POST: /Student/AddStudent
        [HttpPost]
        public ActionResult AddStudent(student obj)
        {
            if (ModelState.IsValid)
            {
                ViewBag.msg = "Student registered successfully!";
            }

            return View();
        }
    }
}
