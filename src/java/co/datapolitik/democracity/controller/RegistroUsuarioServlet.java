package co.datapolitik.democracity.controller;

import co.datapolitik.democracity.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "RegistroUsuarioServlet", urlPatterns = {"/RegistroUsuarioServlet"})
public class RegistroUsuarioServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Cuando alguien accede al servlet por GET, lo enviamos al formulario de registro
        request.getRequestDispatcher("registroUsuario.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Aseguramos correcta lectura de tildes y caracteres especiales
        request.setCharacterEncoding("UTF-8");

        // 1. Leer los parámetros que vienen del formulario
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String rol = request.getParameter("rol");

        // 2. Validación mínima: que ningún campo venga vacío
        boolean hayError = false;
        String mensaje;

        if (nombre == null || nombre.trim().isEmpty()
                || correo == null || correo.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || rol == null || rol.trim().isEmpty()) {

            hayError = true;
            mensaje = "Todos los campos son obligatorios. Por favor verifica la información.";

        } else {
            // 3. Crear un objeto Usuario en memoria (no se guarda en BD)
            Usuario usuario = new Usuario(
                    nombre.trim(),
                    correo.trim(),
                    password.trim(),
                    rol.trim()
            );

            // 4. Dejar el usuario como atributo para que el JSP pueda mostrarlo
            request.setAttribute("usuario", usuario);

            mensaje = "Registro exitoso del usuario en el módulo DataPolitik (datos simulados, sin guardar en base de datos).";
        }

        // 5. Dejar mensaje y bandera de error como atributos
        request.setAttribute("mensaje", mensaje);
        request.setAttribute("hayError", hayError);

        // 6. Reenviar la petición al JSP de resultado
        request.getRequestDispatcher("resultadoRegistro.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet de registro de usuarios para DataPolitik";
    }
}
