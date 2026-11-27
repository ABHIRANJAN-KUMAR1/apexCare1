package com.apexcare.appointment.client;

import com.apexcare.appointment.config.FeignConfig;
import com.apexcare.appointment.dto.ApiResponse;
import com.apexcare.appointment.dto.PatientRemote;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.UUID;

@FeignClient(
        name = "patient-service",
        path = "/api/patients",
        fallbackFactory = PatientClientFallbackFactory.class,
        configuration = FeignConfig.class,
        url = "${patient-service.url:http://localhost:8082}"
)
public interface PatientClient {

    @GetMapping("/{id}")
    ApiResponse<PatientRemote> getPatient(@PathVariable("id") UUID id);
}
