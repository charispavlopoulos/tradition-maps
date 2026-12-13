// ─────────────────────────────────────────────────────────────────────────────
// Auto-seed: on first start with an EMPTY database, load the bundled content
// (regions, traditions and photos) from a pg_dump made by export-data.bat.
//
// Where the content comes from (first match wins):
//   1. SEED_DIR environment variable
//   2. /app/seed            (inside the Docker image)
//   3. ../data-export       (when running from the project folder)
// The folder must contain tradition_maps.sql and, optionally, uploads/.
//
// It never touches a database that already has places in it.
// Disable completely with AUTO_SEED=false.
// ─────────────────────────────────────────────────────────────────────────────
const fs = require('fs');
const path = require('path');

function findSeedDir() {
  const candidates = [
    process.env.SEED_DIR,
    '/app/seed',
    path.join(__dirname, '..', 'data-export')
  ].filter(Boolean);
  return candidates.find(d => fs.existsSync(path.join(d, 'tradition_maps.sql')));
}

// Decode one field of PostgreSQL's COPY text format
function decodeField(s) {
  if (s === '\\N') return null;
  return s.replace(/\\(x[0-9a-fA-F]{1,2}|[0-7]{1,3}|.)/g, (m, c) => {
    switch (c) {
      case 'b': return '\b';
      case 'f': return '\f';
      case 'n': return '\n';
      case 'r': return '\r';
      case 't': return '\t';
      case 'v': return '\v';
      case '\\': return '\\';
    }
    if (c[0] === 'x') return String.fromCharCode(parseInt(c.slice(1), 16));
    if (/^[0-7]+$/.test(c)) return String.fromCharCode(parseInt(c, 8));
    return c;
  });
}

// Extract the rows of every "COPY public.<table> (...) FROM stdin;" block
function parseDump(sql) {
  const tables = {};
  const lines = sql.split(/\r?\n/);
  for (let i = 0; i < lines.length; i++) {
    const m = lines[i].match(/^COPY public\.(\w+) \((.+)\) FROM stdin;$/);
    if (!m) continue;
    const cols = m[2].split(',').map(c => c.trim().replace(/^"|"$/g, ''));
    const rows = [];
    for (i++; i < lines.length && lines[i] !== '\\.'; i++) {
      const vals = lines[i].split('\t').map(decodeField);
      const row = {};
      cols.forEach((c, k) => { row[c] = vals[k]; });
      rows.push(row);
    }
    tables[m[1]] = rows;
  }
  return tables;
}

function copyPhotos(seedDir) {
  const src = path.join(seedDir, 'uploads');
  const dst = path.join(__dirname, 'public', 'uploads');
  if (!fs.existsSync(src)) return 0;
  fs.mkdirSync(dst, { recursive: true });
  let n = 0;
  for (const f of fs.readdirSync(src)) {
    const from = path.join(src, f);
    const to = path.join(dst, f);
    if (fs.statSync(from).isFile() && !fs.existsSync(to)) {
      fs.copyFileSync(from, to);
      n++;
    }
  }
  return n;
}

module.exports = async function autoSeed(sequelize, Place, Tradition) {
  if (String(process.env.AUTO_SEED).toLowerCase() === 'false') return;

  const seedDir = findSeedDir();
  if (!seedDir) return;

  // Photos are copied on every start if missing (never overwritten), so a
  // fresh uploads volume always gets the bundled photos.
  const photos = copyPhotos(seedDir);
  if (photos) console.log(`Auto-seed: copied ${photos} bundled photos`);

  if (await Place.count() > 0) return; // existing content: leave it alone

  const data = parseDump(fs.readFileSync(path.join(seedDir, 'tradition_maps.sql'), 'utf8'));
  const places = (data.places || []).map(r => ({
    ...r,
    id: Number(r.id),
    latitude: Number(r.latitude),
    longitude: Number(r.longitude)
  }));
  const traditions = (data.traditions || []).map(r => ({
    ...r,
    id: Number(r.id),
    placeId: Number(r.placeId),
    images: r.images ? JSON.parse(r.images) : []
  }));
  if (!places.length) return;

  await sequelize.transaction(async (t) => {
    await Place.bulkCreate(places, { transaction: t, validate: true });
    await Tradition.bulkCreate(traditions, { transaction: t, validate: true });
    // Keep the id counters in step, so new places/traditions get fresh ids
    for (const table of ['places', 'traditions']) {
      await sequelize.query(
        `SELECT setval(pg_get_serial_sequence('${table}', 'id'), COALESCE((SELECT MAX(id) FROM ${table}), 1))`,
        { transaction: t }
      );
    }
  });
  console.log(`Auto-seed: loaded ${places.length} places and ${traditions.length} traditions`);
};

module.exports.parseDump = parseDump;
