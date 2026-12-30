// Usage: npm run import:cards   (re-imports cardsinfo.json into the database)
import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'fs';
import { dirname } from 'path';
import initSqlJs from 'sql.js';
import { config, PROJECT_ROOT } from '../src/config.js';
import { syncCardPool } from '../src/database/import-cards.js';
import { resolve } from 'path';

const SQL = await initSqlJs({
  locateFile: () => resolve(PROJECT_ROOT, 'node_modules/sql.js/dist/sql-wasm.wasm'),
});

const dbPath = config.database.path;
if (!existsSync(dbPath)) {
  console.error(`Database not found at ${dbPath}. Start the server once first (npm start) to create the schema.`);
  process.exit(1);
}

const db = new SQL.Database(readFileSync(dbPath));
db.run('PRAGMA foreign_keys = ON;');
const count = syncCardPool(db, config.database.cardsJson);
mkdirSync(dirname(dbPath), { recursive: true });
writeFileSync(dbPath, Buffer.from(db.export()));
console.log(`Imported ${count} cards into ${dbPath}`);
db.close();
