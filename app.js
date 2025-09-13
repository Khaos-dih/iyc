const express = require('express');
const { Pool } = require('pg');
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Database connection
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: process.env.NODE_ENV === 'production' ? { rejectUnauthorized: false } : false
});

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.static('public'));

// Routes

// Get all committees with delegates and attendance
app.get('/api/committees', async (req, res) => {
  try {
    const query = `
      SELECT 
        c.id as committee_id,
        c.name as committee_name,
        d.id as delegate_id,
        d.name as delegate_name,
        d.country,
        a.day1_present,
        a.day2_present
      FROM committees c
      LEFT JOIN delegates d ON c.id = d.committee_id
      LEFT JOIN attendance a ON d.id = a.delegate_id
      ORDER BY c.name, d.name
    `;

    const result = await pool.query(query);

    // Group by committee
    const committees = {};
    result.rows.forEach(row => {
      if (!committees[row.committee_id]) {
        committees[row.committee_id] = {
          id: row.committee_id,
          name: row.committee_name,
          delegates: []
        };
      }

      if (row.delegate_id) {
        committees[row.committee_id].delegates.push({
          id: row.delegate_id,
          name: row.delegate_name,
          country: row.country,
          day1_present: row.day1_present || false,
          day2_present: row.day2_present || false
        });
      }
    });

    res.json(Object.values(committees));
  } catch (err) {
    console.error('Error fetching committees:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// Update attendance
app.post('/api/attendance', async (req, res) => {
  try {
    const { delegate_id, day1_present, day2_present } = req.body;

    // Check if attendance record exists
    const existingQuery = 'SELECT * FROM attendance WHERE delegate_id = $1';
    const existing = await pool.query(existingQuery, [delegate_id]);

    if (existing.rows.length > 0) {
      // Update existing record
      const updateQuery = `
        UPDATE attendance 
        SET day1_present = $1, day2_present = $2, updated_at = CURRENT_TIMESTAMP
        WHERE delegate_id = $3
      `;
      await pool.query(updateQuery, [day1_present, day2_present, delegate_id]);
    } else {
      // Insert new record
      const insertQuery = `
        INSERT INTO attendance (delegate_id, day1_present, day2_present)
        VALUES ($1, $2, $3)
      `;
      await pool.query(insertQuery, [delegate_id, day1_present, day2_present]);
    }

    res.json({ success: true });
  } catch (err) {
    console.error('Error updating attendance:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// Export attendance to CSV
app.get('/api/export', async (req, res) => {
  try {
    const query = `
      SELECT 
        c.name as committee,
        d.name as delegate_name,
        d.country,
        COALESCE(a.day1_present, false) as day1_present,
        COALESCE(a.day2_present, false) as day2_present
      FROM committees c
      LEFT JOIN delegates d ON c.id = d.committee_id
      LEFT JOIN attendance a ON d.id = a.delegate_id
      ORDER BY c.name, d.name
    `;

    const result = await pool.query(query);

    // Create CSV content
    let csv = 'Committee,Delegate Name,Country,Day 1 Present,Day 2 Present\n';
    result.rows.forEach(row => {
      csv += `"${row.committee}","${row.delegate_name}","${row.country}","${row.day1_present ? 'Yes' : 'No'}","${row.day2_present ? 'Yes' : 'No'}"\n`;
    });

    res.setHeader('Content-Type', 'text/csv');
    res.setHeader('Content-Disposition', 'attachment; filename="mun_attendance.csv"');
    res.send(csv);
  } catch (err) {
    console.error('Error exporting CSV:', err);
    res.status(500).json({ error: 'Database error' });
  }
});

// Serve the main page
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});