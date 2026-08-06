using Npgsql;
using System;
using System.Data;
using System.Text;
using System.Web.UI.WebControls;

namespace FEHMS_Code_Co_Falcon.Presentation
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter your email and password.";
                return;
            }

            try
            {
                string sql = @"
            SELECT userid, username, firstname, lastname, email, passwordhash, userrole, status
            FROM ""User""
            WHERE email = @Email";

                DataTable result = DBHelper.ExecuteQuery(sql,
                    new NpgsqlParameter("Email", email));
                if (result.Rows.Count == 0)
                {
                    lblMessage.Text = "Invalid email or password.";
                    return;
                }

                DataRow user = result.Rows[0];
                string storedHash = user["passwordhash"].ToString();
                string enteredHash = HashPassword(txtPassword.Text);
                if (enteredHash != storedHash)
                {
                    lblMessage.Text = "Invalid email or password.";
                    return;
                }
                string status = user["status"] != DBNull.Value ? user["status"].ToString() : "";
                if (status.Equals("Inactive", StringComparison.OrdinalIgnoreCase) ||
                    status.Equals("Suspended", StringComparison.OrdinalIgnoreCase))
                {
                    lblMessage.Text = "Your account is not active. Please contact support.";
                    return;
                }

                Session["UserID"] = user["userid"];
                Session["Username"] = user["username"].ToString();
                Session["FirstName"] = user["firstname"].ToString();
                Session["UserRole"] = user["userrole"].ToString();

                string role = user["userrole"].ToString();
                if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                    Response.Redirect("AdminDashboard.aspx");
                else if (role.Equals("Staff", StringComparison.OrdinalIgnoreCase))
                    Response.Redirect("StaffDashboard.aspx");
                else
                    Response.Redirect("CustomerDashboard.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Login failed: " + ex.Message;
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
        

        protected void btnCreateNewAccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("Registration.aspx");
        }

        protected void lnkRegister_Click(object sender, EventArgs e)
        {
            Response.Redirect("Registration.aspx");
        }
    }
}