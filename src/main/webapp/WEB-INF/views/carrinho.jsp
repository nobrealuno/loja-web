<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="pt_BR"/>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Carrinho - Loja Web</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
</head>

<body>

<header class="topo">
    <div class="container topo-conteudo">

        <h1>Loja Web</h1>

        <nav class="menu">

            <a href="${pageContext.request.contextPath}/">
                Início
            </a>

            <a href="${pageContext.request.contextPath}/produtos">
                Produtos
            </a>

            <a class="ativo"
               href="${pageContext.request.contextPath}/carrinho">

                Carrinho

                <span class="contador">
                    ${quantidadeTotal}
                </span>

            </a>

            <a href="${pageContext.request.contextPath}/logout">
                Sair
            </a>

        </nav>

    </div>
</header>

<main class="container secao">

    <div class="titulo-pagina">

        <div>
            <h2>Meu carrinho</h2>

            <p>
                Confira os produtos adicionados ao seu pedido.
            </p>
        </div>

    </div>

    <div class="carrinho-layout">

        <section class="carrinho-produtos">

            <c:if test="${empty itens}">

                <div class="aviso">
                    <strong>Seu carrinho está vazio.</strong>

                    <p>
                        Acesse a página de produtos para continuar comprando.
                    </p>
                </div>

            </c:if>

            <c:forEach var="item" items="${itens}">

                <article class="item-carrinho">

                    <div class="item-icone">

                        <c:choose>

                            <c:when test="${item.produto.id == 1}">
                                🖱️
                            </c:when>

                            <c:when test="${item.produto.id == 2}">
                                ⌨️
                            </c:when>

                            <c:when test="${item.produto.id == 3}">
                                🎧
                            </c:when>

                            <c:when test="${item.produto.id == 4}">
                                🖥️
                            </c:when>

                            <c:when test="${item.produto.id == 5}">
                                📷
                            </c:when>

                            <c:otherwise>
                                📦
                            </c:otherwise>

                        </c:choose>

                    </div>

                    <div class="item-info">

                        <h3>
                            <c:out value="${item.produto.nome}"/>
                        </h3>

                        <span>

                            <fmt:formatNumber
                                value="${item.produto.preco}"
                                type="currency"
                                currencySymbol="R$"/>

                        </span>

                    </div>

                    <div class="quantidade">

                        <span>Quantidade</span>

                        <strong>
                            ${item.quantidade}
                        </strong>

                    </div>

                    <div class="subtotal">

                        <span>Subtotal</span>

                        <strong>

                            <fmt:formatNumber
                                value="${item.subtotal}"
                                type="currency"
                                currencySymbol="R$"/>

                        </strong>

                    </div>

                    <button
                        class="btn-remover"
                        type="button"
                        data-id="${item.produto.id}"
onclick="removerItem(this.dataset.id)">

                        Remover

                    </button>

                </article>

            </c:forEach>

        </section>

        <aside class="resumo">

            <h3>Resumo do pedido</h3>

            <div class="resumo-linha">

                <span>Itens</span>

                <strong>
                    ${quantidadeTotal}
                </strong>

            </div>

            <div class="resumo-linha total">

                <span>Total</span>

                <strong>

                    <fmt:formatNumber
                        value="${total}"
                        type="currency"
                        currencySymbol="R$"/>

                </strong>

            </div>

            <a class="btn btn-secundario btn-bloco"
               href="${pageContext.request.contextPath}/produtos">

                Continuar comprando

            </a>

            <c:if test="${not empty itens}">

                <button
                    class="btn btn-perigo btn-bloco"
                    type="button"
                    onclick="limparCarrinho()">

                    Limpar carrinho

                </button>

            </c:if>

        </aside>

    </div>

</main>

<footer>

    <div class="container">
        Programação para Web I
    </div>

</footer>

<script>

    const contexto = '${pageContext.request.contextPath}';

    async function removerItem(id) {

        try {

            const resposta = await fetch(
                contexto + '/carrinho/itens?id=' + id,
                {
                    method: 'DELETE'
                }
            );

            if (resposta.ok) {

                window.location.reload();

            } else {

                alert('Não foi possível remover o produto.');

            }

        } catch (erro) {

            alert('Erro de comunicação com o servidor.');

        }
    }

    async function limparCarrinho() {

        if (!confirm('Deseja realmente limpar o carrinho?')) {
            return;
        }

        try {

            const resposta = await fetch(
                contexto + '/carrinho',
                {
                    method: 'DELETE'
                }
            );

            if (resposta.ok) {

                window.location.reload();

            } else {

                alert('Não foi possível limpar o carrinho.');

            }

        } catch (erro) {

            alert('Erro de comunicação com o servidor.');

        }
    }

</script>

</body>
</html>