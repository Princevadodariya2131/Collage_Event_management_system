using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentEmail"] == null)
            {
                RedirectToLogin();
                return;
            }

            if (!IsPostBack)
            {
                HideMessage();
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            DataTable students = DatabaseHelper.GetTable(
                "SELECT TOP 1 Id, StudentId, FullName, Username, Email, Phone, DateOfBirth, Gender, Department, Address " +
                "FROM Students WHERE Email = @Email ORDER BY Id",
                new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = GetStudentEmail() });

            if (students.Rows.Count == 0)
            {
                // The session points to a student who no longer exists.
                Session.Clear();
                RedirectToLogin();
                return;
            }

            DataRow row = students.Rows[0];

            hdnRecordId.Value = Convert.ToString(row["Id"]);
            txtStudentId.Text = Convert.ToString(row["StudentId"]);
            txtEmail.Text = Convert.ToString(row["Email"]);
            txtFullName.Text = Convert.ToString(row["FullName"]);
            txtUsername.Text = Convert.ToString(row["Username"]);
            txtPhone.Text = Convert.ToString(row["Phone"]);
            txtAddress.Text = Convert.ToString(row["Address"]);

            DateTime dateOfBirth;
            if (row["DateOfBirth"] != DBNull.Value &&
                DateTime.TryParse(Convert.ToString(row["DateOfBirth"]), out dateOfBirth))
            {
                txtDOB.Text = dateOfBirth.ToString("yyyy-MM-dd");
            }
            else
            {
                txtDOB.Text = "";
            }

            SelectValue(ddlGender, Convert.ToString(row["Gender"]));
            SelectValue(ddlDepartment, Convert.ToString(row["Department"]));

            UpdateSummary(row);
        }

        private void UpdateSummary(DataRow row)
        {
            string fullName = Convert.ToString(row["FullName"]);
            string department = Convert.ToString(row["Department"]);

            lblAvatarInitials.Text = BuildInitials(fullName);
            lblCardName.Text = Server.HtmlEncode(fullName);
            lblCardDepartment.Text = Server.HtmlEncode(
                string.IsNullOrWhiteSpace(department) ? "Student" : department);
            lblCardStudentId.Text = Server.HtmlEncode(Convert.ToString(row["StudentId"]));
            lblCardEmail.Text = Server.HtmlEncode(Convert.ToString(row["Email"]));
            lblCardUsername.Text = Server.HtmlEncode(Convert.ToString(row["Username"]));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            int recordId;
            if (!int.TryParse(hdnRecordId.Value, out recordId) || recordId <= 0)
            {
                ShowMessage("Your profile could not be found. Please sign in again.", false);
                return;
            }

            DateTime dateOfBirth;
            if (!DateTime.TryParse(txtDOB.Text, out dateOfBirth) ||
                dateOfBirth.Date >= DateTime.Today ||
                dateOfBirth.Year < 1900)
            {
                ShowMessage("Enter a valid date of birth in the past.", false);
                return;
            }

            string fullName = txtFullName.Text.Trim();
            string username = txtUsername.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string department = ddlDepartment.SelectedValue;

            if (fullName.Length > 100 || username.Length > 50 || phone.Length > 20 ||
                address.Length > 500 || gender.Length > 30 || department.Length > 100)
            {
                ShowMessage("One or more fields are too long. Please shorten them and try again.", false);
                return;
            }

            try
            {
                // Rows sharing this email belong to the same student (legacy duplicate
                // registrations), so only other students' usernames count as a clash.
                object duplicate = DatabaseHelper.Scalar(
                    "SELECT COUNT(*) FROM Students WHERE Username = @Username AND Id <> @Id AND Email <> @Email",
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = username },
                    new SqlParameter("@Id", SqlDbType.Int) { Value = recordId },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = GetStudentEmail() });

                if (Convert.ToInt32(duplicate) > 0)
                {
                    ShowMessage("That username is already in use. Please choose another one.", false);
                    return;
                }

                int updated = DatabaseHelper.Execute(
                    "UPDATE Students SET FullName = @FullName, Username = @Username, Phone = @Phone, " +
                    "DateOfBirth = @DateOfBirth, Gender = @Gender, Department = @Department, Address = @Address " +
                    "WHERE Id = @Id AND Email = @Email",
                    new SqlParameter("@FullName", SqlDbType.NVarChar, 100) { Value = fullName },
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = username },
                    new SqlParameter("@Phone", SqlDbType.NVarChar, 20) { Value = phone },
                    new SqlParameter("@DateOfBirth", SqlDbType.Date) { Value = dateOfBirth.Date },
                    new SqlParameter("@Gender", SqlDbType.NVarChar, 30) { Value = gender },
                    new SqlParameter("@Department", SqlDbType.NVarChar, 100) { Value = department },
                    new SqlParameter("@Address", SqlDbType.NVarChar, 500) { Value = address },
                    new SqlParameter("@Id", SqlDbType.Int) { Value = recordId },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = GetStudentEmail() });

                if (updated == 0)
                {
                    ShowMessage("Your profile could not be updated because the record no longer exists.", false);
                    return;
                }

                Session["StudentName"] = fullName;

                // Reload the saved record so the page always shows database values.
                LoadProfile();
                ShowMessage("Profile updated successfully.", true);
            }
            catch (SqlException)
            {
                ShowMessage("Your profile could not be saved because of a database error. Please try again.", false);
            }
            catch (Exception)
            {
                ShowMessage("Your profile could not be saved. Please try again.", false);
            }
        }

        private static void SelectValue(DropDownList list, string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                list.ClearSelection();
                return;
            }

            ListItem item = list.Items.FindByValue(value);
            if (item == null)
            {
                // Keep older or custom database values selectable.
                item = new ListItem(value, value);
                list.Items.Add(item);
            }

            list.ClearSelection();
            item.Selected = true;
        }

        private static string BuildInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName))
                return "ST";

            string[] parts = fullName.Trim().Split(
                new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);

            if (parts.Length == 0)
                return "ST";

            string initials = parts[0].Substring(0, 1);
            if (parts.Length > 1)
                initials += parts[parts.Length - 1].Substring(0, 1);

            return initials.ToUpperInvariant();
        }

        private string GetStudentEmail()
        {
            return Convert.ToString(Session["StudentEmail"]);
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = success
                ? "profile-message success"
                : "profile-message error";
        }

        private void HideMessage()
        {
            lblMessage.Text = "";
            lblMessage.CssClass = "profile-message";
        }

        private void RedirectToLogin()
        {
            Response.Redirect("Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
