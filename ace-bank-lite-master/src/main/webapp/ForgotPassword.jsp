<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="description" content="Recover your AceBank account.">
        <title>Forgot Password | AceBank</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    </head>

    <body>
        <div class="auth-wrapper fade-in-up">

            <header>
                <div>
                    <h1>Ace<span>Bank</span></h1>
                    <nav>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
                            <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                        </ul>
                    </nav>
                </div>
            </header>

            <main class="auth-card scale-in">
                <div class="auth-header">
                    <h2>🔑 Forgot Password</h2>
                    <p>Enter your registered email address and we'll help you recover your account.</p>
                </div>

                <form action="forgot-password" method="POST">
                    <div class="form-control">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" required placeholder="Enter your registered email">
                    </div>

                    <button type="submit">Recover Account</button>
                </form>

                <p>
                    Remember your password? <a href="${pageContext.request.contextPath}/login.jsp">Sign in</a>
                </p>
            </main>

        </div>

        <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
    </body>

    </html>