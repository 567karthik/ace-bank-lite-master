<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <meta name="description" content="Login to your AceBank account securely.">
            <title>Login | AceBank</title>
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
                                <li><a href="${pageContext.request.contextPath}/sign-up.jsp" class="btn-primary">Join
                                        Now</a></li>
                            </ul>
                        </nav>
                    </div>
                </header>

                <main class="auth-card scale-in">
                    <div class="auth-header">
                        <h2>Welcome Back</h2>
                        <p>Enter your credentials to access your account.</p>
                    </div>

                    <form action="Login" method="POST">
                        <div class="form-control">
                            <label for="accNo">Account Number</label>
                            <input type="text" id="accNo" name="accountNumber" value="${savedAccount}" required
                                placeholder="Enter Account Number">
                        </div>

                        <div class="form-control">
                            <label for="pass">Password</label>
                            <input type="password" id="pass" name="password" required placeholder="••••••••">
                        </div>

                        <div>
                            <input type="checkbox" name="rememberMe" id="remember" ${not empty savedAccount ? 'checked'
                                : '' }>
                            <label for="remember">Remember Me</label>
                        </div>

                        <a href="ForgotPassword.jsp">Forgot Password?</a>

                        <button type="submit">Login to Account</button>
                    </form>

                    <p>
                        New to Ace Bank? <a href="${pageContext.request.contextPath}/sign-up.jsp">Create an account</a>
                    </p>
                </main>

            </div>

            <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
        </body>

        </html>