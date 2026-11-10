using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Collage_Event_management_system
{
    public partial class Notifications : System.Web.UI.Page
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
                LoadNotifications();
        }

        private void LoadNotifications()
        {
            DataTable notifications = DatabaseHelper.GetTable(
                "SELECT TOP 50 NotificationId, Title, Message, IsRead, CreatedAt " +
                "FROM CE_Notifications WHERE StudentEmail = @Email ORDER BY CreatedAt DESC",
                new SqlParameter("@Email", SqlDbType.NVarChar, 254)
                { Value = Convert.ToString(Session["StudentEmail"]) });

            rptNotifications.DataSource = notifications;
            rptNotifications.DataBind();

            if (notifications.Rows.Count == 0)
                lblMessage.Text = "No notifications yet. Updates about your ideas will appear here.";
            else
                lblMessage.Text = "You have " + notifications.Select("IsRead = false").Length + " unread notification(s).";
        }

        protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "MarkRead")
                return;

            int notificationId;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out notificationId))
                return;

            DatabaseHelper.Execute(
                "UPDATE CE_Notifications SET IsRead = 1 WHERE NotificationId = @Id AND StudentEmail = @Email",
                new SqlParameter("@Id", SqlDbType.Int) { Value = notificationId },
                new SqlParameter("@Email", SqlDbType.NVarChar, 254)
                { Value = Convert.ToString(Session["StudentEmail"]) });

            LoadNotifications();
        }
    }
}
