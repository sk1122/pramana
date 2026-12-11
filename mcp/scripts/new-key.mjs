// Issue an API key: prints the key (give it to the customer once; it is not stored) and the command that registers it.
// usage: node scripts/new-key.mjs <customer-id> [free|pro|enterprise] [--local]
import { randomBytes, createHash } from "node:crypto";
const [customer, plan = "free", where] = process.argv.slice(2);
if (!customer || !/^[a-z0-9._-]{2,64}$/i.test(customer)) { console.error("usage: node scripts/new-key.mjs <customer-id> [free|pro|enterprise] [--local]"); process.exit(1); }
const key = "pk_" + randomBytes(24).toString("base64url");
const hash = createHash("sha256").update(key).digest("hex");
const rec = JSON.stringify({ customer, plan, created: new Date().toISOString().slice(0, 10) });
console.log(`key:  ${key}`);
console.log(`register: npx wrangler kv key put --binding KEYS ${where === "--local" ? "--local " : "--remote "}${hash} '${rec}'`);
