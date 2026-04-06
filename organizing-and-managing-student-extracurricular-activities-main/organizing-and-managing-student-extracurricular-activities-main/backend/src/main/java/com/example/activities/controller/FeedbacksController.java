package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/feedbacks")
public class FeedbacksController {

    private final JsonStoreService store;

    public FeedbacksController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("feedbacks.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("feedbacks.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Feedback not found")));
    }

    @GetMapping("/activity/{activityId}")
    public List<Map<String, Object>> byActivity(@PathVariable String activityId) {
        return store.readList("feedbacks.json").stream()
                .filter(f -> activityId.equals(String.valueOf(f.get("activityId"))))
                .toList();
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("feedbacks.json").stream()
                .filter(f -> userId.equals(String.valueOf(f.get("userId"))))
                .toList();
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> feedbacks = store.readList("feedbacks.json");
        Map<String, Object> feedback = new LinkedHashMap<>(payload);
        feedback.putIfAbsent("id", ApiUtils.prefixedId("feedback"));
        feedback.putIfAbsent("createdAt", ApiUtils.nowIso());
        feedbacks.add(feedback);
        store.writeList("feedbacks.json", feedbacks);
        return ResponseEntity.status(HttpStatus.CREATED).body(feedback);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> feedbacks = store.readList("feedbacks.json");
        Optional<Map<String, Object>> found = store.findById(feedbacks, id);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Feedback not found"));
        }
        feedbacks.remove(found.get());
        store.writeList("feedbacks.json", feedbacks);
        return ResponseEntity.ok(Map.of("message", "Feedback deleted"));
    }
}
