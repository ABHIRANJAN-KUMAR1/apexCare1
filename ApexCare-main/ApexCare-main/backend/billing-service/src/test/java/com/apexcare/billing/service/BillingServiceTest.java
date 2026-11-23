package com.apexcare.billing.service;

import com.apexcare.billing.dto.BillRequest;
import com.apexcare.billing.dto.BillResponse;
import com.apexcare.billing.dto.PaymentReceiptResponse;
import com.apexcare.billing.dto.PaymentRequest;
import com.apexcare.billing.entity.Bill;
import com.apexcare.billing.entity.Payment;
import com.apexcare.billing.entity.PaymentMethod;
import com.apexcare.billing.entity.PaymentStatus;
import com.apexcare.billing.exception.AuthorizationException;
import com.apexcare.billing.exception.InvalidRequestException;
import com.apexcare.billing.repository.BillRepository;
import com.apexcare.billing.repository.LabTestOrderRepository;
import com.apexcare.billing.repository.PatientAdmissionRecordRepository;
import com.apexcare.billing.repository.PatientDispenseRecordRepository;
import com.apexcare.billing.repository.PaymentRepository;
import com.apexcare.billing.security.JwtPrincipal;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class BillingServiceTest {

    @Mock
    private BillRepository billRepository;

    @Mock
    private PaymentRepository paymentRepository;

    @Mock
    private PatientDispenseRecordRepository patientDispenseRecordRepository;

    @Mock
    private LabTestOrderRepository labTestOrderRepository;

    @Mock
    private PatientAdmissionRecordRepository patientAdmissionRecordRepository;

    @Mock
    private AuditLogService auditLogService;

    private BillingService billingService;

    @BeforeEach
    void setUp() {
        billingService = new BillingService(
                billRepository,
                paymentRepository,
                patientDispenseRecordRepository,
                labTestOrderRepository,
                patientAdmissionRecordRepository,
                auditLogService,
                new BigDecimal("500.00"),
                new BigDecimal("5.00")
        );
    }

    @Test
    @DisplayName("Billing Admin can create a bill with accurate total calculation")
    void createBill_byBillingAdmin_success() {
        UUID patientId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "billing_staff", "BILLING_ADMIN", null, null);

        BillRequest request = new BillRequest();
        request.setPatientId(patientId);
        request.setUniquePatientId("APX-2026-9001");
        request.setConsultationFee(new BigDecimal("1000.00"));
        request.setMedicineCharges(new BigDecimal("200.00"));
        request.setDiscountPercentage(new BigDecimal("10.00")); // 10% discount
        request.setTaxPercentage(new BigDecimal("5.00"));       // 5% tax

        when(billRepository.save(any(Bill.class))).thenAnswer(invocation -> {
            Bill b = invocation.getArgument(0);
            b.setId(UUID.randomUUID());
            b.recalculateTotals();
            return b;
        });

        BillResponse response = billingService.createBill(request, principal);

        assertThat(response).isNotNull();
        // Subtotal = 1200.00, Discount 10% = 120.00 -> After discount = 1080.00, Tax 5% = 54.00 -> Total = 1134.00
        assertThat(response.getSubtotalAmount()).isEqualByComparingTo("1200.00");
        assertThat(response.getTotalAmount()).isEqualByComparingTo("1134.00");
        assertThat(response.getPaymentStatus()).isEqualTo(PaymentStatus.PENDING);
    }

    @Test
    @DisplayName("Non-billing staff is unauthorized from creating bills")
    void createBill_unauthorizedRole_shouldThrowException() {
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "patient_user", "PATIENT", null, null);
        BillRequest request = new BillRequest();
        request.setPatientId(UUID.randomUUID());

        assertThatThrownBy(() -> billingService.createBill(request, principal))
                .isInstanceOf(AuthorizationException.class);
    }

    @Test
    @DisplayName("Process payment successfully marks bill as PAID and returns receipt")
    void processPayment_withValidAmount_shouldMarkAsPaid() {
        UUID billId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "cashier", "BILLING_ADMIN", null, null);

        Bill bill = new Bill();
        bill.setId(billId);
        bill.setConsultationFee(new BigDecimal("500.00"));
        bill.recalculateTotals();

        when(billRepository.findById(billId)).thenReturn(Optional.of(bill));
        when(billRepository.save(any(Bill.class))).thenAnswer(invocation -> invocation.getArgument(0));
        when(paymentRepository.save(any(Payment.class))).thenAnswer(invocation -> invocation.getArgument(0));

        PaymentRequest req = new PaymentRequest();
        req.setPaymentMethod(PaymentMethod.CASH);
        req.setAmount(bill.getTotalAmount());
        req.setTransactionReference("CASH-REF-001");

        PaymentReceiptResponse receipt = billingService.processPayment(billId, req, principal);

        assertThat(receipt).isNotNull();
        assertThat(receipt.getStatus()).isEqualTo(PaymentStatus.PAID);
        assertThat(receipt.getAmountPaid()).isEqualByComparingTo(bill.getTotalAmount());
    }

    @Test
    @DisplayName("Cannot pay an already paid bill")
    void processPayment_alreadyPaid_shouldThrowException() {
        UUID billId = UUID.randomUUID();
        JwtPrincipal principal = new JwtPrincipal(UUID.randomUUID(), "cashier", "BILLING_ADMIN", null, null);

        Bill bill = new Bill();
        bill.setId(billId);
        bill.setConsultationFee(new BigDecimal("500.00"));
        bill.markPaid(PaymentMethod.CASH, "PREV-REF");

        when(billRepository.findById(billId)).thenReturn(Optional.of(bill));

        PaymentRequest req = new PaymentRequest();
        req.setPaymentMethod(PaymentMethod.CASH);
        req.setAmount(new BigDecimal("500.00"));

        assertThatThrownBy(() -> billingService.processPayment(billId, req, principal))
                .isInstanceOf(InvalidRequestException.class)
                .hasMessageContaining("already been paid");
    }
}
