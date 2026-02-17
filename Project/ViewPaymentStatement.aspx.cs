using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Project
{
    public partial class ViewPaymentStatement : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["Userconn"].ToString());
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string RegNo;
                if (Session["RegNo"]!=null && Session["Name"]!=null)
                {
                    RegNo = Session["RegNo"].ToString();
                    lblName.Text = "Student Name :"+ Session["Name"].ToString();
                }
                ShowStatemnt();

            }
            catch (SqlException ex)
            {

                lblName.Text = ex.Message;
            }

        }

        private void ShowStatemnt()
        {
            try
            {
                cn.Open();
                if (Session["RegNo"] != null)

                {
                    SqlCommand cmd = new SqlCommand("select * from tblFeeTransaction2 where RegNo=" + Session["RegNo"].ToString(), cn);
                    if (Session["Name"] != null && Session["Course"].ToString() != null)lblName.Text ="Student Name :"+ Session["Name"].ToString() + "</br> Course :"+ Session["Course"].ToString();
                    SqlDataReader dr = cmd.ExecuteReader();
                   GridView1.DataSource = dr;
                    GridView1.DataBind();
                    dr.Close();

                
                }
                else
                {
                    lblName.Text = "Reg no NOT Found";
                }

            }
            catch (SqlException ex)
            {

                lblName.Text = ex.Message;
            }
        }
    }
}