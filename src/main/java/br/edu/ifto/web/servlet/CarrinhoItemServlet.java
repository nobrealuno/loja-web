package br.edu.ifto.web.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import br.edu.ifto.web.dao.ProdutoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Produto;

@WebServlet("/carrinho/itens")
public class CarrinhoItemServlet extends HttpServlet {

    private final ProdutoDAO produtoDAO = new ProdutoDAO();

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Long id = Long.valueOf(request.getParameter("id"));

            Produto produto = produtoDAO.buscarPorId(id);

            if (produto == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            HttpSession sessao = request.getSession();

            List<ItemCarrinho> carrinho =
                (List<ItemCarrinho>) sessao.getAttribute("carrinho");

            if (carrinho == null) {
                carrinho = new ArrayList<>();
                sessao.setAttribute("carrinho", carrinho);
            }

            boolean encontrado = false;

            for (ItemCarrinho item : carrinho) {

                if (item.getProduto().getId().equals(id)) {

                    item.setQuantidade(item.getQuantidade() + 1);
                    encontrado = true;
                    break;
                }
            }

            if (!encontrado) {
                carrinho.add(new ItemCarrinho(produto, 1));
            }

            response.sendRedirect(
                request.getContextPath() + "/carrinho"
            );

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "ID do produto inválido."
            );

        } catch (SQLException e) {

            throw new ServletException(
                "Erro ao consultar o produto.", e
            );
        }
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doDelete(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        try {

            Long id = Long.valueOf(request.getParameter("id"));

            HttpSession sessao = request.getSession(false);

            if (sessao != null) {

                List<ItemCarrinho> carrinho =
                    (List<ItemCarrinho>) sessao.getAttribute("carrinho");

                if (carrinho != null) {

                    carrinho.removeIf(
                        item -> item.getProduto().getId().equals(id)
                    );
                }
            }

            response.setStatus(
                HttpServletResponse.SC_NO_CONTENT
            );

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "ID do produto inválido."
            );
        }
    }
}