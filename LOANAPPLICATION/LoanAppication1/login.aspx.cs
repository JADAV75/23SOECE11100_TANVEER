using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void signin_Click(object sender, EventArgs e)
    {
     
        Session["email"] = txtemail.Text;
        Response.Redirect("homepage1.aspx");
    }

    protected void reset_Click(object sender, EventArgs e)
    {
        txtemail.Text = "";
        txtpassword.Text = "";
    }
}