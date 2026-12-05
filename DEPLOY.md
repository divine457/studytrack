# Deployment notes

This repository is a clean copy of StudyTrack. It intentionally excludes the unrelated Java class exercises from the Eclipse workspace.

## Before deploying

1. Create a MySQL database and run `portfolio.sql` against that database.
2. Push this folder to a GitHub repository after reviewing the files. Keep database passwords out of GitHub.
3. Create a Docker web service from the repository on your hosting provider.
4. Set these environment variables in the hosting dashboard:
   - `DB_URL`: `jdbc:mysql://HOST:PORT/DATABASE?useSSL=true&serverTimezone=Asia/Tokyo`
   - `DB_USER`: your database user
   - `DB_PASS`: your database password
5. After deployment, open the public service URL followed by `/JavaServ/`.

The Java app reads database settings from the environment. The Docker image supplies Tomcat and downloads the JDBC dependency during the build through Maven.