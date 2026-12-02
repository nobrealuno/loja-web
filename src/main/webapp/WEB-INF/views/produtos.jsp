<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="pt_BR"/>

<c:set var="quantidadeCarrinho" value="0"/>

<c:forEach var="item" items="${sessionScope.carrinho}">
    <c:set var="quantidadeCarrinho"
           value="${quantidadeCarrinho + item.quantidade}"/>
</c:forEach>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Produtos - Loja Web</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
</head>

<body>

<header class="topo">
    <div class="container topo-conteudo">

        <div>
            <h1>Loja Web</h1>
        </div>

        <nav class="menu">

            <a href="${pageContext.request.contextPath}/">
                Início
            </a>

            <a class="ativo"
               href="${pageContext.request.contextPath}/produtos">
                Produtos
            </a>

            <a href="${pageContext.request.contextPath}/carrinho">
                Carrinho
                <span class="contador">
                    ${quantidadeCarrinho}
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
            <h2>Produtos</h2>

            <p>
                Confira nossos produtos e adicione ao seu carrinho.
            </p>
        </div>
    </div>

    <c:if test="${empty produtos}">
        <p>Nenhum produto disponível no momento.</p>
    </c:if>

    <div class="grade-produtos">

        <c:forEach var="produto" items="${produtos}">

            <article class="produto-card">

                <div class="produto-icone">

                    <c:choose>

                        <c:when test="${produto.id == 1}">
                            🖱️
                        </c:when>

                        <c:when test="${produto.id == 2}">
                            ⌨️
                        </c:when>

                        <c:when test="${produto.id == 3}">
                            🎧
                        </c:when>

                        <c:when test="${produto.id == 4}">
                            🖥️
                        </c:when>

                        <c:when test="${produto.id == 5}">
                            📷
                        </c:when>

                        <c:otherwise>
                            📦
                        </c:otherwise>

                    </c:choose>

                </div>

                <h3>
                    <c:out value="${produto.nome}"/>
                </h3>

                <p class="produto-descricao">

                    <c:choose>

                        <c:when test="${not empty produto.descricao}">
                            <c:out value="${produto.descricao}"/>
                        </c:when>

                        <c:otherwise>
                            Equipamento de informática.
                        </c:otherwise>

                    </c:choose>

                </p>

                <strong class="preco">

                    <fmt:formatNumber
                        value="${produto.preco}"
                        type="currency"
                        currencySymbol="R$"/>

                </strong>

                <form
                    action="${pageContext.request.contextPath}/carrinho/itens"
                    method="post">

                    <input type="hidden"
                           name="id"
                           value="${produto.id}">

                    <button
                        class="btn btn-primario btn-bloco"
                        type="submit">

                        Adicionar ao carrinho

                    </button>

                </form>

            </article>

        </c:forEach>

    </div>

</main>

<footer>
    <div class="container">
        Programação para Web I
    </div>
</footer>

</body>
</html>