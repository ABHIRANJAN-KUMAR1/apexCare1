package com.apexcare.auth.security;

import com.apexcare.auth.entity.Role;
import com.apexcare.auth.exception.InvalidCredentialsException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class JwtServiceTest {

    private JwtService jwtService;
    private final String testSecret = "my-super-secret-key-that-is-at-least-thirty-two-bytes-long!";

    @BeforeEach
    void setUp() {
        jwtService = new JwtService(testSecret, Duration.ofHours(1));
    }

    @Test
    @DisplayName("Should generate a valid JWT token with claims and parse principal successfully")
    void generateToken_shouldReturnValidToken() {
        UUID userId = UUID.randomUUID();
        String username = "doctor_ananya";
        Role role = Role.DOCTOR;
        String doctorCode = "DOC-101";

        String token = jwtService.generateToken(userId, username, role, null, doctorCode);

        assertThat(token).isNotBlank();
        assertThat(jwtService.isValid(token)).isTrue();

        JwtPrincipal principal = jwtService.parse(token);
        assertThat(principal).isNotNull();
        assertThat(principal.userId()).isEqualTo(userId);
        assertThat(principal.username()).isEqualTo(username);
        assertThat(principal.role()).isEqualTo(role);
        assertThat(principal.doctorCode()).isEqualTo(doctorCode);
    }

    @Test
    @DisplayName("Should reject tampered or corrupted JWT token with InvalidCredentialsException")
    void validateToken_shouldThrowWhenTokenIsTampered() {
        UUID userId = UUID.randomUUID();
        String token = jwtService.generateToken(userId, "testuser", Role.PATIENT, null, null);
        String tamperedToken = token.substring(0, token.length() - 5) + "abcde";

        assertThatThrownBy(() -> jwtService.parse(tamperedToken))
                .isInstanceOf(InvalidCredentialsException.class);
    }

    @Test
    @DisplayName("Should throw IllegalArgumentException when generating token without userId or role")
    void generateToken_shouldValidateRequiredInputs() {
        assertThatThrownBy(() -> jwtService.generateToken(null, "user", Role.PATIENT, null, null))
                .isInstanceOf(IllegalArgumentException.class);

        assertThatThrownBy(() -> jwtService.generateToken(UUID.randomUUID(), "user", null, null, null))
                .isInstanceOf(IllegalArgumentException.class);
    }
}
