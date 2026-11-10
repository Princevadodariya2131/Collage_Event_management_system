using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class Browse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadIdeas();
        }

        private void LoadIdeas()
        {
            string category = Convert.ToString(Request.QueryString["category"]);
            string query = "SELECT i.IdeaId, i.Title, i.Category, i.ShortDescription, " +
                "(SELECT COUNT(*) FROM CE_IdeaVotes v WHERE v.IdeaId = i.IdeaId) AS VoteCount " +
                "FROM CE_Ideas i WHERE i.Status = 'Approved'";

            System.Collections.Generic.List<SqlParameter> parameters =
                new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(category))
            {
                query += " AND i.Category = @Category";
                parameters.Add(new SqlParameter("@Category", SqlDbType.NVarChar, 50)
                { Value = category.Trim() });
            }

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                query += " AND (i.Title LIKE @Search OR i.Category LIKE @Search OR i.ShortDescription LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", SqlDbType.NVarChar, 300)
                { Value = "%" + txtSearch.Text.Trim() + "%" });
            }

            query += " ORDER BY i.CreatedAt DESC";

            DataTable ideas = DatabaseHelper.GetTable(query, parameters.ToArray());
            rptIdeas.DataSource = ideas;
            rptIdeas.DataBind();

            if (ideas.Rows.Count == 0)
                lblMessage.Text = string.IsNullOrWhiteSpace(category)
                    ? "No approved ideas found yet."
                    : "No approved ideas found in the " + Server.HtmlEncode(category) + " category.";
            else
                lblMessage.Text = string.IsNullOrWhiteSpace(category)
                    ? ""
                    : "Showing ideas in the " + Server.HtmlEncode(category) + " category.";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadIdeas();
        }

        protected void rptIdeas_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Vote")
                return;

            if (Session["StudentEmail"] == null)
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            int ideaId;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out ideaId))
                return;

            string voteMessage;
            System.Drawing.Color messageColor;

            try
            {
                int saved = DatabaseHelper.Execute(
                    "INSERT INTO CE_IdeaVotes (IdeaId, StudentEmail) " +
                    "SELECT @IdeaId, @Email WHERE EXISTS (SELECT 1 FROM CE_Ideas WHERE IdeaId = @IdeaId AND Status = 'Approved')",
                    new SqlParameter("@IdeaId", SqlDbType.Int) { Value = ideaId },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) });

                if (saved == 0)
                {
                    voteMessage = "This idea is no longer available for voting.";
                    messageColor = System.Drawing.Color.Red;
                }
                else
                {
                    voteMessage = "Your vote has been recorded.";
                    messageColor = System.Drawing.Color.Green;
                }
            }
            catch (SqlException ex)
            {
                voteMessage = (ex.Number == 2627 || ex.Number == 2601)
                    ? "You have already voted for this idea."
                    : "The vote could not be saved. Please try again.";
                messageColor = System.Drawing.Color.Red;
            }

            LoadIdeas();
            lblMessage.Text = voteMessage;
            lblMessage.ForeColor = messageColor;
        }
    }
}
