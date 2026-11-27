package com.apexcare.appointment.client;

import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.GenerateBillRequest;
import com.apexcare.appointment.exception.ServiceUnavailableException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cloud.openfeign.FallbackFactory;
import org.springframework.stereotype.Component;

@Component
public class BillingClientFallbackFactory implements FallbackFactory<BillingClient> {

    private static final Logger log =
            LoggerFactory.getLogger(BillingClientFallbackFactory.class);

    @Override
    public BillingClient create(Throwable cause) {
        return new BillingClient() {
            @Override
            public ApiResponse<Object> generateFromAppointment(GenerateBillRequest request) {
                log.error("Billing service unavailable for request {}: {}",
                        request, cause.getMessage(), cause);
                throw new ServiceUnavailableException("Billing Service is unavailable");
            }
        };
    }
}

