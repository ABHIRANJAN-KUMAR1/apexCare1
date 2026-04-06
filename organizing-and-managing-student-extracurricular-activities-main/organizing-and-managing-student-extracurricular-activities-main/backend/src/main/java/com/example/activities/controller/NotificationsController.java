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
@RequestMapping("/notifications")
public class NotificationsController {

    private final JsonStoreService store;

    public NotificationsController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("notifications.json");
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("notifications.json").stream()
                .filter(n -> userId.equals(String.valueOf(n.get("userId"))))
                .toList();
    }

    @GetMapping("/role/{role}")
    public List<Map<String, Object>> byRole(@PathVariable String role) {
        return store.readList("notifications.json").stream()
                .filter(n -> role.equalsIgnoreCase(String.valueOf(n.get("role"))))
                .toList();
    }

    @GetMapping("/unread/{userId}")
    public Map<String, Object> unreadCount(@PathVariable String userId) {
        long count = store.readList("notifications.json").stream()
                .filter(n -> userId.equals(String.valueOf(n.get("userId"))))
                .filter(n -> !Boolean.TRUE.equals(n.get("read")))
                .count();
        return Map.of("count", count);
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> notifications = store.readList("notifications.json");
        Map<String, Object> item = new LinkedHashMap<>(payload);
        item.putIfAbsent("id", ApiUtils.prefixedId("notification"));
        item.putIfAbsent("read", false);
        item.putIfAbsent("createdAt", ApiUtils.nowIso());
        notifications.add(item);
        store.writeList("notifications.json", notifications);
        return ResponseEntity.status(HttpStatus.CREATED).body(item);
    }

    @PutMapping("/{id}/read")
    public ResponseEntity<?> markAsRead(@PathVariable String id) {
        List<Map<String, Object>> notifications = store.readList("notifications.json");
        Optional<Map<String, Object>> found = store.findById(notifications, id);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Notification not found"));
        }
        found.get().put("read", true);
        found.get().put("readAt", ApiUtils.nowIso());
        store.writeList("notifications.json", notifications);
        return ResponseEntity.ok(found.get());
    }

    @PutMapping("/read-all/{userId}")
    public Map<String, Object> markAllAsRead(@PathVariable String userId) {
        List<Map<String, Object>> notifications = store.readList("notifications.json");
        int affected = 0;
        for (Map<String, Object> notification : notifications) {
            if (userId.equals(String.valueOf(notification.get("userId"))) && !Boolean.TRUE.equals(notification.get("read"))) {
                notification.put("read", true);
                notification.put("readAt", ApiUtils.nowIso());
                affected++;
            }
        }
        store.writeList("notifications.json", notifications);
        return Map.of("updated", affected);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> notifications = store.readList("notifications.json");
        boolean removed = notifications.removeIf(n -> id.equals(String.valueOf(n.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Notification not found"));
        }
        store.writeList("notifications.json", notifications);
        return ResponseEntity.ok(Map.of("message", "Notification deleted"));
    }

    @DeleteMapping("/clear/{userId}")
    public Map<String, Object> clearRead(@PathVariable String userId) {
        List<Map<String, Object>> notifications = store.readList("notifications.json");
        int before = notifications.size();
        notifications.removeIf(n -> userId.equals(String.valueOf(n.get("userId"))) && Boolean.TRUE.equals(n.get("read")));
        store.writeList("notifications.json", notifications);
        return Map.of("removed", before - notifications.size());
    }
}
