using System;
using System.Configuration;
using System.Data;
using Npgsql;

public class DBHelper
{
    private static string ConnString =>
        ConfigurationManager.ConnectionStrings["ForteEventsDBConnection"].ConnectionString;

    // For SELECT queries - returns a DataTable
    public static DataTable ExecuteQuery(string sql, params NpgsqlParameter[] parameters)
    {
        using (NpgsqlConnection conn = new NpgsqlConnection(ConnString))
        {
            using (NpgsqlCommand cmd = new NpgsqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                using (NpgsqlDataAdapter adapter = new NpgsqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);
                    return dt;
                }
            }
        }
    }

    // For INSERT / UPDATE / DELETE - returns rows affected
    public static int ExecuteNonQuery(string sql, params NpgsqlParameter[] parameters)
    {
        using (NpgsqlConnection conn = new NpgsqlConnection(ConnString))
        {
            using (NpgsqlCommand cmd = new NpgsqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }

    // For single value results, e.g. COUNT(*) or a new ID from RETURNING
    public static object ExecuteScalar(string sql, params NpgsqlParameter[] parameters)
    {
        using (NpgsqlConnection conn = new NpgsqlConnection(ConnString))
        {
            using (NpgsqlCommand cmd = new NpgsqlCommand(sql, conn))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteScalar();
            }
        }
    }
}