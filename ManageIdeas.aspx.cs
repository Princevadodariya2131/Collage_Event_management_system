using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class ManageIdeas : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            lblMessage.Text = string.IsNullOrWhiteSpace(txtSearch.Text)
                ? "Showing all event ideas."
                : "Search applied for: " + Server.HtmlEncode(txtSearch.Text);
        }

        protected string GetStatusClass(string status)
        {
            if (string.IsNullOrWhiteSpace(status)) return "status";
            switch (status.Trim().ToLowerInvariant())
            {
                case "approved": return "status approved";
                case "pending": return "status pending";
                case "rejected": return "status rejected";
                default: return "status";
            }
        }

        protected void gvEventIdeas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditIdea")
                lblMessage.Text = "Edit selected idea: " + Server.HtmlEncode(Convert.ToString(e.CommandArgument));
            else if (e.CommandName == "DeleteIdea")
                lblMessage.Text = "Delete selected idea: " + Server.HtmlEncode(Convert.ToString(e.CommandArgument));
        }
    }
}
