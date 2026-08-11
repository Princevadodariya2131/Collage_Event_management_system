using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            // Temporary login functionality
            // Database authentication will be added later.

            if (Page.IsValid)
            {
                lblMessage.Text = "Login successful.";
                lblMessage.ForeColor = System.Drawing.Color.Green;

                Response.Redirect("Dashboard.aspx");
            }
        }
    }
}