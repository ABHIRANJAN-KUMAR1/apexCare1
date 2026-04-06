package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/reminders")
public class RemindersController {

    private final JsonStoreService store;

    public RemindersController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("reminders.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("reminders.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Reminder not found")));
    }

    @GetMapping("/activity/{activityId}")
    public List<Map<String, Object>> byActivity(@PathVariable String activityId) {
        return store.readList("reminders.json").stream()
                .filter(r -> activityId.equals(String.valueOf(r.get("activityId"))))
                .toList();
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("reminders.json").stream()
                .filter(r -> userId.equals(String.valueOf(r.get("userId"))))
                .toList();
    }

    @GetMapping("/pending/now")
    public List<Map<String, Object>> pendingNow() {
        Instant now = Instant.now();
        return store.readList("reminders.json").stream()
                .filter(r -> !Boolean.TRUE.equals(r.get("sent")))
                .filter(r -> {
                    try {
                        return !Instant.parse(String.valueOf(r.get("reminderTime"))).isAfter(now);
                    } catch (Exception ex) {
                        return false;
                    }
                })
                .toList();
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> reminders = store.readList("reminders.json");
        Map<String, Object> reminder = new LinkedHashMap<>(payload);
        reminder.putIfAbsent("id", ApiUtils.prefixedId("reminder"));
        reminder.putIfAbsent("sent", false);
        reminder.putIfAbsent("createdAt", ApiUtils.nowIso());
        reminders.add(reminder);
        store.writeList("reminders.json", reminders);
        return ResponseEntity.status(HttpStatus.CREATED).body(reminder);
    }

    @PostMapping("/{id}/send")
    public ResponseEntity<?> send(@PathVariable String id) {
        List<Map<String, Object>> reminders = store.readList("reminders.json");
        return store.findById(reminders, id)
                .<ResponseEntity<?>>map(r -> {
                    r.put("sent", true);
                    r.put("sentAt", ApiUtils.nowIso());
                    store.writeList("reminders.json", reminders);
                    return ResponseEntity.ok(r);
                })
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Reminder not found")));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> reminders = store.readList("reminders.json");
        boolean removed = reminders.removeIf(r -> id.equals(String.valueOf(r.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Reminder not found"));
        }
        store.writeList("reminders.json", reminders);
        return ResponseEntity.ok(Map.of("message", "Reminder deleted"));
    }
}
