using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Project
{
    public partial class Registercourse : System.Web.UI.Page
    {
        SqlConnection cn = new SqlConnection(
            ConfigurationManager.ConnectionStrings["Userconn"].ToString());

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses();
            }

            if (IsPostBack)
            {
                txtPassword.Attributes["value"] = hdnPassword.Value;
            }
        }

        private void LoadCourses()
        {
            DropDownCourse.Items.Clear();
            DropDownCourse.Items.Add("-- Select Course --");
            DropDownCourse.Items.Add("Dot Net");
            DropDownCourse.Items.Add("Java");
            DropDownCourse.Items.Add("Python");
            DropDownCourse.Items.Add("MERN Stack");
        }

        protected void DropDownCourse_SelectedIndexChanged(object sender, EventArgs e)
        {
            hdnPassword.Value = txtPassword.Text;

            switch (DropDownCourse.SelectedItem.Text)
            {
                case "Dot Net":
                    txtFinalFees.Text = "30000";
                    break;
                case "Java":
                    txtFinalFees.Text = "35000";
                    break;
                case "Python":
                    txtFinalFees.Text = "25000";
                    break;
                case "MERN Stack":
                    txtFinalFees.Text = "40000";
                    break;
                default:
                    txtFinalFees.Text = "";
                    break;
            }
        }

        protected void txtFeesPaid_TextChanged(object sender, EventArgs e)
        {
            hdnPassword.Value = txtPassword.Text;

            if (!string.IsNullOrEmpty(txtFinalFees.Text) &&
                !string.IsNullOrEmpty(txtFeesPaid.Text))
            {
                double total = Convert.ToDouble(txtFinalFees.Text);
                double paid = Convert.ToDouble(txtFeesPaid.Text);

                if (paid > total)
                {
                    lblDueAmount.Text = "Invalid amount";
                    return;
                }

                lblDueAmount.Text = (total - paid).ToString();
            }
        }

        protected void ValidateGender(object source,
            System.Web.UI.WebControls.ServerValidateEventArgs args)
        {
            args.IsValid = RadioMale.Checked ||
                           RadioFemale.Checked ||
                           RadioOther.Checked;
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            SqlTransaction trans = null;

            try
            {
                cn.Open();
                trans = cn.BeginTransaction();

                string gender =
                    RadioMale.Checked ? "Male" :
                    RadioFemale.Checked ? "Female" : "Other";

                // ================= INSERT INTO TblStudents =================
                string studentQuery = @"
        INSERT INTO TblStudents
        (
            Name, Password, Gender, Course, FinalFee, FeePaid,
            PaymentMode, MobileNo, EmailId, Address, Pincode,
            Graduation, Branch, YOP, Percentage
        )
        VALUES
        (
            @Name, @Password, @Gender, @Course, @FinalFee, @FeePaid,
            @PaymentMode, @MobileNo, @EmailId, @Address, @Pincode,
            @Graduation, @Branch, @YOP, @Percentage
        );
        SELECT SCOPE_IDENTITY();";

                SqlCommand cmdStudent = new SqlCommand(studentQuery, cn, trans);

                cmdStudent.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Gender", gender);
                cmdStudent.Parameters.AddWithValue("@Course", DropDownCourse.SelectedItem.Text);
                cmdStudent.Parameters.AddWithValue("@FinalFee", txtFinalFees.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@FeePaid", txtFeesPaid.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@PaymentMode", DropDownPayment.SelectedItem.Text);
                cmdStudent.Parameters.AddWithValue("@MobileNo", txtMobileNo.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@EmailId", txtEmailId.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Graduation", DropDownGraduation.SelectedItem.Text);
                cmdStudent.Parameters.AddWithValue("@Branch", txtBranch.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@YOP", txtYop.Text.Trim());
                cmdStudent.Parameters.AddWithValue("@Percentage", txtPercentage.Text.Trim());

                int newRegNo = Convert.ToInt32(cmdStudent.ExecuteScalar());

                // ================= INSERT INTO tblFeeTransaction2 =================
                string feeQuery = @"
        INSERT INTO tblFeeTransaction2
        (RegNo, Amount, PaymentMode)
        VALUES
        (@RegNo, @Amount, @PaymentMode)";

                SqlCommand cmdFee = new SqlCommand(feeQuery, cn, trans);

                cmdFee.Parameters.AddWithValue("@RegNo", newRegNo);
               
                cmdFee.Parameters.AddWithValue("@Amount", txtFeesPaid.Text.Trim()); // first payment
                cmdFee.Parameters.AddWithValue("@PaymentMode", DropDownPayment.SelectedItem.Text);

                cmdFee.ExecuteNonQuery();

                // Commit both inserts
                trans.Commit();

                lblRegNo.Text = "Registration No Generated: " + newRegNo;
                lblmessage.Text = "Student Registered Successfully ✔";
                lblmessage.ForeColor = System.Drawing.Color.Green;

                ClearForm();
            }
            catch (Exception ex)
            {
                if (trans != null)
                    trans.Rollback();

                lblmessage.Text = ex.Message;
                lblmessage.ForeColor = System.Drawing.Color.Red;
            }
            finally
            {
                cn.Close();
            }
        }





        protected void BtnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblRegNo.Text = "";
            lblmessage.Text = "";
        }


        private void ClearForm()
        {

            
            txtName.Text = "";
            txtPassword.Text = "";
            hdnPassword.Value = "";

            RadioMale.Checked = false;
            RadioFemale.Checked = false;
            RadioOther.Checked = false;

            DropDownCourse.SelectedIndex = 0;
            txtFinalFees.Text = "";
            txtFeesPaid.Text = "";
            lblDueAmount.Text = "";

            DropDownPayment.SelectedIndex = 0;
            txtMobileNo.Text = "";
            txtEmailId.Text = "";
            txtAddress.Text = "";
            txtPincode.Text = "";

            DropDownGraduation.SelectedIndex = 0;
            txtBranch.Text = "";
            txtYop.Text = "";
            txtPercentage.Text = "";


        }
    }
}
