package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.*;

@RestController
@RequestMapping("/user-preferences")
public class UserPreferencesController {

    private final JsonStoreService store;

    public UserPreferencesController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping("/{userId}")
    public Map<String, Object> getByUser(@PathVariable String userId) {
        List<Map<String, Object>> prefs = store.readList("userPreferences.json");
        return prefs.stream()
                .filter(p -> userId.equals(String.valueOf(p.get("userId"))))
                .findFirst()
                .orElseGet(() -> defaultPreferences(userId));
    }

    @PutMapping("/{userId}")
    public Map<String, Object> update(@PathVariable String userId, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> prefs = store.readList("userPreferences.json");
        Map<String, Object> current = prefs.stream()
                .filter(p -> userId.equals(String.valueOf(p.get("userId"))))
                .findFirst()
                .orElseGet(() -> {
                    Map<String, Object> created = defaultPreferences(userId);
                    prefs.add(created);
                    return created;
                });

        payload.forEach(current::put);
        current.put("userId", userId);
        current.put("updatedAt", Instant.now().toString());

        store.writeList("userPreferences.json", prefs);
        return current;
    }

    @PostMapping("/{userId}/update-from-activity")
    public Map<String, Object> updateFromActivity(@PathVariable String userId, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> prefs = store.readList("userPreferences.json");
        Map<String, Object> current = prefs.stream()
                .filter(p -> userId.equals(String.valueOf(p.get("userId"))))
                .findFirst()
                .orElseGet(() -> {
                    Map<String, Object> created = defaultPreferences(userId);
                    prefs.add(created);
                    return created;
                });

        List<Map<String, Object>> activityHistory = objectList(current, "activityHistory");
        Map<String, Object> entry = new LinkedHashMap<>();
        entry.put("activityId", payload.get("activityId"));
        entry.put("interaction", payload.get("interaction"));
        entry.put("timestamp", Instant.now().toString());
        activityHistory.add(entry);

        current.put("activityHistory", activityHistory);
        current.put("updatedAt", Instant.now().toString());

        store.writeList("userPreferences.json", prefs);
        return current;
    }

    private Map<String, Object> defaultPreferences(String userId) {
        Map<String, Object> prefs = new LinkedHashMap<>();
        prefs.put("userId", userId);
        prefs.put("preferredTags", new ArrayList<>());
        prefs.put("preferredCategories", new ArrayList<>());
        prefs.put("activityHistory", new ArrayList<>());
        prefs.put("updatedAt", Instant.now().toString());
        return prefs;
    }

    @SuppressWarnings("unchecked")
    private List<Map<String, Object>> objectList(Map<String, Object> parent, String key) {
        Object value = parent.get(key);
        if (value instanceof List<?> list) {
            return (List<Map<String, Object>>) list;
        }
        return new ArrayList<>();
    }
}
