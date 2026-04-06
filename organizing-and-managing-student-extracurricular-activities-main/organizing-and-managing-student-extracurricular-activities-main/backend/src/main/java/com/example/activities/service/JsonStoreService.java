package com.example.activities.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;

import jakarta.annotation.PostConstruct;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class JsonStoreService {

    private static final TypeReference<List<Map<String, Object>>> LIST_OF_MAP = new TypeReference<>() {};

    private final ObjectMapper objectMapper;
    private final Path dataDir;

    public JsonStoreService(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        this.dataDir = Paths.get("data");
    }

    @PostConstruct
    public void initialize() {
        try {
            Files.createDirectories(dataDir);
            ensureArrayFile("users.json");
            ensureArrayFile("activities.json");
            ensureArrayFile("tags.json");
            ensureArrayFile("userPreferences.json");
            ensureArrayFile("checkins.json");
            ensureArrayFile("categories.json");
            ensureArrayFile("feedbacks.json");
            ensureArrayFile("notifications.json");
            ensureArrayFile("notificationSettings.json");
            ensureArrayFile("favorites.json");
            ensureArrayFile("certificates.json");
            ensureArrayFile("broadcast.json");
            ensureArrayFile("reminders.json");
            ensureArrayFile("activityHistory.json");
            ensureArrayFile("passwordResets.json");
            ensureArrayFile("qrTokens.json");
        } catch (IOException ex) {
            throw new IllegalStateException("Failed to initialize data directory", ex);
        }
    }

    public synchronized List<Map<String, Object>> readList(String fileName) {
        Path file = dataDir.resolve(fileName);
        try {
            if (!Files.exists(file)) {
                ensureArrayFile(fileName);
            }
            byte[] content = Files.readAllBytes(file);
            if (content.length == 0) {
                return new ArrayList<>();
            }
            return objectMapper.readValue(content, LIST_OF_MAP);
        } catch (IOException ex) {
            throw new IllegalStateException("Failed to read data file: " + fileName, ex);
        }
    }

    public synchronized void writeList(String fileName, List<Map<String, Object>> data) {
        Path file = dataDir.resolve(fileName);
        try {
            objectMapper.writerWithDefaultPrettyPrinter().writeValue(file.toFile(), data);
        } catch (IOException ex) {
            throw new IllegalStateException("Failed to write data file: " + fileName, ex);
        }
    }

    public Optional<Map<String, Object>> findById(List<Map<String, Object>> list, String id) {
        return list.stream().filter(item -> id.equals(String.valueOf(item.get("id")))).findFirst();
    }

    public synchronized List<Map<String, Object>> readOrEmpty(String fileName) {
        return new ArrayList<>(readList(fileName));
    }

    private void ensureArrayFile(String fileName) throws IOException {
        Path file = dataDir.resolve(fileName);
        if (!Files.exists(file)) {
            Files.writeString(file, "[]");
        }
    }
}
