using System;
using System.Data;
using System.Data.SqlClient;

namespace Collage_Event_management_system
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                lblMessage.Text = "";
        }

        protected void btnCreateAccount_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            DateTime dateOfBirth;
            if (!DateTime.TryParse(txtDOB.Text, out dateOfBirth) ||
                dateOfBirth.Date >= DateTime.Today)
            {
                ShowMessage("Enter a valid date of birth in the past.", false);
                return;
            }

            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ShowMessage("Passwords do not match.", false);
                return;
            }

            string email = txtEmail.Text.Trim().ToLowerInvariant();
            string username = txtUsername.Text.Trim();
            string studentId = txtStudentId.Text.Trim();

            try
            {
                object duplicate = DatabaseHelper.Scalar(
                    "SELECT COUNT(*) FROM Students WHERE Email = @Email OR Username = @Username OR StudentId = @StudentId",
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = email },
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = username },
                    new SqlParameter("@StudentId", SqlDbType.NVarChar, 50) { Value = studentId });

                if (Convert.ToInt32(duplicate) > 0)
                {
                    ShowMessage("Email, username, or student ID is already registered.", false);
                    return;
                }

                string passwordHash = PasswordHelper.HashPassword(txtPassword.Text);

                DatabaseHelper.Execute(
                    "INSERT INTO Students (FullName, Username, Email, Phone, DateOfBirth, Gender, Department, StudentId, Address, Password) " +
                    "VALUES (@FullName, @Username, @Email, @Phone, @DateOfBirth, @Gender, @Department, @StudentId, @Address, @Password)",
                    new SqlParameter("@FullName", SqlDbType.NVarChar, 100) { Value = txtFullName.Text.Trim() },
                    new SqlParameter("@Username", SqlDbType.NVarChar, 50) { Value = username },
                    new SqlParameter("@Email", SqlDbType.NVarChar, 254) { Value = email },
                    new SqlParameter("@Phone", SqlDbType.NVarChar, 20) { Value = txtPhone.Text.Trim() },
                    new SqlParameter("@DateOfBirth", SqlDbType.Date) { Value = dateOfBirth.Date },
                    new SqlParameter("@Gender", SqlDbType.NVarChar, 30) { Value = ddlGender.SelectedValue },
                    new SqlParameter("@Department", SqlDbType.NVarChar, 100) { Value = ddlDepartment.SelectedValue },
                    new SqlParameter("@StudentId", SqlDbType.NVarChar, 50) { Value = studentId },
                    new SqlParameter("@Address", SqlDbType.NVarChar, 500) { Value = txtAddress.Text.Trim() },
                    new SqlParameter("@Password", SqlDbType.NVarChar, 200) { Value = passwordHash });

                ShowMessage("Account created successfully. You can now sign in.", true);
                ClearForm();
            }
            catch (SqlException)
            {
                ShowMessage("The account could not be saved. Check the database setup and required fields.", false);
            }
        }

        private void ClearForm()
        {
            txtFullName.Text = "";
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtDOB.Text = "";
            ddlGender.SelectedIndex = 0;
            ddlDepartment.SelectedIndex = 0;
            txtStudentId.Text = "";
            txtAddress.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = success
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Red;
        }
    }
}
