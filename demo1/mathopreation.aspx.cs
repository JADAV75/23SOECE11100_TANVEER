using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class mathopreation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btn1_Click(object sender, EventArgs e)
    {
        int no1 = Convert.ToInt32(t1.Text);
        int no2 = Convert.ToInt32(t2.Text);
        int r = no1 + no2;
        lBlable.Text = r.ToString();
       
    }


    protected void Button5_Click(object sender, EventArgs e)
    {

    }

    protected void btn1_Click1(object sender, EventArgs e)
    {
        int no1 = Convert.ToInt32(t1.Text);
        int no2 = Convert.ToInt32(t2.Text);
        int r = no1 + no2;
        lBlable.Text = r.ToString();
       
 
    }

    protected void btn2_Click(object sender, EventArgs e)
    {
        int no1 = Convert.ToInt32(t1.Text);
        int no2 = Convert.ToInt32(t2.Text);
        int r = no1 - no2;
        lBlable.Text = r.ToString();

    }


    protected void btn3_Click(object sender, EventArgs e)
    {

        int no1 = Convert.ToInt32(t1.Text);
        int no2 = Convert.ToInt32(t2.Text);
        int r = no1 * no2;
        lBlable.Text = r.ToString();

    }


    protected void btn4_Click(object sender, EventArgs e)
    {
        int no1 = Convert.ToInt32(t1.Text);
        int no2 = Convert.ToInt32(t2.Text);
        int r = no1 / no2;
        lBlable.Text = r.ToString();


    }
}