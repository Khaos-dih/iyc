# MUN Attendance Tracker

A Node.js + Express + PostgreSQL application for tracking Model United Nations attendance across multiple committees.

## Features

- Track attendance for 5 committees: G8, G14, G20, GSO, and GMC
- Two attendance days (Day 1 and Day 2)
- Simple web interface with tabs for each committee
- Real-time attendance updates with checkboxes
- Export attendance data to CSV
- PostgreSQL database with sample delegate data

## Deployment on Render

### 1. Create a PostgreSQL Database
1. Go to Render Dashboard → Create → PostgreSQL
2. Choose a name for your database
3. Copy the **External Database URL** (starts with `postgresql://`)

### 2. Deploy the Web Service
1. Go to Render Dashboard → Create → Web Service
2. Connect your GitHub repository
3. Configure the deployment:

**Build Command:** `./render-build.sh`
**Start Command:** `./render-start.sh`

### 3. Environment Variables
Add this environment variable in Render:
- `DATABASE_URL`: Your PostgreSQL External Database URL from step 1

### 4. Initialize Database
After deployment, connect to your PostgreSQL database and run the `schema.sql` file to create tables and insert sample data.

You can do this through:
- Render's PostgreSQL dashboard (Query tab)
- psql command line tool
- Any PostgreSQL client (pgAdmin, DBeaver, etc.)

## Project Structure

```
├── app.js                 # Express server
├── public/
│   └── index.html        # Frontend interface
├── package.json          # Dependencies
├── schema.sql           # Database schema and seed data
├── render-build.sh      # Build script for Render
├── render-start.sh      # Start script for Render
└── README.md           # This file
```

## API Endpoints

- `GET /api/committees` - Get all committees with delegates and attendance
- `POST /api/attendance` - Update attendance for a delegate  
- `GET /api/export` - Export attendance data as CSV
- `GET /health` - Health check endpoint

## Local Development

1. Install dependencies: `npm install`
2. Set up PostgreSQL database
3. Set `DATABASE_URL` environment variable
4. Run schema.sql to create tables
5. Start server: `npm start` or `npm run dev`

## Database Schema

- **committees**: Committee information (G8, G14, G20, GSO, GMC)
- **delegates**: Delegate names and countries for each committee
- **attendance**: Daily attendance records (Present/Absent for Day 1 and Day 2)

The app includes sample delegates for all committees to get you started immediately.
