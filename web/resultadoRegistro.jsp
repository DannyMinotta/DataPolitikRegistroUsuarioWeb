<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="co.datapolitik.democracity.model.Usuario"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Resultado del Registro - DataPolitik</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f5f5f5;
                margin: 0;
                padding: 0;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }
            .container {
                background-color: #ffffff;
                padding: 20px 25px;
                border-radius: 8px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.15);
                max-width: 500px;
                width: 100%;
            }
            h1 {
                font-size: 20px;
                margin-bottom: 10px;
                text-align: center;
            }
            p.subtitulo {
                font-size: 13px;
                color: #555;
                text-align: center;
                margin-top: 0;
                margin-bottom: 20px;
            }
            .mensaje {
                padding: 10px 12px;
                border-radius: 4px;
                margin-bottom: 15px;
                font-size: 13px;
            }
            .mensaje.error {
                background-color: #ffebee;
                border: 1px solid #c62828;
                color: #b71c1c;
            }
            .mensaje.ok {
                background-color: #e8f5e9;
                border: 1px solid #2e7d32;
                color: #1b5e20;
            }
            .detalle-usuario {
                font-size: 14px;
                margin-top: 10px;
                margin-bottom: 15px;
            }
            .detalle-usuario p {
                margin: 4px 0;
            }
            .volver {
                text-align: center;
                margin-top: 10px;
            }
            .volver a {
                text-decoration: none;
                color: #1976d2;
                font-weight: bold;
            }
            .volver a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Resultado del Registro</h1>
            <p class="subtitulo">
                Módulo de registro de usuarios para DataPolitik - Democracity Foundation
            </p>

            <%
                // Recuperamos los atributos enviados por el Servlet
                Boolean hayError = (Boolean) request.getAttribute("hayError");
                String mensaje = (String) request.getAttribute("mensaje");
                Usuario usuario = (Usuario) request.getAttribute("usuario");

                if (hayError == null) {
                    hayError = false;
                }
            %>

            <div class="mensaje <%= hayError ? "error" : "ok" %>">
                <%= (mensaje != null ? mensaje : "Resultado del procesamiento del registro.") %>
            </div>

            <%
                // Solo mostramos los datos del usuario si NO hubo error
                if (!hayError && usuario != null) {
            %>
                <div class="detalle-usuario">
                    <p><strong>Nombre:</strong> <%= usuario.getNombre() %></p>
                    <p><strong>Correo:</strong> <%= usuario.getCorreo() %></p>
                    <p><strong>Rol:</strong> <%= usuario.getRol() %></p>
                    <p><em>Nota:</em> Por seguridad, la contraseña no se muestra.</p>
                </div>
            <%
                }
            %>

            <div class="volver">
                <a href="registroUsuario.jsp">Volver al formulario de registro</a>
            </div>
        </div>
    </body>
</html>
