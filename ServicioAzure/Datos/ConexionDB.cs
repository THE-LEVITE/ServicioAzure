using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace ServicioAzure.Datos
{
    public class ConexionDB
    {
        public static readonly string cadena = System.Configuration.ConfigurationManager.ConnectionStrings["conexionDB"].ConnectionString;

        public static SqlConnection MtAbrirConexion()
        {

            if (string.IsNullOrWhiteSpace(cadena))
            {
                throw new Exception("La cadena esta mal");
            }

            return new SqlConnection(cadena);

        }

    }
}