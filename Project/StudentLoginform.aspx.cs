using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Project
{
    public partial class StudentLoginform : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtRegNo.Text = string.Empty;
                txtPassword.Text = string.Empty;
                lblMessage.Text = string.Empty;

                // ✅ SHOW SUCCESS MESSAGE FROM StuForgetPass
                if (Session["StudentSuccessMessage"] != null)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = Session["StudentSuccessMessage"].ToString();
                    Session["StudentSuccessMessage"] = null;
                }
            }

            // Always clear password field for security
            txtPassword.Attributes["value"] = "";
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            if (string.IsNullOrWhiteSpace(txtRegNo.Text) ||
                string.IsNullOrWhiteSpace(txtPassword.Text))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Registration Number and Password are required.";
                return;
            }

            ValidateUser();
        }

        private void ValidateUser()
        {
            try
            {
                cn.Open();

                SqlCommand cmd = new SqlCommand("spStudentsLoginTblStudents", cn);
                cmd.CommandType = CommandType.StoredProcedure;

                int regNo = Convert.ToInt32(txtRegNo.Text.Trim());

                cmd.Parameters.Add("@RegNo", SqlDbType.Int).Value = regNo;
                cmd.Parameters.Add("@Password", SqlDbType.NVarChar, 50)
                    .Value = txtPassword.Text.Trim();

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["RegNo"] = txtRegNo.Text.Trim();
                    Session["Name"] = dr["Name"].ToString();
                    Session["Course"] = dr["Course"].ToString();

                    dr.Close();
                    cn.Close();

                    Response.Redirect("Welcome.aspx");
                }
                else
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Invalid Credentials! Please try again.";
                    txtPassword.Text = "";
                }

                dr.Close();
                cn.Close();
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Login error: " + ex.Message;
            }
        }

        protected void BtnReg_Click(object sender, EventArgs e)
        {
            Response.Redirect("StuForgetPass.aspx");
        }
    }
}
