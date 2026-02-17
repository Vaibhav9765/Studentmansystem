using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Project
{
    public partial class FeeStatement : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ToString());

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblmessage.Text = "";
            }
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtRegNo.Text))
            {
                lblmessage.Text = "Please enter Registration Number";
                return;
            }

            ShowFeeStatement();
        }

        private void ShowFeeStatement()
        {
            try
            {
                cn.Open();

                SqlCommand cmd = new SqlCommand("spShowFeeStatement", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Regno", txtRegNo.Text.Trim());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    lblmessage.Text = "";
                }
                else
                {
                    GridView1.DataSource = null;
                    GridView1.DataBind();
                    lblmessage.Text = "Registration Number Not Found";
                }
            }
            catch (Exception ex)
            {
                lblmessage.Text = ex.Message;
            }
            finally
            {
                cn.Close();
            }
        }

        protected void BtnClear_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = null;
            GridView1.DataBind();
            txtRegNo.Text = "";
            lblmessage.Text = "";
        }
    }
}
