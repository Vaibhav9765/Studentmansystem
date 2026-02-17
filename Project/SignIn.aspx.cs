using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Project
{
    public partial class SignIn : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblmessage.Text = string.Empty;
            }
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            try
            {
                cn.Open();

                // ✅ Check if UserId already exists
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM TblUsers WHERE UserId = @UserId", cn);

                checkCmd.Parameters.AddWithValue("@UserId", txtUserId.Text.Trim());

                int count = (int)checkCmd.ExecuteScalar();

                if (count > 0)
                {
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    lblmessage.Text = "User ID already exists!";
                    return;
                }

                // ✅ Insert Query
                string query = @"INSERT INTO TblUsers
                                (UserId, Password, Name, SecurityQuest, Answer)
                                VALUES
                                (@UserId, @Password, @Name, @SecurityQuest, @Answer)";

                SqlCommand cmd = new SqlCommand(query, cn);

                cmd.Parameters.AddWithValue("@UserId", txtUserId.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtpassword.Text.Trim());
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@SecurityQuest", DropDownList1.SelectedValue.Trim());
                cmd.Parameters.AddWithValue("@Answer", txtAnswer.Text.Trim());

                int result = cmd.ExecuteNonQuery();

                if (result == 1)
                {
                    // ✅ Store success message in Session
                    Session["SuccessMessage"] = "Registration Successful ✔ Please Login.";

                    // ✅ Redirect to Login page
                    Response.Redirect("Default.aspx");
                }
                else
                {
                    lblmessage.ForeColor = System.Drawing.Color.Red;
                    lblmessage.Text = "Something went wrong.";
                }
            }
            catch (Exception ex)
            {
                lblmessage.ForeColor = System.Drawing.Color.Red;
                lblmessage.Text = ex.Message;
            }
            finally
            {
                cn.Close();
            }
        }

        protected void BtnClear_Click(object sender, EventArgs e)
        {
            ClearFields();
            lblmessage.Text = string.Empty;
        }

        private void ClearFields()
        {
            txtUserId.Text = string.Empty;
            txtpassword.Text = string.Empty;
            txtName.Text = string.Empty;
            txtAnswer.Text = string.Empty;
            DropDownList1.SelectedIndex = 0;
        }
    }
}
