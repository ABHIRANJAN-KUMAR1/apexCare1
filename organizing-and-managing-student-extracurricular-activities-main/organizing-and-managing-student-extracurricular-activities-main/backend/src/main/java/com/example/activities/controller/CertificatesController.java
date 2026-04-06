package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/certificates")
public class CertificatesController {

    private final JsonStoreService store;

    public CertificatesController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("certificates.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("certificates.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Certificate not found")));
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("certificates.json").stream()
                .filter(c -> userId.equals(String.valueOf(c.get("userId"))))
                .toList();
    }

    @GetMapping("/activity/{activityId}")
    public List<Map<String, Object>> byActivity(@PathVariable String activityId) {
        return store.readList("certificates.json").stream()
                .filter(c -> activityId.equals(String.valueOf(c.get("activityId"))))
                .toList();
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> issue(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> certificates = store.readList("certificates.json");

        String activityId = String.valueOf(payload.get("activityId"));
        String userId = String.valueOf(payload.get("userId"));

        Map<String, Object> certificate = new LinkedHashMap<>();
        certificate.put("id", ApiUtils.prefixedId("certificate"));
        certificate.put("activityId", activityId);
        certificate.put("userId", userId);
        certificate.put("verifyCode", ApiUtils.prefixedId("verify"));
        certificate.put("issuedAt", ApiUtils.nowIso());

        certificates.add(certificate);
        store.writeList("certificates.json", certificates);
        return ResponseEntity.status(HttpStatus.CREATED).body(certificate);
    }

    @GetMapping("/verify/{id}")
    public Map<String, Object> verify(@PathVariable String id) {
        return store.findById(store.readList("certificates.json"), id)
                .map(cert -> Map.<String, Object>of("valid", true, "certificate", cert))
                .orElseGet(() -> Map.of("valid", false));
    }
}
