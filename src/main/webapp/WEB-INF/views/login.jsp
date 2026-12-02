<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <style>
        .login-card {
            max-width: 420px;
            margin: 30px auto;
        }

        .login-card h2 {
            color: #2e7d32;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
        }

        .mensagem-erro {
            color: #e63946;
            background: #fff0f0;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<header class="topo">
    <div class="container topo-conteudo">
        <div>
            <h1>Loja Web</h1>
            <span>Programação para Web I</span>
        </div>

        <nav class="menu">
            <a class="ativo" href="${pageContext.request.contextPath}/login">
                Entrar
            </a>
        </nav>
    </div>
</header>

<main class="container secao">

    <section class="card login-card">

        <span class="badge">Projeto Java Web</span>

        <h2>Acesse sua conta</h2>

        <p>Informe seu e-mail e sua senha para acessar a loja.</p>

        <c:if test="${not empty erro}">
            <div class="mensagem-erro">
                <c:out value="${erro}"/>
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">

            <div class="form-group">
                <label for="email">E-mail</label>
                <input type="email" id="email" name="email"
                       placeholder="Digite seu e-mail" required>
            </div>

            <div class="form-group">
                <label for="senha">Senha</label>
                <input type="password" id="senha" name="senha"
                       placeholder="Digite sua senha" required>
            </div>

            <button type="submit" class="btn btn-primario btn-bloco">
                Entrar
            </button>

        </form>

    </section>

</main>

<footer>
    <div class="container">Programação para Web I</div>
</footer>

</body>
</html>

