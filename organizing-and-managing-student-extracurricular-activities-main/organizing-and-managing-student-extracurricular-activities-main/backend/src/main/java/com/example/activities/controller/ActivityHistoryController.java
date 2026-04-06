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
@RequestMapping("/activity-history")
public class ActivityHistoryController {

    private final JsonStoreService store;

    public ActivityHistoryController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("activityHistory.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("activityHistory.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "History record not found")));
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("activityHistory.json").stream()
                .filter(h -> userId.equals(String.valueOf(h.get("userId"))))
                .toList();
    }

    @GetMapping("/activity/{activityId}")
    public List<Map<String, Object>> byActivity(@PathVariable String activityId) {
        return store.readList("activityHistory.json").stream()
                .filter(h -> activityId.equals(String.valueOf(h.get("activityId"))))
                .toList();
    }

    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> history = store.readList("activityHistory.json");
        Map<String, Object> item = new LinkedHashMap<>(payload);
        item.putIfAbsent("id", ApiUtils.prefixedId("history"));
        item.putIfAbsent("status", "registered");
        item.putIfAbsent("createdAt", ApiUtils.nowIso());
        history.add(item);
        store.writeList("activityHistory.json", history);
        return ResponseEntity.status(HttpStatus.CREATED).body(item);
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> update(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> history = store.readList("activityHistory.json");
        return store.findById(history, id)
                .<ResponseEntity<?>>map(item -> {
                    item.putAll(payload);
                    item.put("id", id);
                    item.put("updatedAt", ApiUtils.nowIso());
                    store.writeList("activityHistory.json", history);
                    return ResponseEntity.ok(item);
                })
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "History record not found")));
    }

    @PostMapping("/{id}/cancel")
    public ResponseEntity<?> cancel(@PathVariable String id) {
        return setStatus(id, "cancelled");
    }

    @PostMapping("/{id}/attend")
    public ResponseEntity<?> attend(@PathVariable String id) {
        return setStatus(id, "attended");
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> history = store.readList("activityHistory.json");
        boolean removed = history.removeIf(h -> id.equals(String.valueOf(h.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "History record not found"));
        }
        store.writeList("activityHistory.json", history);
        return ResponseEntity.ok(Map.of("message", "History record deleted"));
    }

    private ResponseEntity<?> setStatus(String id, String status) {
        List<Map<String, Object>> history = store.readList("activityHistory.json");
        return store.findById(history, id)
                .<ResponseEntity<?>>map(item -> {
                    item.put("status", status);
                    item.put("updatedAt", ApiUtils.nowIso());
                    store.writeList("activityHistory.json", history);
                    return ResponseEntity.ok(item);
                })
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "History record not found")));
    }
}
