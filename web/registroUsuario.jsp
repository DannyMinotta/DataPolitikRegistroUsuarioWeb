<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registro de Usuario - DataPolitik</title>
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
                max-width: 400px;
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
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                font-size: 13px;
            }
            input[type="text"],
            input[type="email"],
            input[type="password"],
            select {
                width: 100%;
                padding: 8px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 4px;
                font-size: 13px;
            }
            button {
                width: 100%;
                padding: 10px;
                border: none;
                border-radius: 4px;
                font-size: 14px;
                cursor: pointer;
                background-color: #1976d2;
                color: #ffffff;
                font-weight: bold;
            }
            button:hover {
                background-color: #0d47a1;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Registro de Usuario</h1>
            <p class="subtitulo">
                Módulo de registro de usuarios para DataPolitik - Democracity Foundation
            </p>

            <form action="RegistroUsuarioServlet" method="post">
                <label for="nombre">Nombre completo</label>
                <input type="text" id="nombre" name="nombre" required>

                <label for="correo">Correo electrónico</label>
                <input type="email" id="correo" name="correo" required>

                <label for="password">Contraseña</label>
                <input type="password" id="password" name="password" required>

                <label for="rol">Rol / Tipo de usuario</label>
                <select id="rol" name="rol" required>
                    <option value="" disabled selected>Seleccione un rol</option>
                    <option value="ADMIN">Administrador</option>
                    <option value="ANALISTA">Analista</option>
                    <option value="CIUDADANO">Ciudadano</option>
                </select>

                <button type="submit">Registrarse</button>
            </form>
        </div>
    </body>
</html>