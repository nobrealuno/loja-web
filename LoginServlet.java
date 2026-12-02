package br.edu.ifto.web.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.edu.ifto.web.dao.UsuarioDAO;
import br.edu.ifto.web.model.Usuario;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
            "/WEB-INF/views/login.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        try {
            UsuarioDAO dao = new UsuarioDAO();
            Usuario usuario = dao.autenticar(email, senha);

            if (usuario != null) {

                request.getSession();
                request.changeSessionId();

                request.getSession().setAttribute(
                    "usuarioLogado", usuario
                );

                response.sendRedirect(
                    request.getContextPath() + "/"
                );

            } else {

                request.setAttribute(
                    "erro", "E-mail ou senha inválidos."
                );

                request.getRequestDispatcher(
                    "/WEB-INF/views/login.jsp"
                ).forward(request, response);
            }

        } catch (SQLException e) {
            throw new ServletException(
                "Erro ao autenticar usuário.", e
            );
        }
    }
}   