using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Project
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] != null)
            {
                lblmessage.Text = "Welcome : " + Session["Name"].ToString();
            }

        }
        protected void btnViewDeuAmount_Click(object sender, EventArgs e)
        {
            Response.Redirect("FeeStatement.aspx");
        }

        protected void btnViewPaymentStatement_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminViewfeeStatement.aspx");

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ShowStudent.aspx");
        }

        protected void Registercourse_Click(object sender, EventArgs e)
        {
            Response.Redirect("Registercourse.aspx");
        }
    }
}