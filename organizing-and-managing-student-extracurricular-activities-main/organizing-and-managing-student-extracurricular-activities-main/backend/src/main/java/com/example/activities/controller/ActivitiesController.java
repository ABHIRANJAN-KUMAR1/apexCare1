package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/activities")
public class ActivitiesController {

    private final JsonStoreService store;

    public ActivitiesController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> getAll() {
        return store.readList("activities.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getById(@PathVariable String id) {
        return store.findById(store.readList("activities.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found")));
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> activities = store.readList("activities.json");

        Map<String, Object> activity = new LinkedHashMap<>(payload);
        activity.putIfAbsent("id", ApiUtils.prefixedId("activity"));
        activity.putIfAbsent("registeredUsers", new ArrayList<>());
        activity.putIfAbsent("waitlistUsers", new ArrayList<>());
        activity.putIfAbsent("comments", new ArrayList<>());
        activity.putIfAbsent("ratings", new ArrayList<>());
        activity.putIfAbsent("photos", new ArrayList<>());
        activity.putIfAbsent("createdAt", ApiUtils.nowIso());
        activity.put("updatedAt", ApiUtils.nowIso());

        activities.add(activity);
        store.writeList("activities.json", activities);
        return ResponseEntity.status(HttpStatus.CREATED).body(activity);
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> update(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        payload.forEach(activity::put);
        activity.put("id", id);
        activity.put("updatedAt", ApiUtils.nowIso());

        store.writeList("activities.json", activities);
        return ResponseEntity.ok(activity);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        boolean removed = activities.removeIf(a -> id.equals(String.valueOf(a.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }
        store.writeList("activities.json", activities);
        return ResponseEntity.ok(Map.of("message", "Activity deleted"));
    }

    @PostMapping("/{id}/register")
    public ResponseEntity<?> register(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        return mutateRegistration(id, payload, true);
    }

    @PostMapping("/{id}/unregister")
    public ResponseEntity<?> unregister(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        return mutateRegistration(id, payload, false);
    }

    @PostMapping("/{id}/waitlist")
    public ResponseEntity<?> joinWaitlist(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        return mutateWaitlist(id, payload, true);
    }

    @PostMapping("/{id}/leave-waitlist")
    public ResponseEntity<?> leaveWaitlist(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        return mutateWaitlist(id, payload, false);
    }

    @PostMapping("/{id}/comments")
    public ResponseEntity<?> addComment(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<Map<String, Object>> comments = objectList(activity, "comments");

        Map<String, Object> comment = new LinkedHashMap<>();
        comment.put("id", ApiUtils.prefixedId("comment"));
        comment.put("userId", payload.get("userId"));
        comment.put("userName", payload.get("userName"));
        comment.put("content", payload.get("content"));
        comment.put("createdAt", ApiUtils.nowIso());

        comments.add(comment);
        activity.put("comments", comments);
        store.writeList("activities.json", activities);

        return ResponseEntity.status(HttpStatus.CREATED).body(comment);
    }

    @DeleteMapping("/{id}/comments/{commentId}")
    public ResponseEntity<?> deleteComment(@PathVariable String id, @PathVariable String commentId) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<Map<String, Object>> comments = objectList(activity, "comments");
        boolean removed = comments.removeIf(c -> commentId.equals(String.valueOf(c.get("id"))));

        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Comment not found"));
        }

        activity.put("comments", comments);
        store.writeList("activities.json", activities);
        return ResponseEntity.ok(Map.of("message", "Comment deleted"));
    }

    @PostMapping("/{id}/ratings")
    public ResponseEntity<?> addRating(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<Map<String, Object>> ratings = objectList(activity, "ratings");

        String userId = String.valueOf(payload.get("userId"));
        ratings.removeIf(r -> userId.equals(String.valueOf(r.get("userId"))));

        Map<String, Object> rating = new LinkedHashMap<>();
        rating.put("id", ApiUtils.prefixedId("rating"));
        rating.put("userId", payload.get("userId"));
        rating.put("userName", payload.get("userName"));
        rating.put("score", payload.get("score"));
        rating.put("review", payload.get("review"));
        rating.put("createdAt", ApiUtils.nowIso());

        ratings.add(rating);
        activity.put("ratings", ratings);
        store.writeList("activities.json", activities);

        return ResponseEntity.status(HttpStatus.CREATED).body(rating);
    }

    @PostMapping("/{id}/photos")
    public ResponseEntity<?> addPhoto(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<Map<String, Object>> photos = objectList(activity, "photos");

        Map<String, Object> photo = new LinkedHashMap<>();
        photo.put("id", ApiUtils.prefixedId("photo"));
        photo.put("url", payload.get("url"));
        photo.put("caption", payload.get("caption"));
        photo.put("uploadedBy", payload.get("uploadedBy"));
        photo.put("createdAt", ApiUtils.nowIso());

        photos.add(photo);
        activity.put("photos", photos);
        activity.put("updatedAt", ApiUtils.nowIso());
        store.writeList("activities.json", activities);

        return ResponseEntity.status(HttpStatus.CREATED).body(photo);
    }

    @GetMapping("/categories")
    public List<Map<String, Object>> getCategories() {
        return store.readList("categories.json");
    }

    @PostMapping("/categories")
    public ResponseEntity<Map<String, Object>> addCategory(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> categories = store.readList("categories.json");
        Map<String, Object> category = new LinkedHashMap<>();
        category.put("id", ApiUtils.prefixedId("category"));
        category.put("name", payload.get("name"));
        category.put("createdAt", ApiUtils.nowIso());
        categories.add(category);
        store.writeList("categories.json", categories);
        return ResponseEntity.status(HttpStatus.CREATED).body(category);
    }

    @PutMapping("/categories/{id}")
    public ResponseEntity<?> updateCategory(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> categories = store.readList("categories.json");
        Optional<Map<String, Object>> found = store.findById(categories, id);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Category not found"));
        }
        Map<String, Object> category = found.get();
        category.putAll(payload);
        category.put("id", id);
        category.put("updatedAt", ApiUtils.nowIso());
        store.writeList("categories.json", categories);
        return ResponseEntity.ok(category);
    }

    @DeleteMapping("/categories/{id}")
    public ResponseEntity<?> deleteCategory(@PathVariable String id) {
        List<Map<String, Object>> categories = store.readList("categories.json");
        boolean removed = categories.removeIf(c -> id.equals(String.valueOf(c.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Category not found"));
        }
        store.writeList("categories.json", categories);
        return ResponseEntity.ok(Map.of("message", "Category deleted"));
    }

    @GetMapping("/stats")
    public Map<String, Object> stats() {
        List<Map<String, Object>> activities = store.readList("activities.json");
        int totalRegistrations = activities.stream()
                .mapToInt(a -> stringList(a, "registeredUsers").size())
                .sum();
        int totalWaitlist = activities.stream()
                .mapToInt(a -> stringList(a, "waitlistUsers").size())
                .sum();
        return Map.of(
                "totalActivities", activities.size(),
                "totalRegistrations", totalRegistrations,
                "totalWaitlist", totalWaitlist
        );
    }

    private ResponseEntity<?> mutateRegistration(String id, Map<String, Object> payload, boolean register) {
        String userId = String.valueOf(payload.get("userId"));
        if (userId == null || userId.equals("null") || userId.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "userId is required"));
        }

        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<String> registeredUsers = stringList(activity, "registeredUsers");

        if (register) {
            if (!registeredUsers.contains(userId)) {
                registeredUsers.add(userId);
            }
        } else {
            registeredUsers.remove(userId);
        }

        activity.put("registeredUsers", registeredUsers);
        store.writeList("activities.json", activities);

        return ResponseEntity.ok(activity);
    }

    private ResponseEntity<?> mutateWaitlist(String id, Map<String, Object> payload, boolean add) {
        String userId = String.valueOf(payload.get("userId"));
        if (userId == null || userId.equals("null") || userId.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "userId is required"));
        }

        List<Map<String, Object>> activities = store.readList("activities.json");
        Optional<Map<String, Object>> found = store.findById(activities, id);

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Activity not found"));
        }

        Map<String, Object> activity = found.get();
        List<String> waitlistUsers = stringList(activity, "waitlistUsers");

        if (add) {
            if (!waitlistUsers.contains(userId)) {
                waitlistUsers.add(userId);
            }
        } else {
            waitlistUsers.remove(userId);
        }

        activity.put("waitlistUsers", waitlistUsers);
        store.writeList("activities.json", activities);
        return ResponseEntity.ok(activity);
    }

    @SuppressWarnings("unchecked")
    private List<Map<String, Object>> objectList(Map<String, Object> parent, String key) {
        Object value = parent.get(key);
        if (value instanceof List<?> list) {
            return (List<Map<String, Object>>) list;
        }
        return new ArrayList<>();
    }

    @SuppressWarnings("unchecked")
    private List<String> stringList(Map<String, Object> parent, String key) {
        Object value = parent.get(key);
        if (value instanceof List<?> list) {
            return (List<String>) list;
        }
        return new ArrayList<>();
    }
}
