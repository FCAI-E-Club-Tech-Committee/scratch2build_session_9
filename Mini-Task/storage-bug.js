/**
 * Mini-Task — Part A: Fix 3 Persistence Bugs
 *
 * Storage Key: "s2b_registrations"
 *
 * Bugs to fix:
 *  1. loadRegistrations() crashes when localStorage is empty (null) or contains invalid JSON.
 *  2. loadRegistrations() does not verify that parsed data is an Array.
 *  3. saveRegistration(regObj) saves "[object Object]" instead of a JSON string.
 */

const STORAGE_KEY = "s2b_registrations";

function loadRegistrations() {
  // BUG 1 & 2: Crashes on null/corrupted JSON and skips Array.isArray() check
  try {
    const raw = localStorage.getItem(STORAGE_KEY);

    if (raw === null) return [];
    const parsed = JSON.parse(raw);
    
    return Array.isArray(parsed) ? parsed : [];
  } 
  catch (err){
    return [];
  }
}

function saveRegistration(regObj) {
  const list = loadRegistrations();
  list.push(regObj);

  // BUG 3: Writes "[object Object]" because array is not serialized with JSON.stringify()
  localStorage.setItem(STORAGE_KEY, JSON.stringify(list));
}