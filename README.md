# Student Records System
Author: JAN REX CARISMA
A simple class system for managing fictional student records.
## Features
Approved operator sign in, student CRUD, search, course/department
labels, student counts by course, automatic update timestamp.
Departments and courses are maintained in Supabase Table Editor.
## Tools
VS Code, Node.js and npm, HTML/CSS/JavaScript, Vite,
Supabase, GitHub, Vercel.
These steps use hosted free options; not all services are open source.
## Links
Live system: https://it3119-student-records-carisma-oqd63sp5z-carisma4.vercel.app/
Repository: https://github.com/fader-xtreme/it3119-student-records-carisma
## Local setup
Install current Node.js LTS.
Download/extract or clone this repository, then open its root in VS Code.
Run npm install.
Copy .env.example to .env.local and enter your public client settings.
Follow documentation/setup-guide.md to prepare a fresh database.
Run npm run dev. Run npm run build before deployment.
## Database and access
Three tables: department, courses, students. Two foreign keys.
Apply scripts in the order documented in setup-guide.md.
Users register with email/password; confirm email and update the RLS UID allowlist for approved operators.
Only approved operators can access shared records.
Do not publish credentials. Use synthetic student records only.
## Limitations
Registration requires email confirmation and instructor approval for records access.
There is no separate admin role or per-user record ownership.
No course/department CRUD in the website.
