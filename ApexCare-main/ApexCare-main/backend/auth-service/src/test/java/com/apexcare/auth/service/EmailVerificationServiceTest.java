package com.apexcare.auth.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.mail.javamail.JavaMailSender;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.mock;

class EmailVerificationServiceTest {

    private EmailVerificationService emailVerificationService;

    @BeforeEach
    void setUp() {
        @SuppressWarnings("unchecked")
        ObjectProvider<JavaMailSender> mailProvider = mock(ObjectProvider.class);
        emailVerificationService = new EmailVerificationService(mailProvider);
    }

    @Test
    @DisplayName("Should return false when verifying with blank email or otp")
    void verifyOtp_withBlankInputs_shouldReturnFalse() {
        assertThat(emailVerificationService.verifyOtp("", "123456")).isFalse();
        assertThat(emailVerificationService.verifyOtp("user@test.com", "")).isFalse();
        assertThat(emailVerificationService.verifyOtp(null, "123456")).isFalse();
    }

    @Test
    @DisplayName("Should return false when verifying an email that has no OTP requested")
    void verifyOtp_nonExistentRequest_shouldReturnFalse() {
        assertThat(emailVerificationService.verifyOtp("unregistered@example.com", "999999")).isFalse();
    }
}
