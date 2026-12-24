BALAI ONLINE ASSESSMENT STARTER

1. Run supabase_schema.sql in Supabase > SQL Editor > New query.
2. Create the administrator under Supabase > Authentication > Users.
3. Copy that user's UUID and run the INSERT statement at the bottom of the SQL file, replacing AUTH_USER_UUID.
4. In Supabase project settings, copy Project URL and anon/public (publishable) key. Never use service_role/secret key in a browser.
5. Upload index.html to the root of your GitHub repository. Vercel can then import the repository; choose Other framework and no build command.
6. Open the deployed website, enter the Project URL and anon/public key, then sign in.
7. Add teacher Auth users and their profiles with role teacher.

This is a starter version. Bulk CSV student import, editing/deleting records, report cards, and verified overall class positions are not implemented yet. The displayed position is only a rank in the filtered subject result rows. Sample grade bands must be checked against the school's approved grading policy. Free service quotas and plan restrictions apply. Keep all passwords and secret/service-role keys private.
