package com.example.activities.util;

import java.time.Instant;
import java.util.UUID;

public final class ApiUtils {

    private ApiUtils() {
    }

    public static String prefixedId(String prefix) {
        return prefix + "_" + UUID.randomUUID().toString().replace("-", "").substring(0, 12);
    }

    public static String nowIso() {
        return Instant.now().toString();
    }

    public static String asString(Object value) {
        return value == null ? null : String.valueOf(value);
    }

    public static String extractBearerToken(String authorization) {
        if (authorization == null || !authorization.startsWith("Bearer ")) {
            return null;
        }
        return authorization.substring("Bearer ".length());
    }
}
