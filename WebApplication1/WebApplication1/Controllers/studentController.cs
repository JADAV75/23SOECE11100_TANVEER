using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using WebApplication1.dbfile;
using WebApplication1.Models;

namespace WebApplication1.Controllers
{

    public class studentController : Controller
    {
        studentdb db = new studentdb();

        [HttpGet]
        public ActionResult AddStudent()
        {
            return View();
        }

        [HttpPost]
        public ActionResult AddStudent(student s1)
        {
            if (ModelState.IsValid)
            {
                db.ADDSTUDENT(s1);
                ViewBag.msg = "Student Added Successfully!";

            }
            return View();
        }
    }
}
