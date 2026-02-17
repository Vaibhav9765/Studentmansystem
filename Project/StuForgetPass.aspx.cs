using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Project
{
    public partial class StuForgetPass : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtName.Text = "";
                txtEmail.Text = "";
                txtNewPassword.Text = "";
                lblMessage.Text = "";
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            try
            {
                cn.Open();

                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM TblStudents WHERE Name=@Name AND EmailId=@Email",
                    cn);

                checkCmd.Parameters.Add("@Name", System.Data.SqlDbType.NVarChar, 100)
                    .Value = txtName.Text.Trim();

                checkCmd.Parameters.Add("@Email", System.Data.SqlDbType.NVarChar, 150)
                    .Value = txtEmail.Text.Trim();

                int count = (int)checkCmd.ExecuteScalar();

                if (count > 0)
                {
                    SqlCommand updateCmd = new SqlCommand(
                        "UPDATE TblStudents SET Password=@Password WHERE Name=@Name AND EmailId=@Email",
                        cn);

                    updateCmd.Parameters.Add("@Password", System.Data.SqlDbType.NVarChar, 100)
                        .Value = txtNewPassword.Text.Trim();

                    updateCmd.Parameters.Add("@Name", System.Data.SqlDbType.NVarChar, 100)
                        .Value = txtName.Text.Trim();

                    updateCmd.Parameters.Add("@Email", System.Data.SqlDbType.NVarChar, 150)
                        .Value = txtEmail.Text.Trim();

                    updateCmd.ExecuteNonQuery();

                    // ✅ Store success message in Session
                    Session["StudentSuccessMessage"] =
                        "Password Updated Successfully ✔ Please Login.";

                    // ✅ Redirect to Student Login page
                    Response.Redirect("StudentLoginform.aspx");
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Invalid Name or Email!";
                }
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error: " + ex.Message;
            }
            finally
            {
                cn.Close();
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtNewPassword.Text = "";
            lblMessage.Text = "";
        }
    }
}
