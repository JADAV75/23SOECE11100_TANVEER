using System.Web.Mvc;
using System.Web.Routing;
using WebApplication1;

namespace mvc   // ⚠️ make sure this matches YOUR project namespace
{
    public class MvcApplication : System.Web.HttpApplication
    {
        protected void Application_Start()
        {
            AreaRegistration.RegisterAllAreas();
            RouteConfig.RegisterRoutes(RouteTable.Routes);
        }
    }
}
