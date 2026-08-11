using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Collage_Event_management_system
{
    public partial class Register : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;


    string s = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        void clear()
        {
            txtFullName.Text = "";
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtDOB.Text = "";
            ddlGender.SelectedIndex = -1;
            ddlDepartment.SelectedIndex = -1;
            txtStudentId.Text = "";
            txtAddress.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }

        protected void btnCreateAccount_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                getcon();

                cmd = new SqlCommand("insert into Students(FullName, Username, Email, Phone, DateOfBirth, Gender, Department, StudentId, Address, Password) values('" + txtFullName.Text + "','"+ txtUsername.Text + "','" + txtEmail.Text + "','"+ txtPhone.Text + "','" + txtDOB.Text + "','" + ddlGender.SelectedValue + "','" + ddlDepartment.SelectedValue + "','" + txtStudentId.Text + "','" + txtAddress.Text + "','"+ txtPassword.Text + "')", con);

                cmd.ExecuteNonQuery();

                lblMessage.Text = "Account created successfully. You can now sign in.";
                lblMessage.ForeColor = System.Drawing.Color.Green;

                clear();

                con.Close();
            }
        }
    }


}

