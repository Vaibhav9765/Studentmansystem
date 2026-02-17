using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Project
{
    public partial class ShowStudent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudents();
            }
        }

        private void LoadStudents(string nameFilter = "")
        {
            string cs = ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT RegNo, Name, Gender, EmailId, Course
                                 FROM Tblstudents";

                if (!string.IsNullOrEmpty(nameFilter))
                {
                    query += " WHERE Name LIKE @Name";
                }

                query += " ORDER BY RegNo DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(nameFilter))
                        cmd.Parameters.AddWithValue("@Name", "%" + nameFilter + "%");

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        GridView1.DataSource = dt;
                        GridView1.DataBind();
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            GridView1.PageIndex = 0;
            LoadStudents(txtSearchName.Text.Trim());
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearchName.Text = "";
            GridView1.PageIndex = 0;
            LoadStudents();
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            LoadStudents(txtSearchName.Text.Trim());
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadStudents(txtSearchName.Text.Trim());
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadStudents(txtSearchName.Text.Trim());
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string regNo = GridView1.DataKeys[e.RowIndex].Value.ToString();
            GridViewRow row = GridView1.Rows[e.RowIndex];

            string name = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
            string gender = ((TextBox)row.Cells[2].Controls[0]).Text.Trim();
            string email = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
            string course = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();

            string cs = ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string query = @"UPDATE Tblstudents
                                 SET Name = @Name,
                                     Gender = @Gender,
                                     EmailId = @EmailId,
                                     Course = @Course
                                 WHERE RegNo = @RegNo";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@EmailId", email);
                    cmd.Parameters.AddWithValue("@Course", course);
                    cmd.Parameters.AddWithValue("@RegNo", regNo);

                    cmd.ExecuteNonQuery();
                }
            }

            GridView1.EditIndex = -1;
            LoadStudents(txtSearchName.Text.Trim());
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteStudent")
            {
                string regNo = e.CommandArgument.ToString();
                string cs = ConfigurationManager.ConnectionStrings["Userconn"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    // 🔴 Delete from child table first
                    string deleteFee = "DELETE FROM tblFeeTransaction2 WHERE RegNo = @RegNo";
                    using (SqlCommand cmd1 = new SqlCommand(deleteFee, con))
                    {
                        cmd1.Parameters.AddWithValue("@RegNo", regNo);
                        cmd1.ExecuteNonQuery();
                    }

                    // 🔵 Then delete from parent table
                    string deleteStudent = "DELETE FROM Tblstudents WHERE RegNo = @RegNo";
                    using (SqlCommand cmd2 = new SqlCommand(deleteStudent, con))
                    {
                        cmd2.Parameters.AddWithValue("@RegNo", regNo);
                        cmd2.ExecuteNonQuery();
                    }
                }

                lblMessage.Text = "Student deleted successfully.";
                LoadStudents(txtSearchName.Text.Trim());
            }
        }
    }
}
