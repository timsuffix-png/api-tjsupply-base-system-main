/**
 * Export PostgreSQL database (tjsupply-base-system) into database/init.sql
 * Uses pg_dump inside the running Docker container (or local pg_dump if available).
 * Run with: pnpm run db:export  (or: node scripts/db-export.js)
 */

const fs = require("fs");
const path = require("path");
const { execFileSync } = require("child_process");

require("dotenv").config({ path: path.resolve(__dirname, "../.env") });

const OUT_DIR = path.resolve(__dirname, "../database");
const OUT_FILE = path.join(OUT_DIR, "init.sql");
const DB_USER = process.env.USERDB || "tjsupply";
const DB_NAME = "tjsupply-base-system";

function detectContainer() {
  if (process.env.DB_CONTAINER) return process.env.DB_CONTAINER;
  try {
    const names = execFileSync("docker", ["ps", "--format", "{{.Names}}"], {
      encoding: "utf8",
    })
      .split(/\r?\n/)
      .map((s) => s.trim())
      .filter(Boolean);

    for (const candidate of ["tjsupply-postgres", "db"]) {
      if (names.includes(candidate)) return candidate;
    }
    const pgLike = names.find((n) => n.toLowerCase().includes("postgres"));
    if (pgLike) return pgLike;
  } catch {
    // Docker not available
  }
  return null;
}

function exportDb() {
  fs.mkdirSync(OUT_DIR, { recursive: true });

  const dumpArgs = [
    "-U",
    DB_USER,
    "-d",
    DB_NAME,
    "--no-owner",
    "--no-privileges",
    "--clean",
    "--if-exists",
    "--inserts",
    "--column-inserts",
  ];

  const container = detectContainer();
  let sql;

  if (container) {
    console.log(`Exporting from Docker container "${container}" (${DB_NAME})...`);
    sql = execFileSync("docker", ["exec", container, "pg_dump", ...dumpArgs], {
      encoding: "utf8",
      maxBuffer: 50 * 1024 * 1024,
    });
  } else {
    console.log(`Exporting via local pg_dump (${DB_NAME})...`);
    sql = execFileSync(
      "pg_dump",
      [
        "-h",
        process.env.HOSTDB || "127.0.0.1",
        "-p",
        String(process.env.PORTDB || "5433"),
        ...dumpArgs,
      ],
      {
        encoding: "utf8",
        maxBuffer: 50 * 1024 * 1024,
        env: { ...process.env, PGPASSWORD: process.env.PASSWORDDB || "" },
      }
    );
  }

  // Strip psql-only \restrict / \unrestrict lines so init.sql works in pg + any psql version
  const cleaned =
    sql
      .split(/\r?\n/)
      .filter((line) => !line.startsWith("\\"))
      .join("\n")
      .trimEnd() + "\n";

  fs.writeFileSync(OUT_FILE, cleaned, { encoding: "utf8" });
  console.log(`Saved ${OUT_FILE} (${Buffer.byteLength(cleaned, "utf8")} bytes).`);
}

exportDb();
