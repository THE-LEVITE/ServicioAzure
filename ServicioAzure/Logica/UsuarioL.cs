using ServicioAzure.Datos;
using ServicioAzure.Modelo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace ServicioAzure.Logica
{
    public class UsuarioL
    {
        public int MtRegistroL(Usuario oUser)
        {        
           
            UsuarioD oUserD = new UsuarioD();

            int numero = oUserD.MtRegistroD(oUser);

            return numero;
        }

    }
}