package com.apexcare.appointment.client;

import com.apexcare.appointment.config.FeignConfig;
import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.DoctorRemote;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.UUID;

@FeignClient(
        name = "auth-service",
        path = "/api/auth",
        fallbackFactory = AuthClientFallbackFactory.class,
        configuration = FeignConfig.class,
        url = "${auth-service.url:http://localhost:8081}"
)
public interface AuthClient {

    @GetMapping("/doctors/{id}")
    ApiResponse<DoctorRemote> getDoctor(@PathVariable("id") UUID id);
}
