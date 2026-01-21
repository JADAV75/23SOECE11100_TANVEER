using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class one_aspx : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Unnamed1_AdCreated(object sender, AdCreatedEventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string files = FileUpload1.FileName;
        string path = Server.MapPath("./FILES/") + files;
        FileUpload1.SaveAs(path);
        Label1.Text = "file uploaded";
    }

    protected void MultiView1_ActiveViewChanged(object sender, EventArgs e)
    {
      
    }

    protected void btn2_Click(object sender, EventArgs e)
    {
      
    }
}