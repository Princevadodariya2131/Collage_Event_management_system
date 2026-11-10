using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Details : System.Web.UI.Page
    {
        private int IdeaId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadIdea();
        }

        private void LoadIdea()
        {
            DataTable ideas = DatabaseHelper.GetTable(
                "SELECT i.IdeaId, i.Title, i.Category, i.ShortDescription, i.Description, i.SubmittedByName, " +
                "(SELECT COUNT(*) FROM CE_IdeaVotes v WHERE v.IdeaId = i.IdeaId) AS VoteCount " +
                "FROM CE_Ideas i WHERE i.IdeaId = @Id AND i.Status = 'Approved'",
                new SqlParameter("@Id", SqlDbType.Int) { Value = IdeaId });

            if (ideas.Rows.Count == 0)
            {
                litTitle.Text = "Idea not found";
                litShortDescription.Text = "This idea may not exist or has not been approved yet.";
                btnVote.Enabled = false;
                return;
            }

            DataRow row = ideas.Rows[0];
            litTitle.Text = Server.HtmlEncode(Convert.ToString(row["Title"]));
            litCategory.Text = Server.HtmlEncode(Convert.ToString(row["Category"]));
            litShortDescription.Text = Server.HtmlEncode(Convert.ToString(row["ShortDescription"]));
            litDescription.Text = Server.HtmlEncode(Convert.ToString(row["Description"])).Replace("\r\n", "<br />").Replace("\n", "<br />");
            litSubmittedBy.Text = Server.HtmlEncode(Convert.ToString(row["SubmittedByName"]));
            litVoteCount.Text = Convert.ToString(row["VoteCount"]);
        }

        protected void btnVote_Click(object sender, EventArgs e)
        {
            if (Session["StudentEmail"] == null)
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (IdeaId <= 0)
                return;

            try
            {
                DatabaseHelper.Execute(
                    "INSERT INTO CE_IdeaVotes (IdeaId, StudentEmail) " +
                    "SELECT @Id, @Email WHERE EXISTS (SELECT 1 FROM CE_Ideas WHERE IdeaId = @Id AND Status = 'Approved')",
                    new SqlParameter("@Id", SqlDbType.Int) { Value = IdeaId },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) });

                lblMessage.Text = "Your vote has been recorded.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            catch (SqlException ex)
            {
                lblMessage.Text = (ex.Number == 2627 || ex.Number == 2601)
                    ? "You have already voted for this idea."
                    : "Your vote could not be saved. Please try again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }

            LoadIdea();
        }
    }
}
