using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ServicioAzure.Modelo
{
    public class Usuario
    {
        public int Id { get; set; }
        public string Nombre { get; set; }
        public string Apellido { get; set; }
        public string Email { get; set; }
        public string Rol { get; set; }       
        public DateTime FechaNacimiento { get; set; }
        public string UrlFoto { get; set; }
    }
}