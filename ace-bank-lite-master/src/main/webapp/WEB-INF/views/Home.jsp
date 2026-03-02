<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <meta name="description"
                content="AceBank Dashboard — Manage your balance, deposits, transfers and withdrawals.">
            <title>Dashboard | AceBank</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>

            <header>
                <div>
                    <h1>Ace<span>Bank</span></h1>
                    <nav>
                        <ul>
                            <li><a href="ChangePassword.jsp">Reset Password</a></li>
                            <li><a href="Logout" class="logout-btn">Logout</a></li>
                        </ul>
                    </nav>
                </div>
            </header>

            <main class="container fade-in-up">

                <!-- Welcome -->
                <div class="welcome-header">
                    <h1>Hello, ${sessionScope.firstName} 👋</h1>
                    <p>Account: <span class="acc-badge">${sessionScope.accountNumber}</span></p>
                </div>

                <!-- Dashboard Cards -->
                <div class="dashboard-grid">

                    <%-- 1. Balance Card --%>
                        <div class="card card-balance fade-in-up">
                            <div class="card-header">
                                <h3>Total Balance</h3>
                                <div class="card-icon">💰</div>
                            </div>
                            <h1>₹ <span id="balance-counter">${sessionScope.balance}</span></h1>
                            <p>Available for withdrawal</p>
                        </div>

                        <%-- 2. Deposit Card --%>
                            <div class="card card-deposit fade-in-up">
                                <div class="card-header">
                                    <h3>Quick Deposit</h3>
                                    <div class="card-icon">📥</div>
                                </div>
                                <form action="home" method="post" class="vertical-form">
                                    <div class="input-group">
                                        <input type="text" name="deposit" placeholder="Amount to Add (₹)"
                                            pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                    </div>
                                    <button type="submit">Add to Balance</button>
                                </form>
                            </div>

                            <%-- 3. Transfer Card --%>
                                <div class="card card-transfer fade-in-up">
                                    <div class="card-header">
                                        <h3>Send Money</h3>
                                        <div class="card-icon">🔁</div>
                                    </div>
                                    <form action="home" method="post" class="vertical-form">
                                        <input type="text" name="toAccount" placeholder="Recipient Account No"
                                            required />
                                        <input type="text" name="toAmount" placeholder="Amount (₹)"
                                            pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                        <button type="submit" class="btn-transfer full-width">Transfer Now</button>
                                    </form>
                                </div>

                                <%-- 4. Withdraw Card --%>
                                    <div class="card card-withdraw fade-in-up">
                                        <div class="card-header">
                                            <h3>Withdraw Money</h3>
                                            <div class="card-icon">💸</div>
                                        </div>
                                        <form action="home" method="post" class="vertical-form">
                                            <div>
                                                <input type="text" name="withdraw" placeholder="Amount to Withdraw (₹)"
                                                    pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required />
                                            </div>
                                            <button type="submit">Withdraw Now</button>
                                        </form>
                                    </div>

                </div>

                <%-- 5. Loan Application Card --%>
                    <section class="transactions-section fade-in-up" style="margin-top: 32px;">
                        <div class="transactions-header">
                            <h3>🏦 Apply for a Loan</h3>
                        </div>
                        <div class="loan-form-container">
                            <form action="apply-loan" method="post" class="loan-application-form">
                                <div class="loan-form-grid">
                                    <div class="input-group">
                                        <label for="loanType">Loan Type</label>
                                        <select name="loanType" id="loanType" required>
                                            <option value="" disabled selected>Select Loan Type</option>
                                            <option value="CAR">🚗 Car Loan (9.5% p.a.)</option>
                                            <option value="EDUCATION">📚 Education Loan (7.5% p.a.)</option>
                                            <option value="LAPTOP">💻 Laptop Loan (14% p.a.)</option>
                                            <option value="PHONE">📱 Phone Loan (16% p.a.)</option>
                                        </select>
                                    </div>
                                    <div class="input-group">
                                        <label for="loanAmount">Loan Amount (₹)</label>
                                        <input type="number" name="loanAmount" id="loanAmount" placeholder="Min ₹10,000"
                                            min="10000" step="1000" required />
                                    </div>
                                    <div class="input-group">
                                        <label for="loanTenure">Tenure (Months)</label>
                                        <input type="number" name="loanTenure" id="loanTenure"
                                            placeholder="6 - 360 months" min="6" max="360" required />
                                    </div>
                                    <div class="input-group loan-submit-group">
                                        <button type="submit" class="btn-loan-apply">Apply Now 🚀</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </section>

                    <%-- Loans History Table --%>
                        <section class="transactions-section fade-in-up" style="margin-top: 32px;">
                            <div class="transactions-header">
                                <h3>📋 My Loan Applications</h3>
                            </div>
                            <div class="table-wrapper">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Loan ID</th>
                                            <th>Type</th>
                                            <th>Amount</th>
                                            <th>Rate</th>
                                            <th>Tenure</th>
                                            <th>EMI</th>
                                            <th>Status</th>
                                            <th>Applied On</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="loan" items="${sessionScope.loansList}">
                                            <tr>
                                                <td><span class="ref-text">#${loan.loanId()}</span></td>
                                                <td>
                                                    <span class="badge-loan-type">${loan.loanType()}</span>
                                                </td>
                                                <td>₹${loan.amount()}</td>
                                                <td>${loan.interestRate()}%</td>
                                                <td>${loan.tenureMonths()} mo</td>
                                                <td class="emi-amount">₹${loan.emi()}</td>
                                                <td>
                                                    <span
                                                        class="badge-loan-${loan.status().toLowerCase()}">${loan.status()}</span>
                                                </td>
                                                <td>${loan.appliedAt()}</td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty sessionScope.loansList}">
                                            <tr>
                                                <td colspan="8"
                                                    style="text-align: center; color: var(--text-muted); padding: 24px;">
                                                    No loan applications yet. Apply above to get started! 🚀
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </section>

                        <%-- Transactions Table --%>
                            <section class="transactions-section fade-in-up">
                                <div class="transactions-header">
                                    <h3>Recent Transactions</h3>
                                    <button class="btn-secondary" onclick="downloadCSV()">📄 Download CSV</button>
                                </div>
                                <div class="table-wrapper">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Date</th>
                                                <th>Type</th>
                                                <th>Reference</th>
                                                <th>Amount</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                                                <tr>
                                                    <td>${tx.createdAt()}</td>
                                                    <td>
                                                        <span
                                                            class="badge-${tx.txType().toLowerCase()}">${tx.txType()}</span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${tx.txType() == 'TRANSFER'}">
                                                                <span class="ref-text">
                                                                    ${tx.senderAccount() == sessionScope.accountNumber ?
                                                                    'To' :
                                                                    'From'}
                                                                    ${tx.senderAccount() == sessionScope.accountNumber ?
                                                                    tx.receiverAccount() : tx.senderAccount()}
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="remark-text">${tx.remark()}</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>₹${tx.amount()}</td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </section>

            </main>

            <script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
        </body>

        </html>