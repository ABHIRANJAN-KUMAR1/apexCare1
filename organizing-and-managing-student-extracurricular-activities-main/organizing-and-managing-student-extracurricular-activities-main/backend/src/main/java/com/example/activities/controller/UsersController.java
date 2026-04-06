package com.example.activities.controller;

import com.example.activities.service.JsonStoreService;
import com.example.activities.service.JwtService;
import com.example.activities.util.ApiUtils;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.*;

@RestController
@RequestMapping("/users")
public class UsersController {

    private final JsonStoreService store;
    private final JwtService jwtService;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public UsersController(JsonStoreService store, JwtService jwtService) {
        this.store = store;
        this.jwtService = jwtService;
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@Valid @RequestBody RegisterRequest request) {
        List<Map<String, Object>> users = store.readList("users.json");
        boolean emailExists = users.stream()
                .anyMatch(u -> request.email().equalsIgnoreCase(String.valueOf(u.get("email"))));

        if (emailExists) {
            return ResponseEntity.status(HttpStatus.CONFLICT).body(Map.of("error", "Email already registered"));
        }

        Map<String, Object> user = new LinkedHashMap<>();
        user.put("id", ApiUtils.prefixedId("user"));
        user.put("email", request.email());
        user.put("name", request.name());
        user.put("password", passwordEncoder.encode(request.password()));
        user.put("role", request.role() == null || request.role().isBlank() ? "student" : request.role());
        user.put("verified", false);
        user.put("createdAt", ApiUtils.nowIso());
        user.put("achievements", new ArrayList<>());

        users.add(user);
        store.writeList("users.json", users);

        String token = jwtService.generateToken(
                String.valueOf(user.get("id")),
                String.valueOf(user.get("email")),
                String.valueOf(user.get("role"))
        );

        return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                "token", token,
                "user", sanitizeUser(user)
        ));
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@Valid @RequestBody LoginRequest request) {
        List<Map<String, Object>> users = store.readList("users.json");

        Optional<Map<String, Object>> found = users.stream()
                .filter(u -> request.email().equalsIgnoreCase(String.valueOf(u.get("email"))))
                .findFirst();

        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Invalid credentials"));
        }

        Map<String, Object> user = found.get();
        String encodedPassword = String.valueOf(user.get("password"));
        if (!passwordEncoder.matches(request.password(), encodedPassword)) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Invalid credentials"));
        }

        String token = jwtService.generateToken(
                String.valueOf(user.get("id")),
                String.valueOf(user.get("email")),
                String.valueOf(user.get("role"))
        );

        return ResponseEntity.ok(Map.of(
                "token", token,
                "user", sanitizeUser(user)
        ));
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getById(@PathVariable String id) {
        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, id);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }
        return ResponseEntity.ok(sanitizeUser(found.get()));
    }

    @GetMapping("/me")
    public ResponseEntity<?> me(@RequestHeader(value = "Authorization", required = false) String authorization) {
        String token = extractBearerToken(authorization);
        if (token == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Missing token"));
        }

        Map<String, Object> claims = jwtService.parseTokenSafe(token);
        String userId = String.valueOf(claims.get("userId"));
        if (userId == null || userId.equals("null")) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Invalid token"));
        }

        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, userId);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }

        return ResponseEntity.ok(sanitizeUser(found.get()));
    }

    @GetMapping
    public List<Map<String, Object>> allUsers() {
        List<Map<String, Object>> users = store.readList("users.json");
        return users.stream().map(this::sanitizeUser).toList();
    }

    @PutMapping("/profile")
    public ResponseEntity<?> updateProfile(
            @RequestHeader(value = "Authorization", required = false) String authorization,
            @RequestBody Map<String, Object> payload
    ) {
        String token = extractBearerToken(authorization);
        if (token == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Missing token"));
        }

        Map<String, Object> claims = jwtService.parseTokenSafe(token);
        String userId = String.valueOf(claims.get("userId"));
        if (userId == null || userId.equals("null")) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Invalid token"));
        }

        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, userId);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }

        Map<String, Object> user = found.get();
        if (payload.containsKey("name")) {
            user.put("name", payload.get("name"));
        }
        if (payload.containsKey("email")) {
            String newEmail = String.valueOf(payload.get("email"));
            boolean emailUsedByAnother = users.stream().anyMatch(u ->
                    !userId.equals(String.valueOf(u.get("id")))
                            && newEmail.equalsIgnoreCase(String.valueOf(u.get("email"))));
            if (emailUsedByAnother) {
                return ResponseEntity.status(HttpStatus.CONFLICT).body(Map.of("error", "Email already in use"));
            }
            user.put("email", payload.get("email"));
        }
        user.put("updatedAt", ApiUtils.nowIso());
        store.writeList("users.json", users);
        return ResponseEntity.ok(sanitizeUser(user));
    }

    @PutMapping("/password")
    public ResponseEntity<?> changePassword(
            @RequestHeader(value = "Authorization", required = false) String authorization,
            @RequestBody Map<String, Object> payload
    ) {
        String token = extractBearerToken(authorization);
        if (token == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Missing token"));
        }

        Map<String, Object> claims = jwtService.parseTokenSafe(token);
        String userId = String.valueOf(claims.get("userId"));
        if (userId == null || userId.equals("null")) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Invalid token"));
        }

        String currentPassword = String.valueOf(payload.get("currentPassword"));
        String newPassword = String.valueOf(payload.get("newPassword"));
        if (currentPassword == null || currentPassword.equals("null") || newPassword == null || newPassword.equals("null")) {
            return ResponseEntity.badRequest().body(Map.of("error", "currentPassword and newPassword are required"));
        }

        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, userId);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }

        Map<String, Object> user = found.get();
        String encodedPassword = String.valueOf(user.get("password"));
        if (!passwordEncoder.matches(currentPassword, encodedPassword)) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Current password is incorrect"));
        }

        user.put("password", passwordEncoder.encode(newPassword));
        user.put("updatedAt", ApiUtils.nowIso());
        store.writeList("users.json", users);
        return ResponseEntity.ok(Map.of("message", "Password updated"));
    }

    @GetMapping("/{userId}/achievements")
    public ResponseEntity<?> getAchievements(@PathVariable String userId) {
        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, userId);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }
        Map<String, Object> user = found.get();
        Object achievements = user.get("achievements");
        if (achievements instanceof List<?>) {
            return ResponseEntity.ok(achievements);
        }
        return ResponseEntity.ok(List.of());
    }

    @PostMapping("/{userId}/achievements")
    public ResponseEntity<?> addAchievement(@PathVariable String userId, @RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = store.findById(users, userId);
        if (found.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }

        Map<String, Object> user = found.get();
        List<Map<String, Object>> achievements = objectList(user, "achievements");
        Map<String, Object> achievement = new LinkedHashMap<>();
        achievement.put("id", ApiUtils.prefixedId("achievement"));
        achievement.put("achievementType", payload.get("achievementType"));
        achievement.put("createdAt", ApiUtils.nowIso());
        achievements.add(achievement);
        user.put("achievements", achievements);
        user.put("updatedAt", ApiUtils.nowIso());
        store.writeList("users.json", users);
        return ResponseEntity.status(HttpStatus.CREATED).body(achievement);
    }

    @PostMapping("/verify-email")
    public Map<String, Object> verifyEmail(@RequestBody Map<String, Object> payload) {
        List<Map<String, Object>> users = store.readList("users.json");
        String email = String.valueOf(payload.get("email"));

        if (email != null && !email.equals("null")) {
            users.stream()
                    .filter(u -> email.equalsIgnoreCase(String.valueOf(u.get("email"))))
                    .findFirst()
                    .ifPresent(u -> u.put("verified", true));
        } else if (!users.isEmpty()) {
            users.get(0).put("verified", true);
        }

        store.writeList("users.json", users);
        return Map.of("message", "Email verification processed");
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<?> forgotPassword(@RequestBody Map<String, Object> payload) {
        String email = String.valueOf(payload.get("email"));
        if (email == null || email.equals("null") || email.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "email is required"));
        }

        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> found = users.stream()
                .filter(u -> email.equalsIgnoreCase(String.valueOf(u.get("email"))))
                .findFirst();

        if (found.isEmpty()) {
            return ResponseEntity.ok(Map.of("message", "If this email exists, a reset code has been generated"));
        }

        List<Map<String, Object>> resets = store.readList("passwordResets.json");
        String code = ApiUtils.prefixedId("reset");
        Map<String, Object> reset = new LinkedHashMap<>();
        reset.put("id", ApiUtils.prefixedId("password_reset"));
        reset.put("code", code);
        reset.put("userId", found.get().get("id"));
        reset.put("used", false);
        reset.put("createdAt", ApiUtils.nowIso());
        resets.add(reset);
        store.writeList("passwordResets.json", resets);
        return ResponseEntity.ok(Map.of("message", "Password reset code generated", "code", code));
    }

    @PostMapping("/reset-password")
    public ResponseEntity<?> resetPassword(@RequestBody Map<String, Object> payload) {
        String code = String.valueOf(payload.get("code"));
        String newPassword = String.valueOf(payload.get("newPassword"));
        if (code == null || code.equals("null") || code.isBlank() || newPassword == null || newPassword.equals("null") || newPassword.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "code and newPassword are required"));
        }

        List<Map<String, Object>> resets = store.readList("passwordResets.json");
        Optional<Map<String, Object>> resetOpt = resets.stream()
                .filter(r -> code.equals(String.valueOf(r.get("code"))) && !Boolean.TRUE.equals(r.get("used")))
                .findFirst();

        if (resetOpt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", "Invalid or expired reset code"));
        }

        String userId = String.valueOf(resetOpt.get().get("userId"));
        List<Map<String, Object>> users = store.readList("users.json");
        Optional<Map<String, Object>> userOpt = store.findById(users, userId);
        if (userOpt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "User not found"));
        }

        Map<String, Object> user = userOpt.get();
        user.put("password", passwordEncoder.encode(newPassword));
        user.put("updatedAt", ApiUtils.nowIso());
        resetOpt.get().put("used", true);
        resetOpt.get().put("usedAt", ApiUtils.nowIso());

        store.writeList("users.json", users);
        store.writeList("passwordResets.json", resets);
        return ResponseEntity.ok(Map.of("message", "Password reset successful"));
    }

    private Map<String, Object> sanitizeUser(Map<String, Object> user) {
        Map<String, Object> clone = new LinkedHashMap<>(user);
        clone.remove("password");
        return clone;
    }

    private String extractBearerToken(String authorization) {
        return ApiUtils.extractBearerToken(authorization);
    }

    @SuppressWarnings("unchecked")
    private List<Map<String, Object>> objectList(Map<String, Object> parent, String key) {
        Object value = parent.get(key);
        if (value instanceof List<?> list) {
            return (List<Map<String, Object>>) list;
        }
        return new ArrayList<>();
    }

    public record RegisterRequest(
            @NotBlank @Email String email,
            @NotBlank String name,
            @NotBlank String password,
            String role
    ) {}

    public record LoginRequest(
            @NotBlank @Email String email,
            @NotBlank String password
    ) {}
}
