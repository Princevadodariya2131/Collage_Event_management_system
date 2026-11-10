using System;
using System.Configuration;

namespace Collage_Event_management_system
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string expectedEmail = ConfigurationManager.AppSettings["AdminEmail"];
            string expectedPassword = ConfigurationManager.AppSettings["AdminPassword"];

            if (string.Equals(txtEmail.Text.Trim(), expectedEmail, StringComparison.OrdinalIgnoreCase) &&
                string.Equals(txtPassword.Text, expectedPassword, StringComparison.Ordinal))
            {
                Session["IsAdmin"] = true;
                Session["AdminEmail"] = expectedEmail;
                Response.Redirect("ManageIdeas.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            lblMessage.Text = "Invalid administrator credentials.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
