const { Pool } = require('pg');

function usesSsl(databaseUrl) {
  if (['true', '1', 'yes'].includes(String(process.env.DB_SSL || '').toLowerCase())) {
    return true;
  }

  try {
    const parsed = new URL(databaseUrl);
    return parsed.searchParams.get('sslmode') === 'require';
  } catch {
    return /(?:^|[?&])sslmode=require(?:&|$)/i.test(databaseUrl);
  }
}

const databaseUrl = process.env.DATABASE_URL || '';
const ssl = usesSsl(databaseUrl);

const pool = new Pool({
  connectionString: databaseUrl,
  ssl: ssl ? { rejectUnauthorized: true } : false,
  connectionTimeoutMillis: 10000,
  idleTimeoutMillis: 30000,
  max: 10,
});

async function query(text, params) {
  return pool.query(text, params);
}

module.exports = { pool, query, usesSsl };
