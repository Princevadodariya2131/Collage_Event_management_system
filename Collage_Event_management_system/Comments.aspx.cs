using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class Comments : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadIdeas();
                LoadComments();
            }
        }

        private void LoadIdeas()
        {
            DataTable ideas = DatabaseHelper.GetTable(
                "SELECT IdeaId, Title FROM CE_Ideas WHERE Status = 'Approved' ORDER BY Title");
            ddlIdea.DataSource = ideas;
            ddlIdea.DataTextField = "Title";
            ddlIdea.DataValueField = "IdeaId";
            ddlIdea.DataBind();
            ddlIdea.Items.Insert(0, new ListItem("Select an idea", ""));
        }

        private void LoadComments()
        {
            DataTable comments = DatabaseHelper.GetTable(
                "SELECT TOP 50 c.StudentName, c.CommentText, c.CreatedAt, i.Title " +
                "FROM CE_Comments c INNER JOIN CE_Ideas i ON i.IdeaId = c.IdeaId " +
                "WHERE i.Status = 'Approved' ORDER BY c.CreatedAt DESC");
            rptComments.DataSource = comments;
            rptComments.DataBind();
        }

        protected void btnAddComment_Click(object sender, EventArgs e)
        {
            if (Session["StudentEmail"] == null)
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            int ideaId;
            if (!Page.IsValid || !int.TryParse(ddlIdea.SelectedValue, out ideaId))
            {
                lblMessage.Text = "Please select an approved idea.";
                return;
            }

            try
            {
                DatabaseHelper.Execute(
                    "INSERT INTO CE_Comments (IdeaId, StudentEmail, StudentName, CommentText, CreatedAt) " +
                    "SELECT @IdeaId, @Email, @Name, @Comment, GETDATE() " +
                    "WHERE EXISTS (SELECT 1 FROM CE_Ideas WHERE IdeaId = @IdeaId AND Status = 'Approved')",
                    new SqlParameter("@IdeaId", SqlDbType.Int) { Value = ideaId },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) },
                    new SqlParameter("@Name", SqlDbType.NVarChar, 100) { Value = Convert.ToString(Session["StudentName"]) },
                    new SqlParameter("@Comment", SqlDbType.NVarChar, 1000) { Value = txtComment.Text.Trim() });

                txtComment.Text = "";
                lblMessage.Text = "Your feedback was posted.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
                LoadComments();
            }
            catch (SqlException)
            {
                lblMessage.Text = "The comment could not be saved. Please try again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
