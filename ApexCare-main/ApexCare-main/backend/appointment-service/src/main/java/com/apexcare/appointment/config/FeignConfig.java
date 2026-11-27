package com.apexcare.appointment.config;

import feign.Logger;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Feign client configuration for appointment-service.
 * Header propagation (Auth & X-Request-Id) is handled by FeignAuthConfig.
 */
@Configuration(proxyBeanMethods = false)
public class FeignConfig {

    @Bean
    public Logger.Level feignLoggerLevel() {
        return Logger.Level.BASIC;
    }
}
