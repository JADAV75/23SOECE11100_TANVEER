using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using WebApplication1.Models;

namespace WebApplication1.dbfile
{
    public class studentdb
    {
        public void ADDSTUDENT(student S)   // ✔ FIXED
        {
            SqlConnection con = new SqlConnection(
                "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\RKU\\KRIS_23S0EIT11011\\WebApplication1\\App_Data\\studentlogin.mdf;Integrated Security=True"
            );

            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Student (studentname, studentcity) VALUES (@sname, @scity)", con
            );

            cmd.Parameters.AddWithValue("@sname", S.studentname);
            cmd.Parameters.AddWithValue("@scity", S.studentcity);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }
    }
}