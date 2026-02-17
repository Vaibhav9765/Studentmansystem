using System;

namespace Project
{
    public partial class Welcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Name"] != null)
                {
                    lblmessage.Text = "Welcome : " + Session["Name"].ToString();
                }
                else
                {
                    // Redirect to login if session expired
                    Response.Redirect("StudentLoginform.aspx");
                }
            }
        }

        protected void btnDetails_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewProfile.aspx");
        }

        protected void btnDeu_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewdeuStudent.aspx");
        }

        protected void btnFees_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewPaymentStatement.aspx");
        }

        // ✅ LOGOUT HANDLER (NEW)
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            // Optional: prevent back navigation after logout
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            Response.Redirect("StudentLoginform.aspx");
        }
    }
}
