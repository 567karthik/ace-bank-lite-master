<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="description" content="Create your AceBank account and start banking smarter today.">
        <title>Get Started | AceBank</title>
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
                    <h2>Create Account</h2>
                    <p>Join thousands of users managing money smarter.</p>
                </div>

                <form action="signup" method="POST" id="signup-form">
                    <div class="signup-name-row">
                        <div id="firstName-group" class="form-control">
                            <label for="firstName">First Name</label>
                            <input type="text" name="firstName" id="firstName" placeholder="First Name">
                        </div>
                        <div id="lastName-group" class="form-control">
                            <label for="lastName">Last Name</label>
                            <input type="text" name="lastName" id="lastName" placeholder="Last Name">
                        </div>
                    </div>

                    <div id="aadhar-group" class="form-control">
                        <label for="aadharNumber">Aadhar Number</label>
                        <input type="text" name="aadharNumber" id="aadharNumber"
                            placeholder="Aadhar Number (12 digits)">
                    </div>

                    <div id="email-group" class="form-control">
                        <label for="email">Email Address</label>
                        <input type="email" name="email" id="email" placeholder="Email Address">
                    </div>

                    <div id="password-group" class="form-control">
                        <label for="password">Password</label>
                        <input type="password" name="password" id="password" placeholder="Password (Min. 10 chars)">
                    </div>

                    <button type="submit" id="submit-btn">Create Account</button>
                </form>

                <p>
                    Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Sign in</a>
                </p>
            </main>

        </div>

        <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
    </body>

    </html>