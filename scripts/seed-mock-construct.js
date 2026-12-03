/**
 * Seed Mock Data Script for TJ Supply Testing
 * Creates sample Item, Production Plan, Lot, Sub, and Constructs (Serial Numbers)
 * Run with: node scripts/seed-mock-construct.js
 */

const { Client } = require("pg");
const crypto = require("crypto");
require("dotenv").config({ path: require("path").resolve(__dirname, "../.env") });

const client = new Client({
  host: process.env.HOSTDB || "127.0.0.1",
  port: parseInt(process.env.PORTDB || "5433", 10),
  user: process.env.USERDB || "tjsupply",
  password: process.env.PASSWORDDB || "your_local_db_password",
  database: "tjsupply-base-system",
});

function encryptAes(text, secret) {
  // Simple CryptoJS AES format emulation or plaintext fallback
  const cipher = crypto.createCipheriv("aes-256-cbc", crypto.scryptSync(secret, "salt", 32), Buffer.alloc(16, 0));
  let encrypted = cipher.update(text, "utf8", "base64");
  encrypted += cipher.final("base64");
  return encrypted;
}

async function seed() {
  console.log("Connecting to PostgreSQL database...");
  await client.connect();
  console.log("Connected successfully!");

  try {
    // 1. Check or Insert ItemType
    let itemTypeRes = await client.query(`SELECT "ID" FROM item_type LIMIT 1`);
    let itemTypeId;
    if (itemTypeRes.rows.length === 0) {
      console.log("Creating default ItemType (เตารีด)...");
      const res = await client.query(`
        INSERT INTO item_type ("name", "detail")
        VALUES ('เตารีด', 'อุปกรณ์เตารีดไฟฟ้าสำหรับทดสอบ QC')
        RETURNING "ID"
      `);
      itemTypeId = res.rows[0].ID;
    } else {
      itemTypeId = itemTypeRes.rows[0].ID;
    }

    // 2. Check or Insert Item (CB-95)
    let itemRes = await client.query(`SELECT "ID" FROM item WHERE "name" = 'เตารีดไอน้ำ CB-95' LIMIT 1`);
    let itemId;
    if (itemRes.rows.length === 0) {
      console.log("Creating default Item (เตารีดไอน้ำ CB-95)...");
      const res = await client.query(`
        INSERT INTO item ("name", "detail", "costPrice", "salePrice", "insurancePeriod", "itemTypeId")
        VALUES ('เตารีดไอน้ำ CB-95', 'เตารีดไอน้ำมาตรฐานสำหรับ QC เทอร์โมสตัท', 450, 890, 12, $1)
        RETURNING "ID"
      `, [itemTypeId]);
      itemId = res.rows[0].ID;
    } else {
      itemId = itemRes.rows[0].ID;
    }

    // 3. Check or Insert ProductionPlan
    let planRes = await client.query(`SELECT "ID" FROM production_plan LIMIT 1`);
    let planId;
    if (planRes.rows.length === 0) {
      console.log("Creating default ProductionPlan...");
      const res = await client.query(`
        INSERT INTO production_plan ("planName", "startDate", "endDate", "detail", "status")
        VALUES ('แผนการผลิตทดสอบ QC 2026', NOW(), NOW() + INTERVAL '30 days', 'แผนการผลิตสำหรับทดสอบระบบ Gateway', 'open')
        RETURNING "ID"
      `);
      planId = res.rows[0].ID;
    } else {
      planId = planRes.rows[0].ID;
    }

    // 4. Check or Insert ProductionLot
    let lotRes = await client.query(`SELECT "ID" FROM production_lot WHERE "productionPlanId" = $1 LIMIT 1`, [planId]);
    let lotId;
    if (lotRes.rows.length === 0) {
      console.log("Creating default ProductionLot...");
      const res = await client.query(`
        INSERT INTO production_lot ("name", "productionPlanId")
        VALUES ('LOT-2026-001', $1)
        RETURNING "ID"
      `, [planId]);
      lotId = res.rows[0].ID;
    } else {
      lotId = lotRes.rows[0].ID;
    }

    // 5. Check or Insert ProductionSub
    let subRes = await client.query(`SELECT "ID" FROM production_sub WHERE "productionLotId" = $1 LIMIT 1`, [lotId]);
    let subId;
    if (subRes.rows.length === 0) {
      console.log("Creating default ProductionSub...");
      const res = await client.query(`
        INSERT INTO production_sub ("amountRequire", "amountCurrent", "productionLotId")
        VALUES (100, 0, $1)
        RETURNING "ID"
      `, [lotId]);
      subId = res.rows[0].ID;
    } else {
      subId = subRes.rows[0].ID;
    }

    // 6. Insert Mock Constructs (Serial Numbers)
    const secretKey = process.env.SECRET_KEY || "Please specify SECRET_KEY in .env file (this will be use by default).";
    const sampleSerials = [
      "CB-95-0001",
      "CB-95-0002",
      "JP-87-0001",
      "99202611160001000101",
      "99202611160001000201",
    ];

    console.log("\n--- Seeding Mock Serial Numbers into table 'construct' ---");
    for (const sn of sampleSerials) {
      const encrypted = encryptAes(sn, secretKey);
      await client.query(`
        INSERT INTO construct ("ID", "encryptIDValue", "status", "itemId", "productionSubId")
        VALUES ($1, $2, 'waiting', $3, $4)
        ON CONFLICT ("ID") DO UPDATE SET "status" = 'waiting'
      `, [sn, encrypted, itemId, subId]);
      console.log(`  [OK] Serial Number: ${sn}`);
    }

    console.log("\n>>> SEED COMPLETE! รหัสสินค้าทั้งหมดพร้อมใช้งานในระบบแล้วครับ <<<");
  } catch (err) {
    console.error("Seed error:", err.message);
  } finally {
    await client.end();
  }
}

seed();
