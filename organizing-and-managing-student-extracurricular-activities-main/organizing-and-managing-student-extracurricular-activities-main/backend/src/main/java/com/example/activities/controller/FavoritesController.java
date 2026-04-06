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
@RequestMapping("/favorites")
public class FavoritesController {

    private final JsonStoreService store;

    public FavoritesController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping("/user/{userId}")
    public List<Map<String, Object>> byUser(@PathVariable String userId) {
        return store.readList("favorites.json").stream()
                .filter(f -> userId.equals(String.valueOf(f.get("userId"))))
                .toList();
    }

    @GetMapping("/{userId}/{activityId}")
    public Map<String, Object> isFavorite(@PathVariable String userId, @PathVariable String activityId) {
        boolean favorite = store.readList("favorites.json").stream()
                .anyMatch(f -> userId.equals(String.valueOf(f.get("userId")))
                        && activityId.equals(String.valueOf(f.get("activityId"))));
        return Map.of("isFavorite", favorite);
    }

    @PostMapping
    public ResponseEntity<?> add(@RequestBody Map<String, Object> payload) {
        String userId = String.valueOf(payload.get("userId"));
        String activityId = String.valueOf(payload.get("activityId"));
        if (userId == null || userId.equals("null") || activityId == null || activityId.equals("null")) {
            return ResponseEntity.badRequest().body(Map.of("error", "userId and activityId are required"));
        }

        List<Map<String, Object>> favorites = store.readList("favorites.json");
        boolean exists = favorites.stream().anyMatch(f -> userId.equals(String.valueOf(f.get("userId")))
                && activityId.equals(String.valueOf(f.get("activityId"))));
        if (exists) {
            return ResponseEntity.ok(Map.of("message", "Already in favorites"));
        }

        Map<String, Object> favorite = new LinkedHashMap<>();
        favorite.put("id", ApiUtils.prefixedId("favorite"));
        favorite.put("userId", userId);
        favorite.put("activityId", activityId);
        favorite.put("createdAt", ApiUtils.nowIso());
        favorites.add(favorite);
        store.writeList("favorites.json", favorites);
        return ResponseEntity.status(HttpStatus.CREATED).body(favorite);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> remove(@PathVariable String id) {
        List<Map<String, Object>> favorites = store.readList("favorites.json");
        boolean removed = favorites.removeIf(f -> id.equals(String.valueOf(f.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Favorite not found"));
        }
        store.writeList("favorites.json", favorites);
        return ResponseEntity.ok(Map.of("message", "Favorite removed"));
    }

    @DeleteMapping("/user/{userId}/activity/{activityId}")
    public Map<String, Object> removeByActivity(@PathVariable String userId, @PathVariable String activityId) {
        List<Map<String, Object>> favorites = store.readList("favorites.json");
        boolean removed = favorites.removeIf(f -> userId.equals(String.valueOf(f.get("userId")))
                && activityId.equals(String.valueOf(f.get("activityId"))));
        store.writeList("favorites.json", favorites);
        return Map.of("removed", removed);
    }
}
