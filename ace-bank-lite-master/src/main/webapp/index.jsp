<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="AceBank — Modern digital banking made easy. Open an account in minutes and manage your money smarter.">
    <title>AceBank — Banking Made Easy</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>

<body>
<div class="fade-in">

    <header>
        <div>
            <h1>Ace<span>Bank</span></h1>
            <nav>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                    <li><a href="${pageContext.request.contextPath}/sign-up.jsp" class="btn-primary">Sign Up</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="hero-section">
        <div class="hero-content fade-in-up">
            <span class="hero-badge">Trusted by 2M+ Users</span>
            <h1>Banking Made <span class="highlight">Easy</span></h1>
            <p>Join over 40,000 people who open an Ace Bank account every week. Manage, spend, and save your money with
                ease.</p>

            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/sign-up.jsp" class="btn-primary">Open Account</a>
                <a href="#" class="btn-secondary">View Features</a>
            </div>
        </div>

        <div class="hero-illustration slide-in-right">
            <figure>
                <img src="${pageContext.request.contextPath}/assets/images/bank_hero.svg" alt="Ace Bank Illustration">
            </figure>
        </div>
    </main>

</div>

<script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
</body>
</html>