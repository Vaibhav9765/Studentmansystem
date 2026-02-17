using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Project
{
    public partial class ForgetPassword : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["Userconn"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ClearAll();
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection cn = new SqlConnection(cs))
            {
                try
                {
                    string query = @"
                    UPDATE TblUsers
                    SET password = @Password
                    WHERE LTRIM(RTRIM(Userid)) = LTRIM(RTRIM(@UserId))
                    AND LTRIM(RTRIM(SecurityQuest)) = LTRIM(RTRIM(@Question))
                    AND LOWER(LTRIM(RTRIM(Answer))) = LOWER(LTRIM(RTRIM(@Answer)))";

                    using (SqlCommand cmd = new SqlCommand(query, cn))
                    {
                        cmd.Parameters.AddWithValue("@UserId", txtUserName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Question", DropDownQuestion.SelectedValue.Trim());
                        cmd.Parameters.AddWithValue("@Answer", txtAnswer.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text.Trim());

                        cn.Open();
                        int rows = cmd.ExecuteNonQuery();
                        if (rows > 0)
                        {
                            Session["SuccessMessage"] = "Password Reset Successfully ✔ Please Login.";

                            Response.Redirect("Default.aspx");
                        }

                        else
                        {
                            lblMessage.Text = "Invalid Username / Question / Answer!";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearAll();
        }

        private void ClearAll()
        {
            txtUserName.Text = "";
            txtAnswer.Text = "";
            txtNewPassword.Text = "";
            DropDownQuestion.SelectedIndex = 0;
            lblMessage.Text = "";
        }
    }
}
