package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/calendar")
public class CalendarController {

    private final JsonStoreService store;

    public CalendarController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> allEvents() {
        return toEvents(store.readList("activities.json"));
    }

    @GetMapping("/date/{date}")
    public List<Map<String, Object>> byDate(@PathVariable String date) {
        return toEvents(store.readList("activities.json").stream()
                .filter(a -> String.valueOf(a.getOrDefault("date", "")).startsWith(date))
                .toList());
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return toEvents(store.readList("activities.json").stream()
                .filter(a -> {
                    Object users = a.get("registeredUsers");
                    return users instanceof List<?> list && list.stream().anyMatch(u -> userId.equals(String.valueOf(u)));
                })
                .toList());
    }

    private List<Map<String, Object>> toEvents(List<Map<String, Object>> activities) {
        List<Map<String, Object>> events = new ArrayList<>();
        for (Map<String, Object> activity : activities) {
            Map<String, Object> event = new LinkedHashMap<>();
            event.put("id", activity.get("id"));
            event.put("title", activity.getOrDefault("title", "Untitled Activity"));
            event.put("date", activity.get("date"));
            event.put("time", activity.get("time"));
            event.put("location", activity.get("location"));
            event.put("activity", activity);
            events.add(event);
        }
        return events;
    }
}
