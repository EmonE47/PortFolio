using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PortFolio
{
    public partial class Admin_Panel : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProjects();
                LoadMessages();
            }
        }

        private void LoadProjects()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    string query = "SELECT project_id, project_name, description, date_created FROM Projects ORDER BY date_created DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            gvProjects.DataSource = dt;
                            gvProjects.DataBind();
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Handle error
                    lblProjectMessage.Text = "Error loading projects: " + ex.Message;
                    lblProjectMessage.Visible = true;
                }
            }
        }

        private void LoadMessages()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    string query = "SELECT Id, Name, Email, Subject, Message, CreatedAt FROM ContactMessages ORDER BY CreatedAt DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptMessages.DataSource = dt;
                                rptMessages.DataBind();
                                lblNoMessages.Visible = false;
                            }
                            else
                            {
                                lblNoMessages.Visible = true;
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Handle error
                    lblNoMessages.Text = "Error loading messages: " + ex.Message;
                    lblNoMessages.Visible = true;
                }
            }
        }

        protected void btnAddProject_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string name = txtProjectName.Text;
                string description = txtDescription.Text;
                string imageUrl = txtImageUrl.Text;
                string githubLink = txtGithubLink.Text;
                string dateCreated = txtDateCreated.Text;

                string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    try
                    {
                        con.Open();
                        string query = "INSERT INTO Projects (project_name, description, project_image, github_link, date_created) " +
                                       "VALUES (@Name, @Description, @Image, @Github, @DateCreated)";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@Name", name);
                            cmd.Parameters.AddWithValue("@Description", description);
                            cmd.Parameters.AddWithValue("@Image", string.IsNullOrEmpty(imageUrl) ? DBNull.Value : (object)imageUrl);
                            cmd.Parameters.AddWithValue("@Github", string.IsNullOrEmpty(githubLink) ? DBNull.Value : (object)githubLink);
                            cmd.Parameters.AddWithValue("@DateCreated", string.IsNullOrEmpty(dateCreated) ? DateTime.Now : (object)DateTime.Parse(dateCreated));

                            int rowsAffected = cmd.ExecuteNonQuery();

                            if (rowsAffected > 0)
                            {
                                lblProjectMessage.Text = "Project added successfully!";
                                lblProjectMessage.CssClass = "success-message";
                                lblProjectMessage.Visible = true;

                                // Clear form
                                txtProjectName.Text = "";
                                txtDescription.Text = "";
                                txtImageUrl.Text = "";
                                txtGithubLink.Text = "";
                                txtDateCreated.Text = DateTime.Now.ToString("yyyy-MM-dd");

                                // Reload projects
                                LoadProjects();
                            }
                            else
                            {
                                lblProjectMessage.Text = "Error adding project.";
                                lblProjectMessage.Visible = true;
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblProjectMessage.Text = "Error adding project: " + ex.Message;
                        lblProjectMessage.Visible = true;
                    }
                }
            }
        }
           protected void gvProjects_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;
            int projectId = Convert.ToInt32(gvProjects.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    string query = "DELETE FROM Projects WHERE project_id = @ProjectId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProjectId", projectId);
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Reload projects
                            LoadProjects();
                        }
                        else
                        {
                            lblProjectMessage.Text = "Error deleting project.";
                            lblProjectMessage.Visible = true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblProjectMessage.Text = "Error deleting project: " + ex.Message;
                    lblProjectMessage.Visible = true;
                }
            }
        }

        protected void rptMessages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteMessage")
            {
                int messageId = Convert.ToInt32(e.CommandArgument);

                string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    try
                    {
                        con.Open();
                        string query = "DELETE FROM ContactMessages WHERE Id = @MessageId";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@MessageId", messageId);
                            int rowsAffected = cmd.ExecuteNonQuery();

                            if (rowsAffected > 0)
                            {
                                // Reload messages
                                LoadMessages();
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        // Handle error
                        lblNoMessages.Text = "Error deleting message: " + ex.Message;
                        lblNoMessages.Visible = true;
                    }
                }
            }
        }
    }
}