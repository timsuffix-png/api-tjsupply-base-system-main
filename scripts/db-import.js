/**
 * Import database/init.sql into PostgreSQL configured in .env
 * Run with: pnpm run db:import  (or: node scripts/db-import.js)
 */

const fs = require("fs");
const path = require("path");
const { Client } = require("pg");

require("dotenv").config({ path: path.resolve(__dirname, "../.env") });

const SQL_PATH = path.resolve(__dirname, "../database/init.sql");

async function importDb() {
  if (!fs.existsSync(SQL_PATH)) {
    throw new Error(`SQL snapshot not found: ${SQL_PATH}`);
  }

  const rawSql = fs.readFileSync(SQL_PATH, "utf8");
  // Remove psql-only meta-commands (e.g. \restrict / \unrestrict from pg_dump 15.14+)
  const cleanSql = rawSql
    .replace(/^\uFEFF/, "")
    .split(/\r?\n/)
    .filter((line) => !line.startsWith("\\"))
    .join("\n");

  const client = new Client({
    host: process.env.HOSTDB || "127.0.0.1",
    port: parseInt(process.env.PORTDB || "5433", 10),
    user: process.env.USERDB || "tjsupply",
    password: process.env.PASSWORDDB || "tjsupply123",
    database: process.env.DBNAME || "tjsupply-base-system",
  });

  console.log(
    `Connecting to PostgreSQL ${client.host}:${client.port}/${client.database} (user=${client.user})...`
  );
  await client.connect();

  try {
    console.log(`Importing ${path.basename(SQL_PATH)}...`);
    await client.query(cleanSql);

    const summary = await client.query(`
      SELECT 'users_producer' AS tbl, COUNT(*)::int AS cnt FROM public.users_producer
      UNION ALL SELECT 'qc_project', COUNT(*)::int FROM public.qc_project
      UNION ALL SELECT 'qc_main', COUNT(*)::int FROM public.qc_main
      UNION ALL SELECT 'qc_record', COUNT(*)::int FROM public.qc_record
      UNION ALL SELECT 'construct', COUNT(*)::int FROM public.construct
      UNION ALL SELECT 'item', COUNT(*)::int FROM public.item
      ORDER BY tbl
    `);

    console.log("\nImport complete! Row counts:");
    for (const row of summary.rows) {
      console.log(` - ${row.tbl}: ${row.cnt}`);
    }
  } finally {
    await client.end();
  }
}

importDb().catch((err) => {
  console.error("DB import failed:", err.message || err);
  process.exit(1);
});
