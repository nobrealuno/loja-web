package br.edu.ifto.web.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.edu.ifto.web.dao.ProdutoDAO;

@WebServlet("/produtos")
public class ProdutoServlet extends HttpServlet {

    private final ProdutoDAO produtoDAO = new ProdutoDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                "produtos",
                produtoDAO.listarTodos()
            );

            request.getRequestDispatcher(
                "/WEB-INF/views/produtos.jsp"
            ).forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                "Erro ao consultar os produtos.",
                e
            );
        }
    }
}