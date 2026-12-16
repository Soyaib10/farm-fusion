# Run Farm Fusion with Docker Desktop

Run these commands from the repository root. Start with a private .env based on .env.example. Replace all placeholder passwords and shared secrets, keeping the connection URLs consistent. PostgreSQL 17 uses a new volume. Back up and restore any existing PostgreSQL 16 data separately before switching.

## Local demo

    bash docker/local/local-up.sh
    bash docker/local/demo.sh

The demo creates a test account and farm. It uses sample weather and delivers to [Mailpit](http://127.0.0.1:8025). Check [API readiness](http://127.0.0.1:8080/readyz).

## Live weather and Gmail test

Set OPENWEATHER_API_KEY, SMTP_USER (your Gmail address) and SMTP_PASSWORD (a Google app password) in .env. Choose a unique lowercase test address such as live-<random-hex>@example.com for LOCAL_LIVE_TARGET. Keep it unchanged after setup.

    bash docker/local/local-up.sh live
    bash docker/local/live-test.sh

Run live-test.sh once per new test address. It registers a test user, creates a Dhaka farm with a temperature threshold above 10 °C and triggers the scheduler. On subsequent starts use only the first command. The scheduler checks daily at 05:00 Dhaka time by default while running. Only the matching test account and farm send to your own Gmail account. Other notifications go to Mailpit. The routing adapter is included only in this local Docker build.

To return to sample weather and Mailpit, run local-up.sh without live. Switching modes retains the database, including daily notification deduplication.
