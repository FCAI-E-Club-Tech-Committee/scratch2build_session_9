const user = { id: 1, name: "Sara", track: "Web" };

// ❌ BUGGY: Saves "[object Object]" (data lost!)
localStorage.setItem("brokenUser", user);

// ✅ SAFE SERIALIZATION: Object -> JSON String
localStorage.setItem("currentUser", JSON.stringify(user));

// ✅ SAFE DESERIALIZATION: JSON String -> Object with null/corrupt guard
function getSavedUser() {
  try {
    const raw = localStorage.getItem("currentUser");
    return raw ? JSON.parse(raw) : null;
  } catch (err) {
    return null; // Prevents SyntaxError crash if DevTools storage is corrupted
  }
}
