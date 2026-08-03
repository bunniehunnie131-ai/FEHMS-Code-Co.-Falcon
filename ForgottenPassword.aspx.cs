using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Forgotten_Password
{
    public partial class ForgottenPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSendLink_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["FEHMSDB"].ConnectionString;
            SqlConnection conn = new SqlConnection(connectionString);

            string query = @"UPDATE Customer
                             SET Passkey = @Password
                             WHERE Email_Address = @Email";

            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@Password", txtConfirmPassword.Text);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();

        }
    }
}