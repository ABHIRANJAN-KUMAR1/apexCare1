package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/notification-settings")
public class NotificationSettingsController {

    private final JsonStoreService store;

    public NotificationSettingsController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping("/{userId}")
    public Map<String, Object> get(@PathVariable String userId) {
        List<Map<String, Object>> list = store.readList("notificationSettings.json");
        return list.stream()
                .filter(s -> userId.equals(String.valueOf(s.get("userId"))))
                .findFirst()
                .orElseGet(() -> defaultSettings(userId));
    }

    @PutMapping("/{userId}")
    public Map<String, Object> update(@PathVariable String userId, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> list = store.readList("notificationSettings.json");
        Map<String, Object> settings = list.stream()
                .filter(s -> userId.equals(String.valueOf(s.get("userId"))))
                .findFirst()
                .orElseGet(() -> {
                    Map<String, Object> created = defaultSettings(userId);
                    list.add(created);
                    return created;
                });

        settings.putAll(payload);
        settings.put("userId", userId);
        settings.put("updatedAt", ApiUtils.nowIso());
        store.writeList("notificationSettings.json", list);
        return settings;
    }

    private Map<String, Object> defaultSettings(String userId) {
        Map<String, Object> settings = new LinkedHashMap<>();
        settings.put("id", ApiUtils.prefixedId("notification_setting"));
        settings.put("userId", userId);
        settings.put("email", true);
        settings.put("push", true);
        settings.put("inApp", true);
        settings.put("quietHours", new ArrayList<>());
        settings.put("updatedAt", ApiUtils.nowIso());
        return settings;
    }
}
