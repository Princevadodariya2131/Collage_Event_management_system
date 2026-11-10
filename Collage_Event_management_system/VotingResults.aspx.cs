using System;
using System.Data;

namespace Collage_Event_management_system
{
    public partial class VotingResults : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataTable results = DatabaseHelper.GetTable(
                    "SELECT i.IdeaId, i.Title, i.Category, COUNT(v.VoteId) AS VoteCount " +
                    "FROM CE_Ideas i LEFT JOIN CE_IdeaVotes v ON v.IdeaId = i.IdeaId " +
                    "WHERE i.Status = 'Approved' GROUP BY i.IdeaId, i.Title, i.Category " +
                    "ORDER BY COUNT(v.VoteId) DESC, i.Title");

                rptResults.DataSource = results;
                rptResults.DataBind();

                if (results.Rows.Count == 0)
                    lblMessage.Text = "Voting results will appear after ideas are approved.";
            }
        }
    }
}
