
require('dotenv').config();

const express = require('express');
const { Pool } = require('pg');
const fs = require('fs');
const path = require('path');

const app = express();
const port = process.env.PORT || 3000;

// 1. CONFIGURE YOUR DATABASE CONNECTION IN THE .env FILE.
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});

// 2. YOUR SQL SCRIPT IS NOW IN a SEPARATE FILE.
//    The content of 'sql/get_data.sql' is read here.
const sqlQuery = fs.readFileSync(path.join(__dirname, 'sql', 'get_data.sql'), 'utf8');

app.get('/', (req, res) => {
  res.send('API Server is running.');
});

app.get('/api/data', async (req, res) => {
  try {
    const { rows } = await pool.query(sqlQuery);
    res.json(rows);
  } catch (err) {
    console.error('Database query error:', err);
    res.status(500).send('Server Error');
  }
});

app.listen(port, () => {
  console.log(`Server listening on port ${port}`);
});
