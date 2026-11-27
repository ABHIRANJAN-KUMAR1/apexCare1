package com.apexcare.appointment.client;

import com.apexcare.appointment.config.FeignConfig;
import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.GenerateBillRequest;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

@FeignClient(
        name = "billing-service",
        path = "/api/billing",
        fallbackFactory = BillingClientFallbackFactory.class,
        configuration = FeignConfig.class,
        url = "${billing-service.url:http://localhost:8084}"
)
public interface BillingClient {

    @PostMapping("/generate")
    ApiResponse<Object> generateFromAppointment(
            @RequestBody GenerateBillRequest request
    );
}
