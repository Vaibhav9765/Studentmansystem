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
    public partial class ViewdeuStudent : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["Userconn"].ToString());
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string RegNo;
                if (Session["RegNo"] != null && Session["Name"] != null) 
                {
                    RegNo=Session["RegNo"].ToString();
                    lblStudent.Text="Student Name:" + Session["Name"].ToString();
                }
              
                ShowDeuAmount();

            }
            catch (SqlException ex)
            {

                lblStudent.Text = ex.Message;
            }

        }

        private void ShowDeuAmount()
        {
            try
            {
              
                cn.Open();
             //  string query = "SELECT * FROM TblStudents WHERE RegNo = @RegNo";
              //  SqlCommand cmd = new SqlCommand(query, cn);
               
              //  cmd.Parameters.AddWithValue("@RegNo", RegNo);
                 SqlCommand cmd = new SqlCommand("Select * from TblStudents where RegNo=" + Session["RegNo"].ToString(), cn);
                SqlDataReader dr    = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblStudent.Text = " :" + Session["Name"].ToString();
                    lblfinalfee.Text = " :" + dr["FinalFee"].ToString();
                    lblFeePaid.Text = ":" + dr["FeePaid"].ToString();
                    double dueAmount = Convert.ToDouble(dr["FinalFee"]) - Convert.ToDouble(dr["FeePaid"].ToString());
                    lblDeu.Text = " :" + dueAmount;
                }
                else
                {
                    lblStudent.Text = "Reg No is Not Found";
                }
                cn.Close();

            }
            catch (SqlException ex)
            {
                lblStudent.Text = ex.Message;
                
            }
         
 
        }
    }
}