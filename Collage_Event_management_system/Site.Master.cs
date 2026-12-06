using System;
using System.Web.UI;

namespace Collage_Event_management_system
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool loggedIn = Session["StudentEmail"] != null;
            bool adminLoggedIn = Session["IsAdmin"] != null;
            bool signedIn = loggedIn || adminLoggedIn;

            lnkLogin.Visible = !signedIn;
            lnkRegister.Visible = !signedIn;
            lnkDashboard.Visible = loggedIn;
            lnkProfile.Visible = loggedIn;
            lnkProfile.CssClass = "btn btn-secondary";
            lnkSubmit.Visible = loggedIn;
            lnkAdmin.Visible = !adminLoggedIn;
            lnkLogout.Visible = signedIn;

            // Highlight the Profile link while the student is on the profile page.
            if (loggedIn &&
                string.Equals(Request.AppRelativeCurrentExecutionFilePath, "~/Profile.aspx",
                    StringComparison.OrdinalIgnoreCase))
            {
                lnkProfile.CssClass = "btn btn-secondary is-active";
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Home.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
