using ServicioAzure.Modelo;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace ServicioAzure.Datos
{
    public class UsuarioD
    {
        public int MtRegistroD(Usuario user)
        {
            int numero = 0;

            using (SqlConnection conn = ConexionDB.MtAbrirConexion())
            {
                conn.Open();

                string consulta = "Sp_RegistroUser";

                using (SqlCommand cmd = new SqlCommand(consulta, conn))
                {
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Nombre", user.Nombre);
                    cmd.Parameters.AddWithValue("@Apellido", user.Apellido);
                    cmd.Parameters.AddWithValue("@Email", user.Email);
                    cmd.Parameters.AddWithValue("@FechaNacimiento", user.FechaNacimiento);
                    cmd.Parameters.AddWithValue("@IdRol", user.Rol);
                    cmd.Parameters.AddWithValue("@urlFoto", user.UrlFoto);

                    return numero = cmd.ExecuteNonQuery();
                }
            }
        }
    }
}