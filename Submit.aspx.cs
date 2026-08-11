using System;
using System.Web.UI;

namespace Collage_Event_management_system
{
    public partial class Submit : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmitIdea_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                lblMessage.Text = "Event idea submitted successfully.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
        }
    }
}
