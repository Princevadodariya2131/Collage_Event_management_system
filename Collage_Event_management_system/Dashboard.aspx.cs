using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentEmail"] == null)
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
                LoadDashboard();
        }

        private void LoadDashboard()
        {
            lblTotalIdeas.Text = Convert.ToString(DatabaseHelper.Scalar(
                "SELECT COUNT(*) FROM CE_Ideas"));

            lblTotalVotes.Text = Convert.ToString(DatabaseHelper.Scalar(
                "SELECT COUNT(*) FROM CE_IdeaVotes"));

            lblApprovedIdeas.Text = Convert.ToString(DatabaseHelper.Scalar(
                "SELECT COUNT(*) FROM CE_Ideas WHERE Status = 'Approved'"));

            lblMyIdeas.Text = Convert.ToString(DatabaseHelper.Scalar(
                "SELECT COUNT(*) FROM CE_Ideas WHERE SubmittedByEmail = @Email",
                new SqlParameter("@Email", SqlDbType.NVarChar, 254)
                { Value = Convert.ToString(Session["StudentEmail"]) }));
        }
    }
}
