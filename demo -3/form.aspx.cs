using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class form : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {


    }

    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {
        {
            int count = 0;

            if (ViewState["count"] != null)
            {
                count = (int)ViewState["count"];
            }

            count++;
            ViewState["count"] = count;

            lbviewstate.Text = "Text changed " + count + " times";
        }

    }

    protected void HiddenField1_ValueChanged(object sender, EventArgs e)
    {
        HiddenField1.Value = "56";
        lblHidden.Text = "Hidden Field Value: " + HiddenField1.Value;
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        HttpCookie ck = new HttpCookie("MyCookie");
        ck.Value = TextBox2.Text;
        ck.Expires = DateTime.Now.AddDays(1);
        Response.Cookies.Add(ck);

        Label4.Text = "Cookie Created: " + ck.Value;
    }

    protected void Button3_Click(object sender, EventArgs e)
    {
        {
            if (Request.Cookies["MyCookie"] != null)
            {
                HttpCookie ck = new HttpCookie("MyCookie");
                ck.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(ck);

                Label4.Text = "Cookie Deleted";
            }
        }
    }
}