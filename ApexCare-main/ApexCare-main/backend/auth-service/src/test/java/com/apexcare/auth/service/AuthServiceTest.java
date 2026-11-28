package com.apexcare.auth.service;

import com.apexcare.auth.dto.AuthTokenResponse;
import com.apexcare.auth.dto.LoginRequest;
import com.apexcare.auth.dto.UsernameCheckResponse;
import com.apexcare.auth.entity.Role;
import com.apexcare.auth.entity.User;
import com.apexcare.auth.exception.InvalidCredentialsException;
import com.apexcare.auth.exception.InvalidRequestException;
import com.apexcare.auth.repository.UserRepository;
import com.apexcare.auth.security.JwtService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    @Mock
    private UserRepository userRepository;

    @Mock
    private PasswordEncoder passwordEncoder;

    @Mock
    private JwtService jwtService;

    @Mock
    private CaptchaService captchaService;

    @Mock
    private EmailVerificationService emailVerificationService;

    @InjectMocks
    private AuthService authService;

    private LoginRequest createLoginRequest(String username, String password) {
        LoginRequest req = new LoginRequest();
        req.setUsername(username);
        req.setPassword(password);
        return req;
    }

    @Test
    @DisplayName("Successful login returns authentication token and user profile")
    void login_successful_shouldReturnTokenResponse() {
        LoginRequest request = createLoginRequest("testuser", "Password@123");

        User user = new User();
        user.setId(UUID.randomUUID());
        user.setUsername("testuser");
        user.setEmail("testuser@apexcare.com");
        user.setPasswordHash("$2a$10$hashedpassword");
        user.setRole(Role.PATIENT);
        user.setEnabled(true);
        user.setEmailVerified(true);
        user.setFirstName("Rahul");
        user.setLastName("Sharma");
        user.setCreatedAt(Instant.now());

        when(userRepository.findByUsernameIgnoreCase("testuser")).thenReturn(Optional.of(user));
        when(userRepository.save(any(User.class))).thenReturn(user);
        when(passwordEncoder.matches("Password@123", "$2a$10$hashedpassword")).thenReturn(true);
        when(jwtService.generateToken(any(), any(), any(), any(), any())).thenReturn("mock.jwt.token");

        AuthTokenResponse response = authService.login(request);

        assertThat(response).isNotNull();
        assertThat(response.getToken()).isEqualTo("mock.jwt.token");
        assertThat(response.getUsername()).isEqualTo("testuser");
        assertThat(response.getRole()).isEqualTo(Role.PATIENT);
    }

    @Test
    @DisplayName("Login with invalid password should throw InvalidCredentialsException")
    void login_withBadPassword_shouldThrowInvalidCredentialsException() {
        LoginRequest request = createLoginRequest("testuser", "WrongPassword");

        User user = new User();
        user.setUsername("testuser");
        user.setPasswordHash("$2a$10$hashedpassword");

        when(userRepository.findByUsernameIgnoreCase("testuser")).thenReturn(Optional.of(user));
        when(passwordEncoder.matches("WrongPassword", "$2a$10$hashedpassword")).thenReturn(false);

        assertThatThrownBy(() -> authService.login(request))
                .isInstanceOf(InvalidCredentialsException.class);
    }

    @Test
    @DisplayName("Login with unknown username should throw InvalidCredentialsException")
    void login_withUnknownUser_shouldThrowInvalidCredentialsException() {
        LoginRequest request = createLoginRequest("unknownuser", "Password@123");

        when(userRepository.findByUsernameIgnoreCase("unknownuser")).thenReturn(Optional.empty());
        when(userRepository.findByEmailIgnoreCase("unknownuser")).thenReturn(Optional.empty());

        assertThatThrownBy(() -> authService.login(request))
                .isInstanceOf(InvalidCredentialsException.class);
    }

    @Test
    @DisplayName("Auto-activates staff account if previously disabled on login")
    void login_whenAccountDisabled_shouldAutoActivateAndReturnToken() {
        LoginRequest request = createLoginRequest("doctor_sharma", "Doctor@123");

        User user = new User();
        user.setId(UUID.randomUUID());
        user.setUsername("doctor_sharma");
        user.setPasswordHash("$2a$10$hashedpassword");
        user.setRole(Role.DOCTOR);
        user.setEnabled(false); // Previously pending approval
        user.setEmailVerified(true);

        when(userRepository.findByUsernameIgnoreCase("doctor_sharma")).thenReturn(Optional.of(user));
        when(passwordEncoder.matches("Doctor@123", "$2a$10$hashedpassword")).thenReturn(true);
        when(userRepository.save(any(User.class))).thenReturn(user);
        when(jwtService.generateToken(any(), any(), any(), any(), any())).thenReturn("mock-jwt-token");

        AuthTokenResponse response = authService.login(request);
        assertThat(response).isNotNull();
        assertThat(response.getToken()).isEqualTo("mock-jwt-token");
    }

    @Test
    @DisplayName("Login blocked when user email is not verified")
    void login_whenEmailNotVerified_shouldThrowInvalidRequestException() {
        LoginRequest request = createLoginRequest("unverified_user", "Pass@123");

        User user = new User();
        user.setUsername("unverified_user");
        user.setPasswordHash("$2a$10$hashedpassword");
        user.setEnabled(true);
        user.setEmailVerified(false);

        when(userRepository.findByUsernameIgnoreCase("unverified_user")).thenReturn(Optional.of(user));
        when(passwordEncoder.matches("Pass@123", "$2a$10$hashedpassword")).thenReturn(true);

        assertThatThrownBy(() -> authService.login(request))
                .isInstanceOf(InvalidRequestException.class)
                .hasMessageContaining("email address is not verified");
    }

    @Test
    @DisplayName("Should validate username availability correctly")
    void checkUsernameAvailability_whenTaken_shouldReturnFalse() {
        when(userRepository.existsByUsernameIgnoreCase("existinguser")).thenReturn(true);

        UsernameCheckResponse response = authService.checkUsernameAvailability("existinguser");

        assertThat(response.isAvailable()).isFalse();
        assertThat(response.getMessage()).contains("already taken");
    }

    @Test
    @DisplayName("Should reject temporary or disposable email addresses")
    void validateEmail_withDisposableDomain_shouldThrowException() {
        assertThatThrownBy(() -> authService.validateEmail("scammer@mailinator.com"))
                .isInstanceOf(InvalidRequestException.class)
                .hasMessageContaining("disposable email domains are not allowed");
    }
}
