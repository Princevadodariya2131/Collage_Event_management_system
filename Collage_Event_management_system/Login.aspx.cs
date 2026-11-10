using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                lblMessage.Text = "";
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtEmail.Text.Trim().ToLowerInvariant();
            string password = txtPassword.Text;

            DataTable students = DatabaseHelper.GetTable(
                "SELECT TOP 1 StudentId, FullName, Email, Password FROM Students WHERE Email = @Email",
                new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = email });

            if (students.Rows.Count == 1 &&
                PasswordHelper.VerifyPassword(password,
                    Convert.ToString(students.Rows[0]["Password"])))
            {
                string savedPassword = Convert.ToString(students.Rows[0]["Password"]);
                if (!savedPassword.StartsWith("PBKDF2$", StringComparison.Ordinal))
                {
                    DatabaseHelper.Execute(
                        "UPDATE Students SET Password = @Password WHERE Email = @Email",
                        new SqlParameter("@Password", SqlDbType.NVarChar, 200)
                        { Value = PasswordHelper.HashPassword(password) },
                        new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = email });
                }

                Session["StudentId"] = Convert.ToString(students.Rows[0]["StudentId"]);
                Session["StudentName"] = Convert.ToString(students.Rows[0]["FullName"]);
                Session["StudentEmail"] = Convert.ToString(students.Rows[0]["Email"]);
                Session["IsAdmin"] = null;

                Response.Redirect("Dashboard.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            lblMessage.Text = "Invalid email or password.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
