using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Submit : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentEmail"] == null)
            {
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
        }

        protected void btnSubmitIdea_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            try
            {
                DatabaseHelper.Execute(
                    "INSERT INTO CE_Ideas (Title, Category, ShortDescription, Description, SubmittedByEmail, SubmittedByName, Status, CreatedAt) " +
                    "VALUES (@Title, @Category, @ShortDescription, @Description, @Email, @Name, 'Pending', GETDATE())",
                    new SqlParameter("@Title", SqlDbType.NVarChar, 150) { Value = txtEventTitle.Text.Trim() },
                    new SqlParameter("@Category", SqlDbType.NVarChar, 50) { Value = ddlCategory.SelectedValue },
                    new SqlParameter("@ShortDescription", SqlDbType.NVarChar, 300) { Value = txtShortDescription.Text.Trim() },
                    new SqlParameter("@Description", SqlDbType.NVarChar, -1) { Value = txtDetailedDescription.Text.Trim() },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) },
                    new SqlParameter("@Name", SqlDbType.NVarChar, 100) { Value = Convert.ToString(Session["StudentName"]) });

                try
                {
                    DatabaseHelper.Execute(
                        "INSERT INTO CE_Notifications (StudentEmail, Title, Message, IsRead, CreatedAt) " +
                        "VALUES (@Email, @Title, @Message, 0, GETDATE())",
                        new SqlParameter("@Email", SqlDbType.NVarChar, 254)
                        { Value = Convert.ToString(Session["StudentEmail"]) },
                        new SqlParameter("@Title", SqlDbType.NVarChar, 150)
                        { Value = "Idea submitted" },
                        new SqlParameter("@Message", SqlDbType.NVarChar, 1000)
                        { Value = "Your idea was submitted and is waiting for administrator review." });
                }
                catch (SqlException)
                {
                    // The idea is saved even if a notification cannot be created.
                }

                lblMessage.Text = "Your idea was submitted for review.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
                txtEventTitle.Text = "";
                txtShortDescription.Text = "";
                txtDetailedDescription.Text = "";
                ddlCategory.SelectedIndex = 0;
            }
            catch (SqlException)
            {
                lblMessage.Text = "The idea could not be saved. Run Database/Setup.sql and try again.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
