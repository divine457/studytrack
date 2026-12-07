# StudyTrack

A personal study and goal tracker built with Java Servlets, JSP, and MySQL.

## Run with Docker

1. Install Docker Desktop.
2. From this folder, build the image:

   ```powershell
   docker build -t studytrack .
   ```

3. Start it with your own MySQL connection values:

   ```powershell
   docker run --rm -p 8080:8080 -e DB_URL="jdbc:mysql://HOST:PORT/DATABASE?useSSL=true&serverTimezone=Asia/Tokyo" -e DB_USER="YOUR_DB_USER" -e DB_PASS="YOUR_DB_PASSWORD" studytrack
   ```

4. Open <http://localhost:8080/JavaServ/index1.html>.

Never put a real database password in source files or commit it to GitHub. The demo page loads without a database; the dashboard, goals, and tasks need a reachable MySQL database with the tables in `portfolio.sql`.

## Structure

- `src/main/java`: StudyTrack beans, DAOs, servlets, and database connection
- `src/main/webapp`: home page, stylesheet, JSP views, and `WEB-INF/web.xml`
- `portfolio.sql`: database table definitions
- `pom.xml`: Java 25 build and dependencies
- `Dockerfile`: Maven build stage plus Tomcat 11 runtime
