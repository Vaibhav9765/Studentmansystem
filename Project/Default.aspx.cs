using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Project
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ToString()
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtUserId.Text = "";

                // ✅ SHOW SUCCESS MESSAGE FROM FORGET PASSWORD
                if (Session["SuccessMessage"] != null)
                {
                    lblmessage.Text = Session["SuccessMessage"].ToString();
                    lblmessage.ForeColor = System.Drawing.Color.Green;
                    Session["SuccessMessage"] = null;
                }
            }

            // Always clear password field
            txtPassword.Attributes["value"] = "";
        }

        private bool ValidatorUser(string uid, string pwd)
        {
            try
            {
                cn.Open();

                SqlCommand cmd = new SqlCommand("spLoginTblUsers", cn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@UserId", uid);
                cmd.Parameters.AddWithValue("@password", pwd);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["Name"] = dr["Name"].ToString();
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (SqlException ex)
            {
                lblmessage.Text = ex.Message;
                return false;
            }
            finally
            {
                cn.Close();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string userid = txtUserId.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(userid) ||
                string.IsNullOrWhiteSpace(password))
            {
                lblmessage.Text = "User ID and Password are required";
                lblmessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            bool isValid = ValidatorUser(userid, password);

            if (isValid)
            {
                Response.Redirect("AdminWelcome.aspx");
            }
            else
            {
                lblmessage.Text = "Invalid User ID or Password";
                lblmessage.ForeColor = System.Drawing.Color.Red;
                txtPassword.Text = "";
                txtPassword.Attributes["value"] = "";
            }
        }

        protected void BtnSign_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}
