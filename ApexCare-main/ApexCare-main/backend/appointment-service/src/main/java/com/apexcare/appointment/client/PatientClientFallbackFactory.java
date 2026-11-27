package com.apexcare.appointment.client;

import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.PatientRemote;
import com.apexcare.appointment.exception.ServiceUnavailableException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cloud.openfeign.FallbackFactory;
import org.springframework.stereotype.Component;

import java.util.UUID;

@Component
public class PatientClientFallbackFactory implements FallbackFactory<PatientClient> {

    private static final Logger log =
            LoggerFactory.getLogger(PatientClientFallbackFactory.class);

    @Override
    public PatientClient create(Throwable cause) {
        return new PatientClient() {
            @Override
            public ApiResponse<PatientRemote> getPatient(UUID id) {
                log.error("Patient service unavailable while fetching patient id={}: {}",
                        id, cause.getMessage(), cause);
                throw new ServiceUnavailableException(
                        "Patient Service is unavailable. Appointment cannot be validated right now.");
            }
        };
    }
}

