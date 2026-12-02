package br.edu.ifto.web.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import br.edu.ifto.web.model.ItemCarrinho;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {

    @Override
    @SuppressWarnings("unchecked")
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession();

        List<ItemCarrinho> carrinho =
            (List<ItemCarrinho>) sessao.getAttribute("carrinho");

        if (carrinho == null) {
            carrinho = new ArrayList<>();
            sessao.setAttribute("carrinho", carrinho);
        }

        BigDecimal total = BigDecimal.ZERO;
        int quantidadeTotal = 0;

        for (ItemCarrinho item : carrinho) {

            total = total.add(item.getSubtotal());
            quantidadeTotal += item.getQuantidade();
        }

        request.setAttribute("itens", carrinho);
        request.setAttribute("total", total);
        request.setAttribute("quantidadeTotal", quantidadeTotal);

        request.getRequestDispatcher(
            "/WEB-INF/views/carrinho.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doDelete(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession sessao = request.getSession();

        sessao.removeAttribute("carrinho");

        response.setStatus(
            HttpServletResponse.SC_NO_CONTENT
        );
    }
}