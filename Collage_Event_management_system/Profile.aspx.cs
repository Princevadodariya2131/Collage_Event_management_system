using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Profile : System.Web.UI.Page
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
                LoadProfile();
        }

        private void LoadProfile()
        {
            DataTable students = DatabaseHelper.GetTable(
                "SELECT FullName, Username, Email, Phone, Address FROM Students WHERE Email = @Email",
                new SqlParameter("@Email", SqlDbType.NVarChar, 254)
                { Value = Convert.ToString(Session["StudentEmail"]) });

            if (students.Rows.Count == 0)
            {
                Session.Clear();
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            DataRow row = students.Rows[0];
            txtFullName.Text = Convert.ToString(row["FullName"]);
            txtUsername.Text = Convert.ToString(row["Username"]);
            txtPhone.Text = Convert.ToString(row["Phone"]);
            txtAddress.Text = Convert.ToString(row["Address"]);
            lblEmail.Text = "Email: " + Server.HtmlEncode(Convert.ToString(row["Email"]));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            try
            {
                object duplicate = DatabaseHelper.Scalar(
                    "SELECT COUNT(*) FROM Students WHERE Username = @Username AND Email <> @Email",
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = txtUsername.Text.Trim() },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) });

                if (Convert.ToInt32(duplicate) > 0)
                {
                    lblMessage.Text = "That username is already in use.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                DatabaseHelper.Execute(
                    "UPDATE Students SET FullName = @Name, Username = @Username, Phone = @Phone, Address = @Address WHERE Email = @Email",
                    new SqlParameter("@Name", SqlDbType.NVarChar, 100) { Value = txtFullName.Text.Trim() },
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = txtUsername.Text.Trim() },
                    new SqlParameter("@Phone", SqlDbType.NVarChar, 20) { Value = txtPhone.Text.Trim() },
                    new SqlParameter("@Address", SqlDbType.NVarChar, 500) { Value = txtAddress.Text.Trim() },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = Convert.ToString(Session["StudentEmail"]) });

                Session["StudentName"] = txtFullName.Text.Trim();
                lblMessage.Text = "Profile updated successfully.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            catch (SqlException)
            {
                lblMessage.Text = "Profile could not be updated. Please check your details.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
