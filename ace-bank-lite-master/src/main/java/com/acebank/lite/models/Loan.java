package com.acebank.lite.models;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record Loan(
        Integer loanId,
        Integer accountNo,
        String loanType,
        BigDecimal amount,
        BigDecimal interestRate,
        Integer tenureMonths,
        BigDecimal emi,
        String status,
        LocalDateTime appliedAt) {
}
