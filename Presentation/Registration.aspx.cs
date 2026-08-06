using System;
using System.Text;
using Npgsql;


namespace FEHMS_Code_Co_Falcon.Presentation
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string firstName = txtFirstName.Text.Trim();
            string lastName = txtLastName.Text.Trim();
            string email = txtEmailAddress.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(firstName) ||
                string.IsNullOrEmpty(lastName) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(password))
            {
                lblErrorMessage.Text = "All fields are required.";
                return;
            }

            try
            {
                string checkSql = "SELECT COUNT(*) FROM \"User\" WHERE email = @Email OR username = @Username";
                object existingCount = DBHelper.ExecuteScalar(checkSql,
                    new NpgsqlParameter("Email", email),
                    new NpgsqlParameter("Username", username));

                if (Convert.ToInt32(existingCount) > 0)
                {
                    lblErrorMessage.Text = "An account with this email or username already exists.";
                    return;
                }

                string passwordHash = HashPassword(password);

                string insertSql = @"
            INSERT INTO ""User"" (username, firstname, lastname, email, passwordhash, userrole)
            VALUES (@Username, @FirstName, @LastName, @Email, @PasswordHash, @UserRole)
            RETURNING userid";

                object newUserId = DBHelper.ExecuteScalar(insertSql,
                    new NpgsqlParameter("Username", username),
                    new NpgsqlParameter("FirstName", firstName),
                    new NpgsqlParameter("LastName", lastName),
                    new NpgsqlParameter("Email", email),
                    new NpgsqlParameter("PasswordHash", passwordHash),
                    new NpgsqlParameter("UserRole", "Customer"));
                    
                lblErrorMessage.Text = "Registration successful! New UserID: " + newUserId.ToString();
            }
            catch (Exception ex)
            {
                lblErrorMessage.Text = "Registration failed: " + ex.Message;
            }
        }
        private string HashPassword(string password)
        {
            using (var sha256 = System.Security.Cryptography.SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }

        protected void lnkLoginHere_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}
