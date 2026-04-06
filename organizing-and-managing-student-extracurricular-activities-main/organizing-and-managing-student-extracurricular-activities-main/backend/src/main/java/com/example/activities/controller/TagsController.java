package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.util.ApiUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/tags")
public class TagsController {

    private final JsonStoreService store;

    public TagsController(JsonStoreService store) {
        this.store = store;
    }

    @GetMapping
    public List<Map<String, Object>> all() {
        return store.readList("tags.json");
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> byId(@PathVariable String id) {
        return store.findById(store.readList("tags.json"), id)
                .<ResponseEntity<?>>map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Tag not found")));
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> tags = store.readList("tags.json");
        Map<String, Object> tag = new LinkedHashMap<>(payload);
        tag.putIfAbsent("id", ApiUtils.prefixedId("tag"));
        tag.putIfAbsent("color", "#6366f1");
        tags.add(tag);
        store.writeList("tags.json", tags);
        return ResponseEntity.status(HttpStatus.CREATED).body(tag);
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> update(@PathVariable String id, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> tags = store.readList("tags.json");
        Optional<Map<String, Object>> found = store.findById(tags, id);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Tag not found"));
        }
        Map<String, Object> tag = found.get();
        tag.putAll(payload);
        tag.put("id", id);
        store.writeList("tags.json", tags);
        return ResponseEntity.ok(tag);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> delete(@PathVariable String id) {
        List<Map<String, Object>> tags = store.readList("tags.json");
        boolean removed = tags.removeIf(t -> id.equals(String.valueOf(t.get("id"))));
        if (!removed) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Tag not found"));
        }
        store.writeList("tags.json", tags);
        return ResponseEntity.ok(Map.of("message", "Tag deleted"));
    }
}
