using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class ManageIdeas : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IsAdmin"] == null)
            {
                Response.Redirect("AdminLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
                LoadIdeas();
        }

        private void LoadIdeas()
        {
            string query = "SELECT IdeaId, Title AS Idea, Category, Status FROM CE_Ideas";
            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                query += " WHERE Title LIKE @Search OR Category LIKE @Search OR Status LIKE @Search";
            query += " ORDER BY CreatedAt DESC";

            DataTable ideas;
            if (string.IsNullOrWhiteSpace(txtSearch.Text))
                ideas = DatabaseHelper.GetTable(query);
            else
                ideas = DatabaseHelper.GetTable(query,
                    new SqlParameter("@Search", SqlDbType.NVarChar, 200)
                    { Value = "%" + txtSearch.Text.Trim() + "%" });

            gvEventIdeas.DataSource = ideas;
            gvEventIdeas.DataBind();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadIdeas();
        }

        protected string GetStatusClass(string status)
        {
            switch ((status ?? "").Trim().ToLowerInvariant())
            {
                case "approved": return "status approved";
                case "rejected": return "status rejected";
                default: return "status pending";
            }
        }

        protected void gvEventIdeas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int ideaId;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out ideaId))
                return;

            if (e.CommandName == "ApproveIdea" || e.CommandName == "RejectIdea")
            {
                string newStatus = e.CommandName == "ApproveIdea" ? "Approved" : "Rejected";

                DatabaseHelper.Execute(
                    "UPDATE CE_Ideas SET Status = @Status WHERE IdeaId = @Id; " +
                    "INSERT INTO CE_Notifications (StudentEmail, Title, Message, IsRead, CreatedAt) " +
                    "SELECT SubmittedByEmail, @Title, @Message, 0, GETDATE() " +
                    "FROM CE_Ideas WHERE IdeaId = @Id",
                    new SqlParameter("@Status", SqlDbType.NVarChar, 20) { Value = newStatus },
                    new SqlParameter("@Title", SqlDbType.NVarChar, 150) { Value = "Idea " + newStatus.ToLowerInvariant() },
                    new SqlParameter("@Message", SqlDbType.NVarChar, 1000) { Value = "Your submitted idea status is now " + newStatus.ToLowerInvariant() + "." },
                    new SqlParameter("@Id", SqlDbType.Int) { Value = ideaId });

                lblMessage.Text = "Idea status updated to " + newStatus + ".";
            }
            else if (e.CommandName == "DeleteIdea")
            {
                DatabaseHelper.Execute(
                    "DELETE FROM CE_IdeaVotes WHERE IdeaId = @Id; " +
                    "DELETE FROM CE_Comments WHERE IdeaId = @Id; " +
                    "DELETE FROM CE_Ideas WHERE IdeaId = @Id",
                    new SqlParameter("@Id", SqlDbType.Int) { Value = ideaId });

                lblMessage.Text = "Idea deleted.";
            }

            LoadIdeas();
        }
    }
}
