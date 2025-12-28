using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace OnlineBookShopManagement
{
    public partial class Books : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadAuthors();
                LoadCategories();
                LoadBooks();
            }
        }

        // -------- LOAD AUTHORS --------
        void LoadAuthors()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da =
                    new SqlDataAdapter("SELECT AuthorId, Name FROM Authors", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlAuthor.DataSource = dt;
                ddlAuthor.DataTextField = "Name";
                ddlAuthor.DataValueField = "AuthorId";
                ddlAuthor.DataBind();
            }
        }

        // -------- LOAD CATEGORIES --------
        void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da =
                    new SqlDataAdapter("SELECT CategoryId, Name FROM Categories", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "Name";
                ddlCategory.DataValueField = "CategoryId";
                ddlCategory.DataBind();
            }
        }

        // -------- LOAD BOOKS --------
        void LoadBooks()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT B.BookId, B.Title, " +
                    "A.Name AS AuthorName, " +
                    "C.Name AS CategoryName, " +
                    "B.Price, B.Quantity " +
                    "FROM Books B " +
                    "JOIN Authors A ON B.AuthorId = A.AuthorId " +
                    "JOIN Categories C ON B.CategoryId = C.CategoryId " +
                    "ORDER BY B.BookId ASC", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // -------- INSERT BOOK --------
        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Books (Title, AuthorId, CategoryId, Price, Quantity) " +
                    "VALUES (@t,@a,@c,@p,@q)", con);

                cmd.Parameters.AddWithValue("@t", txtTitle.Text);
                cmd.Parameters.AddWithValue("@a", ddlAuthor.SelectedValue);
                cmd.Parameters.AddWithValue("@c", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@p", txtPrice.Text);
                cmd.Parameters.AddWithValue("@q", txtQty.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            txtTitle.Text = "";
            txtPrice.Text = "";
            txtQty.Text = "";

            LoadBooks();
        }

        // -------- EDIT --------
        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadBooks();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadBooks();
        }

        // -------- UPDATE --------
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            string title =
                ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
            string price =
                ((TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Text;
            string qty =
                ((TextBox)GridView1.Rows[e.RowIndex].Cells[5].Controls[0]).Text;

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Books SET Title=@t, Price=@p, Quantity=@q WHERE BookId=@id", con);

                cmd.Parameters.AddWithValue("@t", title);
                cmd.Parameters.AddWithValue("@p", price);
                cmd.Parameters.AddWithValue("@q", qty);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            GridView1.EditIndex = -1;
            LoadBooks();
        }

        // -------- DELETE --------
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd =
                    new SqlCommand("DELETE FROM Books WHERE BookId=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadBooks();
        }
    }
}
