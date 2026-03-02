<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="description" content="Change your AceBank account password.">
        <title>Change Password | AceBank</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    </head>

    <body>
        <div class="auth-wrapper fade-in-up">

            <header>
                <div>
                    <h1>Ace<span>Bank</span></h1>
                    <nav>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/home">Dashboard</a></li>
                            <li><a href="${pageContext.request.contextPath}/Logout" class="logout-btn">Logout</a></li>
                        </ul>
                    </nav>
                </div>
            </header>

            <main class="auth-card scale-in">
                <div class="auth-header">
                    <h2>🔒 Change Password</h2>
                    <p>Enter your current password and choose a new one.</p>
                </div>

                <form action="change-password" method="POST">
                    <div class="form-control">
                        <label for="currentPassword">Current Password</label>
                        <input type="password" id="currentPassword" name="currentPassword" required
                            placeholder="Enter current password">
                    </div>

                    <div class="form-control">
                        <label for="newPassword">New Password</label>
                        <input type="password" id="newPassword" name="newPassword" required
                            placeholder="Enter new password (Min. 10 chars)">
                    </div>

                    <div class="form-control">
                        <label for="confirmPassword">Confirm New Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" required
                            placeholder="Confirm new password">
                    </div>

                    <button type="submit">Update Password</button>
                </form>

                <p>
                    <a href="${pageContext.request.contextPath}/home">← Back to Dashboard</a>
                </p>
            </main>

        </div>

        <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
    </body>

    </html>