using ServicioAzure.Logica;
using ServicioAzure.Modelo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows;

namespace ServicioAzure.Vista
{
    public partial class RegistroUsuario : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            Usuario oUser = new Usuario()
            {
                Nombre = txtNombreUser.Text,
                Apellido = txtApellidoUser.Text,
                Email = txtCorreoUser.Text,
                FechaNacimiento = Convert.ToDateTime(txtFechaNacimiento.Text),
                UrlFoto = fuFotoUsusario.FileName,
                Rol = ddlRol.Text,
            };

            UsuarioL oUserL = new UsuarioL();

            int Registro = oUserL.MtRegistroL(oUser);

            if (Registro == 1)
            {
                MessageBox.Show("Usuario registrado");
            }
            else
            {
                MessageBox.Show("Error al registrar el ususario");
            }
        }

       
    }
}