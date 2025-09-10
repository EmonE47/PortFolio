using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PortFolio
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load projects from database on initial page load
                LoadProjects();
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
                    string query = "SELECT project_name, description, project_image, github_link FROM Projects ORDER BY date_created DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            // Store the projects data in a session variable
                            // Alternatively, you could bind directly to a repeater control
                            List<Project> projects = new List<Project>();

                            while (reader.Read())
                            {
                                Project project = new Project
                                {
                                    Name = reader["project_name"].ToString(),
                                    Description = reader["description"].ToString(),
                                    Image = reader["project_image"].ToString(),
                                    GithubLink = reader["github_link"].ToString()
                                };

                                projects.Add(project);
                            }

                            // Store in session for use in the markup
                            Session["Projects"] = projects;
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Handle error (log it, show a message, etc.)
                    // For now, we'll just ensure the session has an empty list
                    Session["Projects"] = new List<Project>();
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Get form values
                    string name = txtName.Text;
                    string email = txtEmail.Text;
                    string subject = txtSubject.Text;
                    string message = txtMessage.Text;

                    // Save to database
                    if (SaveMessageToDatabase(name, email, subject, message))
                    {
                        // Show success message
                        lblMessage.Text = "Thank you for your message! We'll get back to you soon.";
                        lblMessage.CssClass = "form-message success";
                        lblMessage.Visible = true;

                        // Clear form fields
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtSubject.Text = "";
                        txtMessage.Text = "";
                    }
                    else
                    {
                        lblMessage.Text = "Sorry, there was an error sending your message. Please try again later.";
                        lblMessage.CssClass = "form-message error";
                        lblMessage.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    // Log error (in real application)
                    // Logger.LogError(ex);

                    // Show error message
                    lblMessage.Text = "Sorry, there was an error sending your message. Please try again later.";
                    lblMessage.CssClass = "form-message error";
                    lblMessage.Visible = true;
                }
            }
        }

        private bool SaveMessageToDatabase(string name, string email, string subject, string message)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Portfolio"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    string query = "INSERT INTO ContactMessages (Name, Email, Subject, Message) VALUES (@Name, @Email, @Subject, @Message)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Name", name);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Subject", subject);
                        cmd.Parameters.AddWithValue("@Message", message);

                        int rowsAffected = cmd.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
                catch (Exception ex)
                {
                    // Log the exception details
                    System.Diagnostics.Debug.WriteLine("Database error: " + ex.Message);
                    return false;
                }
            }
        }
    }

    // Simple class to hold project data
    public class Project
    {
        public string Name { get; set; }
        public string Description { get; set; }
        public string Image { get; set; }
        public string GithubLink { get; set; }
    }
}