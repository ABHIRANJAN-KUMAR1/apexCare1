package com.apexcare.appointment.client;

import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.DoctorRemote;
import com.apexcare.appointment.exception.ServiceUnavailableException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cloud.openfeign.FallbackFactory;
import org.springframework.stereotype.Component;

import java.util.UUID;

@Component
public class AuthClientFallbackFactory implements FallbackFactory<AuthClient> {

    private static final Logger log =
            LoggerFactory.getLogger(AuthClientFallbackFactory.class);

    @Override
    public AuthClient create(Throwable cause) {
        return new AuthClient() {
            @Override
            public ApiResponse<DoctorRemote> getDoctor(UUID id) {
                log.error("Auth service unavailable while fetching doctor id={}: {}",
                        id, cause.getMessage(), cause);
                throw new ServiceUnavailableException(
                        "Auth Service is unavailable. Doctor validation cannot be completed.");
            }
        };
    }
}

