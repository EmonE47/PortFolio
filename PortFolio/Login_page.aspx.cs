using System;
using System.Data.SqlClient;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PortFolio
{
    public partial class Login_page : Page
    {
        // Update with your actual connection string
        private string connectionString = "Server=localhost;Database=PortFolio;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is already logged in
            if (Session["UserId"] != null)
            {
                Response.Redirect("Admin_Panel.aspx");
            }

            // Check for persistent cookie
            if (Request.Cookies["AuthCookie"] != null)
            {
                HttpCookie authCookie = Request.Cookies["AuthCookie"];
                Session["UserId"] = authCookie.Values["UserId"];
                Session["Username"] = authCookie.Values["Username"];
                Response.Redirect("Admin_Panel.aspx");
            }

            // Clear any existing error message
            if (lblErrorMessage != null)
            {
                lblErrorMessage.Text = "";
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Check if controls exist
            if (txtUsername == null || txtPassword == null || lblErrorMessage == null)
            {
                // If controls don't exist, try to find them
                txtUsername = (TextBox)FindControl("txtUsername");
                txtPassword = (TextBox)FindControl("txtPassword");
                lblErrorMessage = (Label)FindControl("lblErrorMessage");
                cbRememberMe = (CheckBox)FindControl("cbRememberMe");

                if (txtUsername == null || txtPassword == null)
                {
                    Response.Write("Form controls not found!");
                    return;
                }
            }

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblErrorMessage.Text = "Please enter both username and password.";
                return;
            }

            int userId = AuthenticateUser(username, password);

            if (userId > 0)
            {
                // Create session
                Session["UserId"] = userId;
                Session["Username"] = username;

                // Create persistent cookie if "Remember Me" is checked
                if (cbRememberMe != null && cbRememberMe.Checked)
                {
                    HttpCookie authCookie = new HttpCookie("AuthCookie");
                    authCookie.Values["UserId"] = userId.ToString();
                    authCookie.Values["Username"] = username;
                    authCookie.Expires = DateTime.Now.AddDays(7); // Cookie valid for 7 days
                    Response.Cookies.Add(authCookie);
                }

                // Redirect to admin panel
                Response.Redirect("Admin_Panel.aspx");
            }
            else
            {
                // Show error message
                lblErrorMessage.Text = "Invalid username or password";
            }
        }

        private int AuthenticateUser(string username, string password)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT Id FROM Users WHERE Username = @Username AND Password = @Password";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                try
                {
                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        return Convert.ToInt32(result);
                    }

                    return -1;
                }
                catch (SqlException sqlEx)
                {
                    // Log SQL error
                    if (lblErrorMessage != null)
                    {
                        lblErrorMessage.Text = "Database error: " + sqlEx.Message;
                    }
                    return -1;
                }
                catch (Exception ex)
                {
                    // Log general error
                    if (lblErrorMessage != null)
                    {
                        lblErrorMessage.Text = "An error occurred during login: " + ex.Message;
                    }
                    return -1;
                }
            }
        }

        // Logout method that can be called from other pages
        public static void Logout(HttpResponse response, HttpSessionState session)
        {
            // Clear session
            session.Clear();
            session.Abandon();

            // Clear authentication cookie
            HttpCookie authCookie = new HttpCookie("AuthCookie");
            authCookie.Expires = DateTime.Now.AddDays(-1);
            response.Cookies.Add(authCookie);
        }
    }
}