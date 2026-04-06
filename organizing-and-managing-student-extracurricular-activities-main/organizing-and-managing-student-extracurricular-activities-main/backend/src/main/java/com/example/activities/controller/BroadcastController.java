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
@RequestMapping("/broadcast")
public class BroadcastController {

    private final JsonStoreService store;

    public BroadcastController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("broadcast.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("broadcast.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Broadcast not found")));
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> send(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> broadcasts = store.readList("broadcast.json");
        Map<String, Object> item = new LinkedHashMap<>(payload);
        item.putIfAbsent("id", ApiUtils.prefixedId("broadcast"));
        item.putIfAbsent("createdAt", ApiUtils.nowIso());
        item.put("status", "sent");
        broadcasts.add(item);
        store.writeList("broadcast.json", broadcasts);
        return ResponseEntity.status(HttpStatus.CREATED).body(item);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> broadcasts = store.readList("broadcast.json");
        boolean removed = broadcasts.removeIf(b -> id.equals(String.valueOf(b.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Broadcast not found"));
        }
        store.writeList("broadcast.json", broadcasts);
        return ResponseEntity.ok(Map.of("message", "Broadcast deleted"));
    }
}
