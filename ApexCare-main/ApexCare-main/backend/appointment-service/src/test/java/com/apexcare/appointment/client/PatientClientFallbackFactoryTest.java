package com.apexcare.appointment.client;

import com.apexcare.appointment.exception.ServiceUnavailableException;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class PatientClientFallbackFactoryTest {

    @Test
    @DisplayName("Fallback factory returns fallback client that throws ServiceUnavailableException on failure")
    void fallbackFactory_shouldThrowServiceUnavailableException() {
        PatientClientFallbackFactory factory = new PatientClientFallbackFactory();
        Throwable cause = new RuntimeException("Connection refused (Connection timeout)");

        PatientClient client = factory.create(cause);
        assertThat(client).isNotNull();

        assertThatThrownBy(() -> client.getPatient(UUID.randomUUID()))
                .isInstanceOf(ServiceUnavailableException.class)
                .hasMessageContaining("Patient Service is unavailable");
    }
}
