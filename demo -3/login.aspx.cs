using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.Cookies["userCookie"] != null)
            {
                string user = Request.Cookies["userCookies"]["username"];
                
            }
        }

    }

    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {

    }

    protected void submit_Click(object sender, EventArgs e)
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"D:\\RKU\\23SOECE11100_TANVEER\\demo -3\\App_Data\\Database.mdf\";Integrated Security=True";

        SqlConnection con = new SqlConnection(conStr);

        string query = "SELECT * FROM login WHERE username=@u AND password=@p";
        SqlCommand cmd = new SqlCommand(query, con);

        cmd.Parameters.AddWithValue("@u", txtuname.Text);
        cmd.Parameters.AddWithValue("@p", Txtpass.Text);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            //set cookies
            HttpCookie cookie = new HttpCookie("username cookie");
            cookie.Value = txtuname.Text;
            cookie.Expires = DateTime.Now.AddMinutes(1);
            Response.Cookies.Add(cookie);
            Response.Redirect("hello.aspx");


            //Response.Write("Login Successful");
        }
        else
        {
            Response.Write("Invalid Username or Password");
        }

        con.Close();
    }
}