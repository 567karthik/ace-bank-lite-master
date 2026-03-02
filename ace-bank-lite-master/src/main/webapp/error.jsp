<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${errorTitle} — AceBank</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    </head>

    <body class="error-page">

        <div class="error-box scale-in">
            <p class="code">${errorCode}</p>
            <h2>${errorTitle}</h2>
            <p class="msg">${errorMessage}</p>
            <a href="${pageContext.request.contextPath}/home" class="btn">Return to Dashboard</a>
        </div>

        <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
    </body>

    </html>