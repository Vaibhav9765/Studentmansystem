using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Project
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        SqlConnection cn =
            new SqlConnection(ConfigurationManager.ConnectionStrings["Userconn"].ToString());

        protected void Page_Load(object sender, EventArgs e)
        {
            // nothing needed here
        }

        // ============================
        // SHOW STUDENT FEE DETAILS
        // ============================
        protected void BtnShow_Click(object sender, EventArgs e)
        {
            ShowStudentFee();
        }

        private void ShowStudentFee()
        {
            try
            {
                cn.Open();

                SqlCommand cmd =
                    new SqlCommand("spGetStudentFeeTblStudents", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Regno", txtRegNo.Text);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblStudentResult.Text = "";

                    lblStudentName.Text = "Name : " + dr["Name"].ToString();
                    lblCourse.Text = "Course : " + dr["Course"].ToString();
                    lblmobile.Text = "Mobile No : " + dr["MobileNo"].ToString();
                    lblfinalfees.Text = "Total Fee : " + dr["FinalFee"].ToString();
                    lblfeepaid.Text = "Paid Fee : " + dr["FeePaid"].ToString();

                    decimal totalFee = Convert.ToDecimal(dr["FinalFee"]);
                    decimal paidFee = Convert.ToDecimal(dr["FeePaid"]);
                    decimal dueAmt = totalFee - paidFee;

                    lblDue.Text = "Due Amount : " + dueAmt;
                }
                else
                {
                    lblStudentResult.Text = "Registration No not found";
                    ClearLabels();
                }

                dr.Close();
                cn.Close();
            }
            catch (Exception ex)
            {
                lblStudentResult.Text = ex.Message;
            }
        }

        // ============================
        // SUBMIT PAYMENT
        // ============================
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            UpdateStudentFee();
        }

        private void UpdateStudentFee()
        {
            try
            {
                cn.Open();

                SqlCommand cmd =
                    new SqlCommand("spUpdateFeeDetails", cn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@RegNo", txtRegNo.Text);
                cmd.Parameters.AddWithValue("@Amount",
                    Convert.ToDecimal(txtAmount.Text));
                cmd.Parameters.AddWithValue("@PaymentMode",
                    DropDownList1.SelectedItem.Text);

                int result = cmd.ExecuteNonQuery();

                cn.Close();

                if (result > 0)
                {
                    lblmessage.Text = "Fee Updated Successfully";
                    txtAmount.Text = "";

                    // 🔥 VERY IMPORTANT
                    // REFRESH DATA AFTER PAYMENT
                    ShowStudentFee();
                }
                else
                {
                    lblmessage.Text = "Update Failed";
                }
            }
            catch (Exception ex)
            {
                lblmessage.Text = ex.Message;
            }
        }

        // ============================
        // CLEAR LABELS
        // ============================
        private void ClearLabels()
        {
            lblStudentName.Text = "";
            lblCourse.Text = "";
            lblmobile.Text = "";
            lblfinalfees.Text = "";
            lblfeepaid.Text = "";
            lblDue.Text = "";
        }
    }
}
