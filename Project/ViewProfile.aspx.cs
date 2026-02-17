using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Project
{
    public partial class ViewProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["RegNo"] == null)
                {
                    Response.Redirect("StudentLoginform.aspx");
                    return;
                }

                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            string regNo = Session["RegNo"].ToString();
            string cs = ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT RegNO, Name, Gender, MobileNo, Course, EmailId
                                 FROM Tblstudents
                                 WHERE RegNO = @RegNO";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RegNO", regNo);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvProfile.DataSource = dt;
                        gvProfile.DataBind();
                    }
                }
            }
        }

        protected void gvProfile_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            gvProfile.EditIndex = e.NewEditIndex;
            LoadProfile();
        }

        protected void gvProfile_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
        {
            gvProfile.EditIndex = -1;
            LoadProfile();
        }

        protected void gvProfile_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
        {
            string regNo = gvProfile.DataKeys[e.RowIndex].Value.ToString();
            var row = gvProfile.Rows[e.RowIndex];

            string name = ((System.Web.UI.WebControls.TextBox)row.Cells[1].Controls[0]).Text.Trim();
            string gender = ((System.Web.UI.WebControls.TextBox)row.Cells[2].Controls[0]).Text.Trim();
            string mobile = ((System.Web.UI.WebControls.TextBox)row.Cells[3].Controls[0]).Text.Trim();
            string course = ((System.Web.UI.WebControls.TextBox)row.Cells[4].Controls[0]).Text.Trim();
            string email = ((System.Web.UI.WebControls.TextBox)row.Cells[5].Controls[0]).Text.Trim();

            string cs = ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string query = @"UPDATE Tblstudents
                                 SET Name = @Name,
                                     Gender = @Gender,
                                     MobileNo = @MobileNo,
                                     Course = @Course,
                                     EmailId = @EmailId
                                 WHERE RegNO = @RegNO";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@MobileNo", mobile);
                    cmd.Parameters.AddWithValue("@Course", course);
                    cmd.Parameters.AddWithValue("@EmailId", email);
                    cmd.Parameters.AddWithValue("@RegNO", regNo);

                    cmd.ExecuteNonQuery();
                }
            }

            gvProfile.EditIndex = -1;
            LoadProfile();
        }
    }
}
