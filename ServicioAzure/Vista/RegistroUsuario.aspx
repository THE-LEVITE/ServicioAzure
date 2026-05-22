<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistroUsuario.aspx.cs" Inherits="ServicioAzure.Vista.RegistroUsuario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Registro de Usuario</title>

    <!-- Iconos bootsrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css"/>

    <!-- jQuery UI CSS -->
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/smoothness/jquery-ui.css"/>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .Container {
            max-width: 500px;
            width: 100%;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            transition: transform 0.3s ease;
        }

            .Container:hover {
                transform: translateY(-5px);
            }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
            font-size: 28px;
            font-weight: 600;
            border-bottom: 3px solid #764ba2;
            display: inline-block;
            width: auto;
            padding-bottom: 8px;
        }

        .input-group {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #555;
            font-size: 14px;
        }

        .asp-textbox, .asp-dropdown, .file-upload {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
        }

            .asp-textbox:focus, .asp-dropdown:focus {
                border-color: #764ba2;
                outline: none;
                background-color: white;
                box-shadow: 0 0 0 3px rgba(118, 75, 162, 0.1);
            }

        
        .datepicker-input {
            cursor: pointer;
            background-color: #f9f9f9;
        }

            .datepicker-input:hover {
                background-color: #fff;
                border-color: #764ba2;
            }

        .btn-registrar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 50px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

            .btn-registrar:hover {
                transform: scale(1.02);
                box-shadow: 0 5px 15px rgba(118, 75, 162, 0.4);
            }

        .message {
            padding: 12px;
            border-radius: 10px;
            margin-top: 20px;
            text-align: center;
            font-weight: 500;
            display: none;
        }

        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .file-info {
            font-size: 12px;
            color: #888;
            margin-top: 5px;
        }
        
        .ui-datepicker {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            padding: 10px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .ui-datepicker-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 8px;
            color: white;
        }

        .ui-datepicker-calendar .ui-state-default {
            background: #f9f9f9;
            border-radius: 5px;
            text-align: center;
        }

        .ui-datepicker-calendar .ui-state-active {
            background: #764ba2;
            color: white;
            border-color: #764ba2;
        }

        .ui-datepicker-calendar .ui-state-hover {
            background: #667eea;
            color: white;
        }

        .ui-datepicker-title select {
            margin: 0 5px;
            padding: 5px;
            border-radius: 5px;
            border: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="Container">
            <h2><i class="bi bi-android2 me-5"></i> Registro de Usuario</h2>

            <div class="input-group">
                <label><i class="bi bi-person-arms-up me-2"></i> Nombre:</label>
                <asp:TextBox ID="txtNombreUser" runat="server" CssClass="asp-textbox" placeholder="Escribe tu nombre"></asp:TextBox>
            </div>

            <div class="input-group">
                <label><i class="bi bi-person-walking me-2"></i> Apellido:</label>
                <asp:TextBox ID="txtApellidoUser" runat="server" CssClass="asp-textbox" placeholder="Escribe tu apellido"></asp:TextBox>
            </div>

            <div class="input-group">
                <label><i class="bi bi-envelope-open-heart me-5"></i> Correo Electrónico:</label>
                <asp:TextBox ID="txtCorreoUser" runat="server" CssClass="asp-textbox" placeholder="ejemplo@correo.com" TextMode="Email"></asp:TextBox>
            </div>

            <div class="input-group">
                <label><i class="bi bi-cake2 me-2"></i> Fecha de Nacimiento:</label>
                <asp:TextBox ID="txtFechaNacimiento" runat="server" CssClass="asp-textbox datepicker-input" placeholder="Selecciona una fecha" ClientIDMode="Static"></asp:TextBox>
            </div>

            <div class="input-group">
                <label><i class="bi bi-file-image me-2"></i> Foto de Perfil:</label>
                <asp:FileUpload ID="fuFotoUsusario" runat="server" accept=".png, .jpg, .jpeg" CssClass="file-upload" />
                <div class="file-info">Formatos permitidos: PNG, JPG, JPEG</div>
            </div>

            <div class="input-group">
                <label><i class="bi bi-box-seam me-5"></i> Tipo de Usuario:</label>
                <asp:DropDownList ID="ddlRol" runat="server" CssClass="asp-dropdown">
                    <asp:ListItem>Profesor</asp:ListItem>
                    <asp:ListItem>Estudiante</asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnRegistrar" runat="server" Text=" Registrar Usuario" CssClass="btn-registrar" OnClick="btnRegistrar_Click" />

        </div>
    </form>

 
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-ui-i18n/1.12.1/jquery-ui-i18n.min.js"></script>

    <script type="text/javascript">
        $(document).ready(function () {
            
            $("#txtFechaNacimiento").datepicker({
                changeMonth: true,      
                changeYear: true,       
                yearRange: "1900:2026", 
                dateFormat: "dd/mm/yy", 
                showButtonPanel: true,   
                showAnim: "fadeIn",      
                monthNames: ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"],
                monthNamesShort: ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"],
                dayNames: ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"],
                dayNamesShort: ["Dom", "Lun", "Mar", "Mié", "Jue", "Vie", "Sáb"],
                dayNamesMin: ["Do", "Lu", "Ma", "Mi", "Ju", "Vi", "Sá"],
                firstDay: 1 
            });
        });
    </script>
</body>
</html>
