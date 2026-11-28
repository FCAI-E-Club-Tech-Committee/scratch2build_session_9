# Mini-Task – JSON Serialization, Defensive Guards & SQL Warm-Up

A **15-minute live diagnostic**. Fix three persistence bugs in JavaScript so registrations survive a page reload without crashing on empty storage, then write your first relational SQL queries.

---

## Table of Contents

- [What You Will Practice](#what-you-will-practice)
- [Files](#files)
- [Before You Start](#before-you-start)
- [Step 1 – Clone and Open](#step-1--clone-and-open-1-min)
- [Step 2 – Part A: Fix the JavaScript](#step-2--part-a-fix-the-javascript-9-mins)
- [Step 3 – Part B: Write the SQL](#step-3--part-b-write-the-sql-5-mins)
- [Done Checklist](#done-checklist)
- [Stuck?](#stuck)

---

## What You Will Practice

- Preventing `[object Object]` data loss with `JSON.stringify()`
- Guarding against `null` or corrupted storage with `try/catch` and `Array.isArray()`
- Writing basic `CREATE TABLE`, `INSERT` and `SELECT` statements

## Files

| File | What it is | Do you edit it? |
| --- | --- | --- |
| `index.html` | Pre-built registration form and live list (no CSS work needed) | No |
| `storage-bug.js` | JavaScript with **3 intentional persistence bugs** | **Yes** |
| `query.sql` | SQL warm-up with 3 TODOs | **Yes** |

## Before You Start

- [VS Code](https://code.visualstudio.com/) with the **Live Server** extension
- Git
- Google Chrome (for DevTools)
- A SQL runner: [sqliteonline.com](https://sqliteonline.com), [dbfiddle.uk](https://dbfiddle.uk) (choose SQLite), or a VS Code SQLite extension

---

## Step 1 – Clone and Open (1 Min)

```bash
git clone https://github.com/FCAI-E-Club-Tech-Committee/scratch2build_session_9.git
cd scratch2build_session_9
code .
```

## Step 2 – Part A: Fix the JavaScript (9 Mins)

1. In VS Code, right-click `Mini-Task/index.html` → **Open with Live Server**. Do not double-click the file.
2. Open Chrome DevTools (`F12`). You will use two tabs:
   - **Console** for errors
   - **Application → Local Storage** for the saved data
3. Notice the immediate error. `localStorage` starts empty, so there is nothing to `.map()` over:

   ```text
   TypeError: Cannot read properties of null (reading 'map')
   ```

4. Fix `loadRegistrations()`:
   - Read `STORAGE_KEY` from `localStorage`.
   - Parse it safely inside a `try / catch` block.
   - Check the result with `Array.isArray()`.
   - Empty or corrupted storage must **always** return `[]`.
5. Fix `saveRegistration(regObj)`:
   - Serialize the updated array before calling `localStorage.setItem()`.
   - DevTools must show valid JSON, not `[object Object]`.
6. Verify:
   - Add **2 student names**.
   - Hard refresh the page (`Ctrl + F5`).
   - Both names reload with **0 console errors**.

> **Old data in the way?** Run `localStorage.clear()` in the Console, then refresh.

## Step 3 – Part B: Write the SQL (5 Mins)

Open `query.sql` and complete the three TODOs. You can test them in any SQLite runner.

1. **Create** a `registrations` table:

   | Column | Definition |
   | --- | --- |
   | `id` | `INTEGER PRIMARY KEY AUTOINCREMENT` |
   | `student_name` | `TEXT NOT NULL` |
   | `event_title` | `TEXT NOT NULL` |
   | `status` | `TEXT DEFAULT 'confirmed'` |

2. **Insert** 2 sample registrations.
3. **Select** `id`, `student_name` and `event_title`, returning only rows where `status` is `'confirmed'`.

> **`table registrations already exists`?** You are reusing a database from an earlier example. Start a blank database, or run `DROP TABLE IF EXISTS registrations;` first.

---

## Done Checklist

- [x] The page loads with empty storage and no console errors
- [x] **Application → Local Storage → `s2b_registrations`** holds a valid JSON array
- [x] 2 names are still listed after a refresh
- [x] Typing `{broken` into the stored value and refreshing does not crash the page
- [x] `query.sql` runs and returns your 2 confirmed rows

When everything passes, type **`DONE`** in the live session chat.

## Stuck?

| Symptom | Where to look |
| --- | --- |
| `Cannot read properties of null (reading 'map')` | What does `getItem()` return for a key that does not exist? |
| `Cannot read properties of null (reading 'push')` | Same root cause: what does `loadRegistrations()` return on a first visit? |
| `SyntaxError: ... is not valid JSON` | What is actually stored? What happens when parsing fails? |
| You add a name but the list stays empty | Inspect the stored value in the **Application** tab |
| Changes do not appear | Confirm the file is saved and the page runs through Live Server |

Still stuck? Ask in the live chat or in Discord `#technical-support` with your code snippet and a screenshot of the error.
