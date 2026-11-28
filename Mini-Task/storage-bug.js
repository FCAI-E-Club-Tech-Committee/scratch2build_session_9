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
    const raw = localStorage.getItem(STORAGE_KEY);

    if (!raw) {
        return [];
    }

    try {
        const data = JSON.parse(raw);

        if (Array.isArray(data)) {
            return data;
        }

        return [];
    } catch (error) {
        return [];
    }
}

function saveRegistration(regObj) {
    const list = loadRegistrations();

    list.push(regObj);

    localStorage.setItem(STORAGE_KEY, JSON.stringify(list));
}