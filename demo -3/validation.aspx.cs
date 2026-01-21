using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class validation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        ValidationSettings.UnobtrusiveValidationMode =
            UnobtrusiveValidationMode.None;
    }

    protected void cvMobile_ServerValidate(
        object source,
        ServerValidateEventArgs args)
    {
        args.IsValid =
            args.Value.Length == 10 &&
            long.TryParse(args.Value, out _);
    }
}
