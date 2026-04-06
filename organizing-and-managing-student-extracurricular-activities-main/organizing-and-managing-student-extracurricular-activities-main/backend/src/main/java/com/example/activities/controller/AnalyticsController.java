package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/analytics")
public class AnalyticsController {

    private final JsonStoreService store;

    public AnalyticsController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping("/overview")
    public Map<String, Object> overview() {
        List<Map<String, Object>> activities = store.readList("activities.json");
        List<Map<String, Object>> users = store.readList("users.json");
        List<Map<String, Object>> checkins = store.readList("checkins.json");
        return Map.of(
                "totalActivities", activities.size(),
                "totalUsers", users.size(),
                "totalCheckIns", checkins.size()
        );
    }

    @GetMapping("/categories")
    public List<Map<String, Object>> categories() {
        Map<String, Long> counts = new HashMap<>();
        for (Map<String, Object> activity : store.readList("activities.json")) {
            String category = String.valueOf(activity.getOrDefault("category", "Uncategorized"));
            counts.put(category, counts.getOrDefault(category, 0L) + 1L);
        }
        return counts.entrySet().stream()
                .map(e -> Map.<String, Object>of("category", e.getKey(), "count", e.getValue()))
                .toList();
    }

    @GetMapping("/weekly")
    public List<Map<String, Object>> weekly() {
        return dateSeries(7);
    }

    @GetMapping("/monthly")
    public List<Map<String, Object>> monthly() {
        return dateSeries(30);
    }

    @GetMapping("/top-activities")
    public List<Map<String, Object>> topActivities() {
        return store.readList("activities.json").stream()
            .sorted(Comparator.comparingInt((Map<String, Object> a) -> sizeOfList(a.get("registeredUsers"))).reversed())
                .limit(5)
                .map(a -> Map.<String, Object>of(
                        "id", a.get("id"),
                        "title", a.getOrDefault("title", "Untitled"),
                        "registrations", sizeOfList(a.get("registeredUsers"))
                ))
                .toList();
    }

    @GetMapping("/top-students")
    public List<Map<String, Object>> topStudents() {
        Map<String, Integer> attendance = new HashMap<>();
        for (Map<String, Object> checkin : store.readList("checkins.json")) {
            String userId = String.valueOf(checkin.get("userId"));
            attendance.put(userId, attendance.getOrDefault(userId, 0) + 1);
        }

        return attendance.entrySet().stream()
                .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
                .limit(5)
                .map(entry -> Map.<String, Object>of("userId", entry.getKey(), "checkins", entry.getValue()))
                .toList();
    }

    @GetMapping("/ratings")
    public Map<String, Object> ratings() {
        int total = 0;
        double sum = 0.0;
        for (Map<String, Object> activity : store.readList("activities.json")) {
            Object ratings = activity.get("ratings");
            if (ratings instanceof List<?> list) {
                for (Object item : list) {
                    if (item instanceof Map<?, ?> map) {
                        try {
                            sum += Double.parseDouble(String.valueOf(map.get("score")));
                            total++;
                        } catch (Exception ignored) {
                        }
                    }
                }
            }
        }
        return Map.of(
                "count", total,
                "average", total == 0 ? 0.0 : Math.round((sum / total) * 100.0) / 100.0
        );
    }

    @GetMapping("/heatmap")
    public List<Map<String, Object>> heatmap() {
        Map<String, Integer> perDay = new HashMap<>();
        DateTimeFormatter formatter = DateTimeFormatter.ISO_DATE;
        for (Map<String, Object> checkin : store.readList("checkins.json")) {
            String checkedInAt = String.valueOf(checkin.get("checkedInAt"));
            try {
                String day = LocalDate.parse(checkedInAt.substring(0, 10), formatter).toString();
                perDay.put(day, perDay.getOrDefault(day, 0) + 1);
            } catch (Exception ignored) {
            }
        }
        return perDay.entrySet().stream()
                .sorted(Map.Entry.comparingByKey())
                .map(e -> Map.<String, Object>of("date", e.getKey(), "value", e.getValue()))
                .toList();
    }

    private List<Map<String, Object>> dateSeries(int days) {
        Map<String, Integer> perDay = new HashMap<>();
        for (Map<String, Object> activity : store.readList("activities.json")) {
            String createdAt = String.valueOf(activity.get("createdAt"));
            if (createdAt != null && createdAt.length() >= 10) {
                String day = createdAt.substring(0, 10);
                perDay.put(day, perDay.getOrDefault(day, 0) + 1);
            }
        }

        List<Map<String, Object>> points = new ArrayList<>();
        LocalDate now = LocalDate.now(ZoneOffset.UTC);
        for (int i = days - 1; i >= 0; i--) {
            LocalDate day = now.minusDays(i);
            String key = day.toString();
            Map<String, Object> point = new LinkedHashMap<>();
            point.put("date", key);
            point.put("count", perDay.getOrDefault(key, 0));
            points.add(point);
        }
        return points;
    }

    private int sizeOfList(Object value) {
        if (value instanceof List<?> list) {
            return list.size();
        }
        return 0;
    }
}
