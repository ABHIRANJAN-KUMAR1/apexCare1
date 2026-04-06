package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/checkins")
public class CheckinsController {

    private final JsonStoreService store;

    public CheckinsController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("checkins.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("checkins.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Check-in not found")));
    }

    @GetMapping("/activity/{activityId}")
    public List<Map<String, Object>> byActivity(@PathVariable String activityId) {
        return store.readList("checkins.json")
                .stream()
                .filter(c -> activityId.equals(String.valueOf(c.get("activityId"))))
                .toList();
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("checkins.json")
                .stream()
                .filter(c -> userId.equals(String.valueOf(c.get("userId"))))
                .toList();
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> checkIn(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> checkins = store.readList("checkins.json");
        Map<String, Object> item = new LinkedHashMap<>(payload);
        item.putIfAbsent("id", ApiUtils.prefixedId("checkin"));
        item.put("checkedInAt", ApiUtils.nowIso());
        item.put("status", "checked-in");

        checkins.add(item);
        store.writeList("checkins.json", checkins);

        return ResponseEntity.status(HttpStatus.CREATED).body(item);
    }

    @PostMapping("/bulk")
    public ResponseEntity<Map<String, Object>> bulkCheckIn(@RequestBody Map<String, Object> payload) {
        String activityId = String.valueOf(payload.get("activityId"));
        String checkedInBy = String.valueOf(payload.get("checkedInBy"));
        List<Map<String, Object>> checkins = store.readList("checkins.json");

        int created = 0;
        Object userIdsObj = payload.get("userIds");
        if (userIdsObj instanceof List<?> userIds) {
            for (Object userIdObj : userIds) {
                Map<String, Object> item = new LinkedHashMap<>();
                item.put("id", ApiUtils.prefixedId("checkin"));
                item.put("activityId", activityId);
                item.put("userId", String.valueOf(userIdObj));
                item.put("checkedInBy", checkedInBy);
                item.put("checkedInAt", ApiUtils.nowIso());
                item.put("status", "checked-in");
                checkins.add(item);
                created++;
            }
        }

        store.writeList("checkins.json", checkins);
        return ResponseEntity.status(HttpStatus.CREATED).body(Map.of("created", created));
    }

    @PostMapping("/{id}/checkout")
    public ResponseEntity<?> checkout(@PathVariable String id) {
        List<Map<String, Object>> checkins = store.readList("checkins.json");
        Optional<Map<String, Object>> found = store.findById(checkins, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Check-in not found"));
        }

        Map<String, Object> checkin = found.get();
        checkin.put("checkedOutAt", ApiUtils.nowIso());
        checkin.put("status", "checked-out");
        store.writeList("checkins.json", checkins);

        return ResponseEntity.ok(checkin);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> checkins = store.readList("checkins.json");
        boolean removed = checkins.removeIf(c -> id.equals(String.valueOf(c.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Check-in not found"));
        }
        store.writeList("checkins.json", checkins);
        return ResponseEntity.ok(Map.of("message", "Check-in deleted"));
    }

    @PostMapping("/qr-token/{activityId}")
    public ResponseEntity<?> generateQrToken(@PathVariable String activityId) {
        List<Map<String, Object>> tokens = store.readList("qrTokens.json");
        String token = ApiUtils.prefixedId("qr");
        Map<String, Object> entry = new LinkedHashMap<>();
        entry.put("id", ApiUtils.prefixedId("qr_token"));
        entry.put("token", token);
        entry.put("activityId", activityId);
        entry.put("expiresAt", System.currentTimeMillis() + 1000L * 60L * 60L * 2L);
        entry.put("createdAt", ApiUtils.nowIso());
        tokens.add(entry);
        store.writeList("qrTokens.json", tokens);
        return ResponseEntity.ok(Map.of("token", token, "activityId", activityId));
    }

    @PostMapping("/qr-checkin")
    public ResponseEntity<?> qrCheckIn(@RequestBody Map<String, Object> payload) {
        String token = String.valueOf(payload.get("token"));
        String userId = String.valueOf(payload.get("userId"));

        List<Map<String, Object>> tokens = store.readList("qrTokens.json");
        Optional<Map<String, Object>> tokenEntry = tokens.stream()
                .filter(t -> token.equals(String.valueOf(t.get("token"))))
                .findFirst();

        if (tokenEntry.isEmpty()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", "Invalid QR token"));
        }

        long expiresAt = Long.parseLong(String.valueOf(tokenEntry.get().get("expiresAt")));
        if (System.currentTimeMillis() > expiresAt) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", "QR token expired"));
        }

        Map<String, Object> checkin = new LinkedHashMap<>();
        checkin.put("id", ApiUtils.prefixedId("checkin"));
        checkin.put("activityId", tokenEntry.get().get("activityId"));
        checkin.put("userId", userId);
        checkin.put("checkedInAt", ApiUtils.nowIso());
        checkin.put("status", "checked-in");

        List<Map<String, Object>> checkins = store.readList("checkins.json");
        checkins.add(checkin);
        store.writeList("checkins.json", checkins);
        return ResponseEntity.status(HttpStatus.CREATED).body(checkin);
    }

    @GetMapping("/report/{activityId}")
    public Map<String, Object> report(@PathVariable String activityId) {
        List<Map<String, Object>> items = store.readList("checkins.json")
                .stream()
                .filter(c -> activityId.equals(String.valueOf(c.get("activityId"))))
                .toList();

        long checkedOut = items.stream()
                .filter(c -> "checked-out".equals(String.valueOf(c.get("status"))))
                .count();

        return Map.of(
                "activityId", activityId,
                "totalCheckIns", items.size(),
                "checkedOut", checkedOut,
                "active", items.size() - checkedOut,
                "records", items
        );
    }
}
