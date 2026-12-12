// Pramana MCP server: Indian law as checked data, over the Model Context Protocol (streamable HTTP, stateless).
// Data lives in ./data (made by tools/gen_mcp_data.py) and is read through the ASSETS binding; nothing is public
// except through this worker. Every answer says where its text came from and how far it is checked.

import { chat, type ChatEnv } from "./chat";

export interface Env extends ChatEnv {
  ASSETS: Fetcher;
  KEYS: KVNamespace; // sha256(api key) -> {"customer": "...", "plan": "free"|"pro", "daily": n}
  USAGE: KVNamespace; // "u:<customer>:<yyyy-mm-dd>" -> count
  OPEN_ACCESS?: string; // "1" lets requests without a key through (local testing only)
}

const PROTOCOL = "2025-06-18";
const SERVER = { name: "pramana", version: "0.1.0" };
const BASIS: Record<string, string> = {
  gazette: "parsed from the Gazette of India print; structure and every cross-reference checked by proof",
  official: "parsed from the Legislative Department's text of the Constitution; structure and references checked by proof",
  "india-code": "parsed from India Code's consolidated text; sections and cross-references checked, meaning not modelled",
  "gazette-enacted": "parsed from the Gazette of India print as enacted; sections checked; amendments made after enactment (e.g. by the Finance Act, 2026) are not yet applied",
  cbic: "parsed from CBIC's tax information portal (taxinformation.cbic.gov.in); references checked against the GST Acts and Rules",
  copy: "parsed from lexifina/india-law's copy of India Code; sections checked, not yet compared with India Code's own PDF",
  "repealed-act": "a repealed central Act, as India Code records it; its text is not held",
  repealed: "repealed code, kept so that old citations can be read and mapped",
  state: "a State or Union territory Act, sections as found in the State's published text (scanned prints may carry misreadings); not checked by proof",
  read: "successor read by hand against both texts",
  "text-match": "successor proposed by comparing the two texts; not yet read by hand",
};

// ---------- data

const cache = new Map<string, any>();
async function load(env: Env, path: string): Promise<any> {
  if (cache.has(path)) return cache.get(path);
  const r = await env.ASSETS.fetch(new Request(`https://assets.local/${path}`));
  if (!r.ok) return null;
  const j = await r.json();
  cache.set(path, j);
  return j;
}

type ActEntry = { id: string; name: string; year: number | null; basis: string; in_force: boolean; sections: number;
  aliases: string[]; repealed_by?: string; repealed_on?: string; as_on?: string; state?: string };

const norm = (s: string) =>
  s.toLowerCase().replace(/\bthe\b/g, " ").replace(/[^a-z0-9]+/g, " ").replace(/\s+/g, " ").trim();

async function resolveAct(env: Env, q: string): Promise<ActEntry | null> {
  const idx: ActEntry[] = await load(env, "index.json");
  const n = norm(q);
  if (!n) return null;
  const year = n.match(/\b(1[6-9]\d\d|20\d\d)$/)?.[1];
  const bare = n.replace(/\s*\b(1[6-9]\d\d|20\d\d)$/, "");
  for (const a of idx) if (a.id === q || norm(a.name) === n || a.aliases.some((x) => norm(x) === n)) return a;
  for (const a of idx) if (a.aliases.some((x) => norm(x) === bare) && (!year || String(a.year) === year)) return a;
  // without the year, or with words in a slightly different order
  const words = new Set(n.split(" "));
  let best: [number, ActEntry | null] = [0, null];
  const namesState = (a: ActEntry) => !!a.state && norm(a.state).split(" ").filter((w) => w.length > 3).every((w) => words.has(w));
  for (const a of idx) {
    if (a.state && !namesState(a)) continue;
    if (year && a.year && String(a.year) !== year) continue; // a cited year must match: the 1961 Act is not the 2025 one
    const aw = norm(a.name).split(" ");
    const hit = aw.filter((w) => words.has(w)).length;
    const score = hit / Math.max(aw.length, words.size);
    if (score > best[0]) best = [score, a];
  }
  if (best[0] >= 0.75) return best[1];
  // a State Act named without its State: only if exactly one State Act fits
  const st = idx.filter((a) => a.state && (() => { const aw = norm(a.name).split(" "); return aw.filter((w) => words.has(w)).length / Math.max(aw.length, words.size) >= 0.75; })());
  return st.length === 1 ? st[0] : null;
}

const secKey = (s: string) => String(s).trim().replace(/^(section|sec\.?|s\.|article|art\.?)\s*/i, "").replace(/\s+/g, "").toUpperCase();
const baseSec = (s: string) => secKey(s).replace(/\(.*$/, "");

async function getSection(env: Env, act: ActEntry, sec: string) {
  if (act.id === "constitution") {
    const c = await load(env, "constitution.json");
    const a = c.articles[baseSec(sec)];
    return a ? { num: baseSec(sec), heading: a.heading, text: a.text, omitted: a.omitted, _art: a } : null;
  }
  const d = await load(env, `act/${act.id}.json`);
  return d?.sections.find((s: any) => secKey(s.num) === baseSec(sec)) ?? null;
}

// "17(5)(b)" -> the sub-units under (5)(b)
function subPath(sec: string) { const m = secKey(sec).match(/^[0-9A-Z]+((?:\([0-9A-Za-z]+\))+)$/); return m ? m[1].toLowerCase() : ""; }
function pickSubs(s: any, sec: string) {
  const p = subPath(sec);
  if (!p || !s?.subs?.length) return null;
  const hit = s.subs.filter((u: [string, string]) => u[0].toLowerCase() === p || u[0].toLowerCase().startsWith(p + "("));
  return hit.length ? hit.map((u: [string, string]) => ({ path: u[0], text: u[1] })) : [];
}

function ymd(date?: string): number | null {
  if (!date) return null;
  const m = date.match(/^(\d{4})-(\d{2})-(\d{2})$/);
  return m ? +`${m[1]}${m[2]}${m[3]}` : null;
}

// ---------- tools

async function getProvision(env: Env, args: any) {
  const act = await resolveAct(env, String(args.act ?? ""));
  if (!act) return { found: false, reason: `No Act matches "${args.act}". Try search_law.` };
  if (act.basis === "repealed-act")
    return { found: false, act: act.name, act_no: (act as any).act_no, repealed: true, repealed_by: act.repealed_by,
      reason: "This Act is repealed and its text is not held.", basis: BASIS["repealed-act"] };
  const s = await getSection(env, act, String(args.section ?? ""));
  if (!s) return { found: false, act: act.name, reason: `${act.name} has no section or article ${args.section}.`, basis: BASIS[act.basis] };
  const out: any = { found: true, act: act.name, act_id: act.id, section: s.num, heading: s.heading, omitted: !!s.omitted,
    text: s.text, basis: BASIS[act.basis], state: act.state };
  const part = pickSubs(s, String(args.section ?? ""));
  if (part && part.length) { out.subsection = subPath(String(args.section)); out.subsection_text = part; out.text = undefined;
    out.full_section_text_available = "ask without the sub-section for the whole section"; }
  else if (part) out.subsection_note = `No sub-unit ${subPath(String(args.section))} was found in the parsed text; it may be printed inside a neighbouring clause. The whole section is given.`;
  if (act.id === "constitution") {
    const c = await load(env, "constitution.json");
    out.text_as_on = c.as_on;
    const d = ymd(args.date);
    const vs: [number, string | null][] | undefined = s._art.versions;
    if (d && vs) {
      let cur: [number, string | null] | null = null;
      for (const v of vs) if (v[0] <= d) cur = v;
      out.on_date = args.date;
      out.text_on_date = cur ? cur[1] : null;
      out.in_force_on_date = !!(cur && cur[1]);
      const iso = (n: number) => String(n).replace(/(\d{4})(\d\d)(\d\d)/, "$1-$2-$3");
      const next = vs.find((v) => v[0] > d);
      if (cur && cur[1]) out.version_from = iso(cur[0]);
      else out.note = next && next[1] ? `Not yet in force on ${args.date}; in force from ${iso(next[0])}.` : `Not in force on ${args.date}.`;
      if (next && cur && cur[1]) out.next_change = iso(next[0]);
    } else if (d) {
      out.on_date = args.date;
      out.note = "No dated history is recorded for this article; the replay found no change to it, or does not reach it yet.";
    }
  }
  if (act.basis === "repealed") {
    const conc = await load(env, "concordance.json");
    const m = conc[act.id]?.[s.num];
    out.repealed = { by: act.repealed_by, on: act.repealed_on, successor: m ? successor(m) : null };
  }
  return out;
}

function successor(m: any) {
  if (!m || !m.new_act || m.new_act === "-" || m.relation === "none")
    return { exists: false, relation: m?.relation ?? "unknown", basis: m ? BASIS[m.basis] : undefined, note: m?.note || "no successor recorded" };
  return { exists: true, act: m.new_act.toUpperCase(), section: `${m.new_sec}${m.path || ""}`, relation: m.relation,
    partial: m.partial || undefined, basis: BASIS[m.basis], note: m.note || undefined };
}

async function oldToNew(env: Env, args: any) {
  const code = norm(String(args.code ?? "")).replace(/\s/g, "");
  const key = ({ ipc: "ipc", indianpenalcode: "ipc", crpc: "crpc", codeofcriminalprocedure: "crpc", iea: "iea", evidenceact: "iea",
    indianevidenceact: "iea" } as any)[code];
  if (!key) return { error: "code must be IPC, CrPC or Evidence Act" };
  const conc = await load(env, "concordance.json");
  const sec = baseSec(String(args.section ?? ""));
  const old = await load(env, `act/${key}.json`);
  const os = old.sections.find((s: any) => secKey(s.num) === sec);
  if (!os) return { found: false, reason: `${old.name} has no section ${sec}.` };
  const m = conc[key][sec];
  return { old: { act: old.name, section: sec, heading: os.heading }, successor: m ? successor(m) : null,
    note: m ? undefined : "No successor proposed yet for this section: none was clear enough from the texts, and it has not been read by hand." };
}

async function newToOld(env: Env, args: any) {
  const act = norm(String(args.act ?? "")).replace(/\s/g, "");
  const key = ({ bns: "bns", bnss: "bnss", bsa: "bsa" } as any)[act];
  if (!key) return { error: "act must be BNS, BNSS or BSA" };
  const sec = baseSec(String(args.section ?? ""));
  const conc = await load(env, "concordance.json");
  const out: any[] = [];
  for (const code of ["ipc", "crpc", "iea"])
    for (const [old, m] of Object.entries<any>(conc[code]))
      if (m.new_act === key && String(m.new_sec) === sec) out.push({ code: code.toUpperCase(), section: old, relation: m.relation, basis: BASIS[m.basis] });
  return { act: key.toUpperCase(), section: sec, predecessors: out };
}

// citations in free text: "section 302 of the Indian Penal Code", "s. 438 CrPC", "u/s 420 IPC", "Article 21"
const SHORTS = "IPC|I\\.P\\.C\\.?|Cr\\.?P\\.?C\\.?|BNSS|BNS|BSA|CPC|C\\.P\\.C\\.?|CGST Act|IGST Act|UTGST Act|NI Act|N\\.I\\. Act|PMLA|NDPS Act|POCSO Act|Evidence Act";
const NUM = "\\d+[A-Z]{0,3}(?:\\s*\\([0-9a-zA-Z]+\\))*";
const ACTNAME = `(?:the\\s+)?(?:[A-Z][A-Za-z()'\\-]*(?:\\s+(?:of|and|for|the|to|in|on|&|[A-Z][A-Za-z()'\\-]*))*?\\s+(?:Act|Code|Sanhita|Adhiniyam|Rules)(?:,?\\s*\\d{4})?)`;
const KW = "(?:[Ss]ections?|SECTIONS?|[Ss]ecs?\\.?|[Ss]s?\\.|[Uu]/[Ss]\\.?|[Uu]nder\\s+[Ss]ection)";
const SEP = `\\s*(?:,|and|&|/|or|read\\s+with|r/w)\\s*(?:${KW}\\s*)?`;
const RE_SEC = new RegExp(`\\b${KW}\\s*(${NUM}(?:${SEP}${NUM})*)\\s*(?:of\\s+)?(?:the\\s+)?(${SHORTS}|${ACTNAME})`, "g");
const RE_TAIL = new RegExp(`\\b(${NUM})\\s+(${SHORTS})\\b`, "g");
const RE_RULE = new RegExp(`\\b(?:[Rr]ules?|[Rr]r?\\.)\\s*(${NUM}(?:${SEP}${NUM})*)\\s*(?:of\\s+)?(?:the\\s+)?(CGST Rules(?:,?\\s*2017)?|IGST Rules(?:,?\\s*2017)?|Central Goods and Services Tax Rules(?:,?\\s*2017)?|Integrated Goods and Services Tax Rules(?:,?\\s*2017)?)`, "g");
const RE_NOTIF = /\b(?:[Nn]otification\s*(?:[Nn]o\.?)?\s*)?\d{1,3}\s*\/\s*20[12]\d\s*[-–—]\s*(?:Central|Integrated|Union\s+Territory)\s+Tax(?:\s*\(Rate\))?|\b(?:[Nn]otification\s*(?:[Nn]o\.?)?\s*)?\d{1,3}\s*\/\s*20[12]\d\s*[-–—]\s*Compensation\s+Cess(?:\s*\(Rate\))?/g;
const RE_ART = new RegExp(`\\bArt(?:icles?|s?\\.)\\s*(${NUM}(?:\\s*(?:,|and|&|or)\\s*${NUM})*)(\\s+of\\s+the\\s+Constitution)?`, "g");

async function checkCitations(env: Env, args: any) {
  const text = String(args.text ?? "");
  if (text.length > 200000) return { error: "text is over 200,000 characters; send it in parts" };
  const d = ymd(args.as_of) ?? +new Date().toISOString().slice(0, 10).replace(/-/g, "");
  const hits: { at: number; raw: string; act: string; secs: string[] }[] = [];
  const split = (s: string) => s.split(/\s*(?:,|\band\b|&|\/|\bor\b|read\s+with|r\/w)\s*(?:(?:sections?|secs?\.?|ss?\.)\s*)?/i).map((x) => x.trim()).filter(Boolean);
  for (const m of text.matchAll(RE_SEC)) hits.push({ at: m.index!, raw: m[0], act: m[2], secs: split(m[1]) });
  for (const m of text.matchAll(RE_TAIL)) if (!hits.some((h) => m.index! >= h.at && m.index! < h.at + h.raw.length))
    hits.push({ at: m.index!, raw: m[0], act: m[2], secs: [m[1]] });
  for (const m of text.matchAll(RE_ART)) hits.push({ at: m.index!, raw: m[0], act: "constitution", secs: split(m[1]) });
  for (const m of text.matchAll(RE_RULE)) hits.push({ at: m.index!, raw: m[0], act: m[2], secs: split(m[1]) });
  const notifs: any[] = [];
  for (const m of text.matchAll(RE_NOTIF)) {
    const r: any = await findNotif(env, m[0]);
    notifs.push({ citation: m[0].trim(), offset: m.index, status: r.found ? (r.rec.rescinded_by?.length ? "rescinded" : "ok") : (r.ambiguous ? "ambiguous" : "not_found"),
      id: r.found ? r.rec.id : undefined, date: r.found ? r.rec.date : undefined, subject: r.found ? r.rec.subject : undefined,
      rescinded_by: r.found && r.rec.rescinded_by?.length ? r.rec.rescinded_by : undefined, amended_by: r.found && r.rec.amended_by?.length ? r.rec.amended_by : undefined,
      candidates: r.candidates });
  }
  hits.sort((a, b) => a.at - b.at);
  const conc = await load(env, "concordance.json");
  const out: any[] = [];
  for (const h of hits.slice(0, 500)) {
    const act = await resolveAct(env, h.act.replace(/\s+/g, " "));
    for (const sec of h.secs) {
      const r: any = { citation: h.raw.trim(), offset: h.at, act_as_written: h.act, section: sec.replace(/\s+/g, "") };
      if (!act) { r.status = "unknown_act"; r.note = "Not one of the Acts held, so it is not checked (State Acts, Rules, notifications and some central Acts such as the Income-tax Act, 1961 are not covered yet)."; out.push(r); continue; }
      r.act = act.name;
      if (act.basis === "repealed-act") {
        r.status = "repealed_act"; r.repealed_by = act.repealed_by;
        r.note = `${act.name} ${(act as any).act_no ? "(" + (act as any).act_no + ") " : ""}is repealed; India Code records it as repealed by ${act.repealed_by}. Its text is not held, so the section is not checked. It may still govern events before its repeal.`;
        r.basis = BASIS["repealed-act"]; out.push(r); continue;
      }
      const s = await getSection(env, act, sec);
      if (!s) { r.status = "no_such_section"; r.note = `${act.name} has no section ${baseSec(sec)}.`; out.push(r); continue; }
      r.heading = s.heading;
      if (s.omitted) r.status = "omitted";
      else if (act.basis === "repealed" && d >= 20240701) {
        r.status = "repealed_code";
        r.successor = successor(conc[act.id]?.[s.num]);
        r.note = `${act.name} was repealed with effect from 1 July 2024. Offences committed before then are still tried under it.`;
      } else r.status = "ok";
      const part = pickSubs(s, sec);
      if (part && !part.length) r.subsection_note = `Section ${s.num} exists, but sub-unit ${subPath(sec)} was not found in the parsed text; check the printed section.`;
      if (act.id === "constitution" && s._art?.versions && d) {
        let cur: any = null;
        for (const v of s._art.versions) if (v[0] <= d) cur = v;
        if (cur && !cur[1]) r.status = "not_in_force_on_date";
      }
      r.basis = BASIS[act.basis];
      out.push(r);
    }
  }
  const count = (k: string) => out.filter((x) => x.status === k).length;
  return { as_of: String(d).replace(/(\d{4})(\d\d)(\d\d)/, "$1-$2-$3"), citations: out.length, gst_notifications: notifs.length ? notifs : undefined,
    summary: { ok: count("ok"), repealed_code: count("repealed_code"), repealed_act: count("repealed_act"), no_such_section: count("no_such_section"),
      omitted: count("omitted"), unknown_act: count("unknown_act"), not_in_force_on_date: count("not_in_force_on_date") },
    results: out, coverage: "Central Acts in force (882), the Constitution, the repealed IPC, CrPC and Evidence Act, and an index of 4,600 repealed central Acts. GST: the CGST, IGST and Compensation Cess Rules and every GST notification since 2017. Other Rules, State Acts and case law are not covered yet." };
}

async function offenceClass(env: Env, args: any) {
  const sec = baseSec(String(args.section ?? ""));
  const s1 = await load(env, "schedule1.json");
  let rows = s1.part1.filter((r: any) => String(r.section) === sec);
  const want = secKey(String(args.section ?? ""));
  if (want !== sec) {
    // the rows for one sub-section: its labelled row and the unlabelled rows that follow it
    const i = rows.findIndex((r: any) => secKey(r.label || "") === want);
    if (i >= 0) { let j = i + 1; while (j < rows.length && !rows[j].label) j++; rows = rows.slice(i, j); }
  }
  if (!rows.length) return { found: false, reason: `The BNSS First Schedule has no row for BNS section ${sec}. Definitions and general provisions have none.` };
  return { found: true, bns_section: sec, rows: rows.map((r: any) => ({ label: r.label || undefined, offence: r.offence,
    punishment: r.punishment_text, cognizable: r.cognizable_raw, bailable: r.bailable_raw, triable_by: r.court })),
    note: "From the BNSS First Schedule, Part I. Its explanatory note (1) says the offence and punishment columns indicate the substance of the BNS section and are not its definition; read the BNS section itself.",
    basis: BASIS.gazette };
}

// common names for provisions whose text uses other words
const ALSO: Record<string, string> = {
  "anticipatory bail": "bail apprehending arrest", "cheque bounce": "dishonour cheque", fir: "information cognizable offence",
  sedition: "endangering sovereignty unity integrity", "zero fir": "information cognizable offence irrespective",
  "electronic evidence": "admissibility electronic record", "mob lynching": "group five more persons acting concert murder",
};
const STOPW = new Set(["the", "and", "shall", "with", "any", "such", "which", "who", "whoever", "may", "for", "that", "under", "this",
  "section", "sanhita", "code", "person"]);

async function searchLaw(env: Env, args: any) {
  const raw = String(args.query ?? "").toLowerCase().trim();
  if (!raw) return { results: [] };
  const q = ALSO[raw] ? `${raw} ${ALSO[raw]}` : raw;
  const words = [...new Set(q.match(/[a-z]{3,}/g) || [])].filter((w) => !STOPW.has(w));
  const idx: ActEntry[] = await load(env, "index.json");
  const byId = new Map(idx.map((a) => [a.id, a]));
  const H: [string, string, string][] = await load(env, "headings.json");
  const nq = norm(raw);
  const acts = idx.filter((a) => nq.length > 2 && (norm(a.name).includes(nq) || a.aliases.some((x) => norm(x) === nq)))
    .filter((a) => !args.scope || args.scope === "all" || (args.scope === "state") === !!a.state)
    .slice(0, 5).map((a) => ({ act: a.name, act_id: a.id, in_force: a.in_force, sections: a.sections, state: a.state }));
  const score = new Map<number, number>();
  for (const w of words) {
    const shard = await load(env, `search/${w.slice(0, 2)}.json`);
    const ids: number[] = shard?.[w] || [];
    if (!ids.length) continue;
    const idf = Math.log(1 + H.length / ids.length);
    for (const i of ids) score.set(i, (score.get(i) || 0) + idf + (norm(H[i][2]).includes(w) ? idf : 0));
  }
  const want = Math.min(Number(args.limit) || 15, 50);
  if (args.scope === "central" || args.scope === "state")
    for (const i of [...score.keys()]) if (!!byId.get(H[i][0])?.state !== (args.scope === "state")) score.delete(i);
  const ranked = [...score.entries()].sort((x, y) => y[1] - x[1] ||
    (byId.get(H[y[0]][0])?.in_force ? 1 : 0) - (byId.get(H[x[0]][0])?.in_force ? 1 : 0)).slice(0, want);
  return { query: raw, matched_also: ALSO[raw] ? ALSO[raw] : undefined, acts,
    sections: ranked.map(([i]) => ({ act: byId.get(H[i][0])?.name, act_id: H[i][0], section: H[i][1], heading: H[i][2],
      in_force: byId.get(H[i][0])?.in_force, state: byId.get(H[i][0])?.state })) };
}


// ---------- connected law: cross-references and Bills

async function relatedProvisions(env: Env, args: any) {
  const act = await resolveAct(env, String(args.act ?? ""));
  if (!act) return { found: false, reason: `No Act matches "${args.act}". Try search_law.` };
  const sec = baseSec(String(args.section ?? ""));
  const idx: ActEntry[] = await load(env, "index.json");
  const nameOf = new Map(idx.map((a) => [a.id, a.name]));
  const r = (await load(env, `refs/${act.id}.json`)) || { out: {}, in: {} };
  const out = (r.out[sec] || []).map((x: any) => ({ in_part: x.from_path || undefined, words: x.raw,
    points_to: x.to_act ? { act: nameOf.get(x.to_act) || x.to_act, act_id: x.to_act, section: x.to_section, part: x.to_path || undefined } : { act: x.to_act_name, held: false, section: x.to_section },
    exists: x.ok === true ? true : x.ok === false ? false : undefined }));
  const inc = (r.in[sec] || []);
  const lim = Math.min(Number(args.limit) || 60, 200);
  const incoming = inc.slice(0, lim).map((x: any) => ({ act: nameOf.get(x.from_act) || x.from_act, act_id: x.from_act, section: x.from_section,
    part: x.from_path || undefined, to_part: x.to_path || undefined, words: x.raw }));
  // the definitions section of the same Act, for terms the section uses
  let definitions: any;
  const d = act.id !== "constitution" ? await load(env, `act/${act.id}.json`) : null;
  if (d) {
    const defs = d.sections.find((s: any) => /definition|interpretation/i.test(s.heading || "")) ?? d.sections.find((s: any) => s.num === "2");
    const me = d.sections.find((s: any) => secKey(s.num) === sec);
    if (defs && me && defs.num !== me.num) {
      const terms = [...String(defs.text).matchAll(/["“]([^"”]{2,60})["”]\s+(?:means|includes|shall)/g)].map((m) => m[1]);
      const low = String(me.text).toLowerCase();
      const used = [...new Set(terms.filter((t) => low.includes(t.toLowerCase())))].slice(0, 25);
      definitions = { section: defs.num, heading: defs.heading, terms_used_here: used };
    }
  }
  return { found: true, act: act.name, act_id: act.id, section: sec,
    refers_to: out, refers_to_count: out.length,
    referred_to_by: incoming, referred_to_by_count: inc.length, referred_to_by_shown: incoming.length,
    definitions,
    note: "From the parsed text: each reference was checked against the Act it points to ('exists'). A reference to an Act Pramana does not hold is listed with held: false. Read the connected sections before relying on one alone.",
    basis: BASIS[act.basis] };
}

async function billsAffecting(env: Env, args: any) {
  const b = await load(env, "bills.json");
  if (!b) return { found: false, reason: "No Bill data is loaded." };
  const actQ = String(args.act ?? "").trim();
  const sec = args.section ? baseSec(String(args.section)) : "";
  if (!actQ || /^constitution$/i.test(actQ)) {
    const rows = b.constitution.filter((x: any) => !sec || (x.arts || []).includes(sec));
    return { found: rows.length > 0, act: "Constitution of India", article: sec || undefined,
      bills: rows.map((x: any) => ({ bill: `Constitution (${x.n}) Amendment Bill`, title: x.title, status: x.status, articles: x.arts,
        rules_it_would_break: (x.broken || []).map((y: any) => Array.isArray(y) ? y[1] : y) })),
      note: "Constitution Amendment Bills applied word for word to the Constitution; 'rules_it_would_break' are statements proved true today and false after the Bill.",
      basis: "Bill text from sansad.in applied by tools/bill_apply.py; the breaks are proved in Lean" };
  }
  const act = await resolveAct(env, actQ);
  if (!act) return { found: false, reason: `No Act matches "${args.act}". Try search_law.` };
  const list = (b.amending[act.id] || []).map((x: any) => ({ ...x,
    instructions: x.instructions.filter((i: any) => !sec || baseSec(String(i.sec || "")) === sec) }))
    .filter((x: any) => !sec || x.instructions.length);
  return { found: list.length > 0, act: act.name, section: sec || undefined, bills: list,
    note: list.length ? "Each instruction is checked against today's India Code text: 'new words stand' means the change is in the text; 'old words missing' or 'old words stand' may mean it was never made, or was changed again later."
      : `No amending Bill read so far touches ${sec ? "this section of " : ""}this Act. Pramana has read ${Object.keys(b.amending).length ? "a sample" : "none"} of the ${b.listed || "listed"} Bills since 1952, so this does not mean there is none.`,
    basis: "Bill text from sansad.in, instructions read by tools/bill_check.py against India Code" };
}

// ---------- GST: notifications, circulars, chain of authority, 2017 rates

const NTYPES: [RegExp, string][] = [
  [/^(ct|central\s*tax)\s*\(?\s*(r|rate)\s*\)?$/i, "Central Tax (Rate)"], [/^(ct|central\s*tax)$/i, "Central Tax"],
  [/^(it|igst|integrated\s*tax)\s*\(?\s*(r|rate)\s*\)?$/i, "Integrated Tax (Rate)"], [/^(it|igst|integrated\s*tax)$/i, "Integrated Tax"],
  [/^(utt|ut\s*tax|union\s*territory\s*tax)\s*\(?\s*(r|rate)\s*\)?$/i, "Union Territory Tax (Rate)"], [/^(utt|ut\s*tax|union\s*territory\s*tax)$/i, "Union Territory Tax"],
  [/^(cc|comp(ensation)?\s*cess)\s*\(?\s*(r|rate)\s*\)?$/i, "Compensation Cess (Rate)"], [/^(cc|comp(ensation)?\s*cess)$/i, "Compensation Cess"],
];
function parseNotif(q: string) {
  const m = q.replace(/notification\s*(no\.?)?\s*/i, "").match(/(\d+)\s*\/\s*(\d{4})\s*[-–—]?\s*(.*)$/);
  if (!m) return null;
  const t = m[3].trim().replace(/[.,;]+$/, "");
  const type = NTYPES.find(([re]) => re.test(t))?.[1] ?? "";
  return { number: m[1], year: m[2], type };
}
async function findNotif(env: Env, q: string) {
  const p = parseNotif(q);
  if (!p) return { error: `Could not read a notification number in "${q}". Write it like 13/2017-Central Tax (Rate).` };
  const idx: any[] = await load(env, "gst/notifications.json");
  const hits = idx.filter((n) => n.id.startsWith(`${p.number}/${p.year}-`) && (!p.type || n.type === p.type));
  if (!hits.length) return { found: false, reason: `No GST notification ${p.number}/${p.year}${p.type ? "-" + p.type : ""} is held.` };
  if (hits.length > 1) return { found: false, ambiguous: true, candidates: hits.map((h) => h.id), reason: "Give the type, e.g. Central Tax or Central Tax (Rate)." };
  return { found: true, rec: await load(env, `gst/n/${hits[0].slug}.json`) };
}

async function getNotification(env: Env, args: any) {
  const r: any = await findNotif(env, String(args.notification ?? ""));
  if (!r.found) return r;
  const n = r.rec;
  const out: any = { ...n, basis: BASIS.cbic };
  if (!args.include_text) { out.text = undefined; out.text_excerpt = (n.text || "").slice(0, 1500); }
  out.status = n.rescinded_by?.length ? `rescinded or superseded by ${n.rescinded_by.join(", ")}` :
    n.amended_by?.length ? `in force, amended by ${n.amended_by.length} later notification(s)` : "no later amendment or rescission recorded";
  return out;
}

async function chainOfAuthority(env: Env, args: any) {
  const r: any = await findNotif(env, String(args.notification ?? ""));
  if (!r.found) return r;
  const n = r.rec, steps: any[] = [];
  const idx: ActEntry[] = await load(env, "index.json");
  const c = await load(env, "constitution.json");
  const art = (k: string) => c.articles[k] ? { article: k, heading: c.articles[k].heading } : { article: k };
  const acts = new Set<string>();
  for (const e of n.empowering) {
    const act = idx.find((a) => a.id === e.act_id);
    let heading: string | undefined, exists: boolean | undefined;
    if (act && e.provision) { const s = await getSection(env, act, e.provision); exists = !!s; heading = s?.heading; }
    steps.push({ level: "empowering provision", as_cited: e.raw, act: act?.name, provision: e.provision, heading,
      provision_exists_today: exists, resolves: e.resolves, since_amended: e.since_amended?.length ? e.since_amended : undefined });
    if (act) acts.add(act.id);
  }
  const consti: any[] = [];
  if ([...acts].some((a) => /central-goods|union-territory-goods|cgst-rules/.test(a))) consti.push({ ...art("246A"), why: "power of Parliament to make laws on goods and services tax" });
  if ([...acts].some((a) => /integrated-goods|igst-rules/.test(a))) { if (!consti.some((x) => x.article === "246A")) consti.push({ ...art("246A"), why: "power of Parliament to make laws on goods and services tax" }); consti.push({ ...art("269A"), why: "GST on supplies in inter-State trade, levied by the Government of India" }); }
  if ([...acts].some((a) => /compensation/.test(a))) consti.push({ instrument: "Constitution (One Hundred and First Amendment) Act, 2016, section 18", why: "law to compensate States for loss of revenue" });
  if (/recommendations?\s+of\s+the\s+(GST\s+)?Council/i.test((n.powers_clause || "") + " " + (n.text || "").slice(0, 3000))) consti.push({ ...art("279A"), why: "the notification is issued on the recommendations of the GST Council" });
  return { notification: n.id, date: n.date, subject: n.subject, chain: [{ level: "notification", id: n.id, date: n.date }, ...steps,
    ...consti.map((x) => ({ level: "Constitution", ...x }))], unresolved: steps.filter((x) => !x.resolves).length,
    note: "Empowering provisions are read from the notification's own words and resolved against the GST Acts and Rules as they stand today; 'since_amended' lists later substitutions of a provision. The constitutional links are the articles under which the Acts are made.",
    basis: BASIS.cbic };
}

async function searchGst(env: Env, args: any) {
  const words = [...new Set((String(args.query ?? "").toLowerCase().match(/[a-z0-9]{3,}/g) || []).filter((w) => !STOPW.has(w)))];
  const kind = String(args.kind ?? "all");
  const N: any[] = await load(env, "gst/notifications.json"), C: any[] = await load(env, "gst/circulars.json");
  const total = N.length + C.length;
  const score = new Map<string, number>();
  // full text, with words in the subject counting double; rarer words count more
  for (const w of words) {
    const ids: string[] = (await load(env, `gst/search/${w.slice(0, 2)}.json`))?.[w] || [];
    if (!ids.length) continue;
    const idf = Math.log(1 + total / ids.length);
    for (const raw of ids) { const subj = raw.endsWith("*"); const id = subj ? raw.slice(0, -1) : raw; score.set(id, (score.get(id) || 0) + idf * (subj ? 2 : 1)); }
  }
  const inRange = (d: string) => (!args.from || d >= args.from) && (!args.to || d <= args.to);
  const out: any[] = [];
  const consider = (id: string, sc: number) => {
    const isN = id[0] === "n", x = (isN ? N : C)[+id.slice(1)];
    if (!x || !inRange(x.date || "")) return;
    if (isN ? !(kind === "all" || kind === "notification") || (args.type && x.type !== args.type) : !(kind === "all" || kind === x.kind)) return;
    out.push(isN ? { sc, kind: "notification", id: x.id, date: x.date, subject: x.subject } : { sc, kind: x.kind, number: x.number, date: x.date, subject: x.subject });
  };
  if (words.length) for (const [id, sc] of score) consider(id, sc);
  else { N.forEach((_, i) => consider("n" + i, 0)); C.forEach((_, i) => consider("c" + i, 0)); }
  out.sort((x, y) => y.sc - x.sc || String(y.date).localeCompare(String(x.date)));
  return { results: out.slice(0, Math.min(Number(args.limit) || 15, 50)).map(({ sc, ...r }) => r), total: out.length, basis: BASIS.cbic };
}

async function getCircular(env: Env, args: any) {
  const q = String(args.number ?? "").replace(/^(circular|instruction|order)\s*(no\.?)?\s*/i, "").trim();
  const idx: any[] = await load(env, "gst/circulars.json");
  const hits = idx.filter((c) => c.number === q || c.number.replace(/\s/g, "") === q.replace(/\s/g, "") || c.number.startsWith(q + "/") || q.startsWith(c.number));
  if (!hits.length) return { found: false, reason: `No GST circular, instruction or order numbered ${q} is held.` };
  if (hits.length > 1 && !hits.some((h) => h.number === q)) return { found: false, ambiguous: true, candidates: hits.slice(0, 20).map((h) => `${h.kind} ${h.number} (${h.date})`) };
  const h = hits.find((x) => x.number === q) || hits[0];
  const rec = await load(env, `gst/c/${h.slug}.json`);
  return { found: true, ...rec, text: args.include_text ? rec.text : undefined, text_excerpt: args.include_text ? undefined : (rec.text || "").slice(0, 1500), basis: BASIS.cbic };
}

async function gstRate2017(env: Env, args: any) {
  const r = await load(env, "gst/rates-2017.json");
  const hsn = String(args.hsn ?? "").replace(/\s/g, "");
  const words = (String(args.query ?? "").toLowerCase().match(/[a-z]{3,}/g) || []).filter((w) => !STOPW.has(w));
  // an HSN row covers a code when the row's heading is a prefix of it (or the code a prefix of the row's); longer matches first
  const codes = (x: any) => String(x.hsn).split(/\s*(?:,|;|\bor\b|\band\b)\s*/i).map((h: string) => h.replace(/[^0-9]/g, "")).filter(Boolean);
  const best = (x: any) => Math.max(0, ...codes(x).map((h: string) => (hsn.startsWith(h) ? h.length : h.startsWith(hsn) ? hsn.length - 0.5 : 0)));
  const rows = (hsn ? r.rows.map((x: any) => [best(x), x]).filter((p: any) => p[0] > 0).sort((a: any, b: any) => b[0] - a[0]).map((p: any) => p[1])
    : r.rows.filter((x: any) => words.length && words.every((w) => x.description.toLowerCase().includes(w)))).slice(0, 15);
  const n: any = (await findNotif(env, r.notification)).rec;
  return { notification: r.notification, issued: r.date, rows,
    warning: `These are the CGST rates as first issued in ${r.notification} (in force from 1 July 2017). It has been amended ${n?.amended_by?.length ?? "many"} times since, including the 2025 rate changes; the amendments are not applied here. Do not use these as today's rate: use gst_rate_on_date.`,
    amended_by: n?.amended_by, basis: BASIS.cbic };
}

async function gstRateOn(env: Env, args: any) {
  const r = await load(env, "gst/rate-history.json");
  const date = /^\d{4}-\d\d-\d\d$/.test(String(args.date ?? "")) ? String(args.date) : new Date().toISOString().slice(0, 10);
  if (date < "2017-07-01") return { error: "GST rates start on 1 July 2017." };
  const hsn = String(args.hsn ?? "").replace(/\s/g, "");
  const words = (String(args.query ?? "").toLowerCase().match(/[a-z]{3,}/g) || []).filter((w) => !STOPW.has(w));
  if (!hsn && !words.length) return { error: "Give an hsn code or a query (words from the description)." };
  const codes = (x: any) => String(x.hsn).split(/\s*(?:,|;|\bor\b|\band\b)\s*/i).map((h: string) => h.replace(/[^0-9]/g, "")).filter(Boolean);
  const score = (v: any) => hsn ? Math.max(0, ...codes(v).map((h: string) => (hsn.startsWith(h) ? h.length : h.startsWith(hsn) ? hsn.length - 0.5 : 0)))
    : (words.every((w) => v.description.toLowerCase().includes(w)) ? 1 : 0);
  const hits: any[] = [];
  for (const row of r.rows) {
    const v = row.versions.find((v: any) => v.from <= date && (v.to === null || date <= v.to));
    if (!v) continue;
    const sc = score(v); if (sc <= 0) continue;
    hits.push([sc, { base: row.base, schedule: v.schedule, sno: row.sno, cgst_rate: v.cgst_rate, igst_rate: (parseFloat(v.cgst_rate) * 2) + "%",
      hsn: v.hsn, description: v.description, in_this_form: { from: v.from, to: v.to ?? "in force", by: v.by, clause: v.clause },
      history: row.versions.map((x: any) => `${x.from}..${x.to ?? "now"}: ${x.cgst_rate} (${x.by})`) }]);
  }
  hits.sort((a, b) => b[0] - a[0]);
  // exemption (2/2017, then 10/2025-CT(Rate)) and compensation cess (1/2017-CC(Rate)) in force on the date, same matching
  const side = async (file: string) => {
    const h = await load(env, file); const out: any[] = [];
    for (const row of h.rows) {
      const v = row.versions.find((v: any) => v.from <= date && (v.to === null || date <= v.to));
      if (!v || !v.hsn) continue; const sc = score(v); if (sc <= 0) continue;
      out.push([sc, { base: row.base ?? undefined, sno: row.sno, hsn: v.hsn, description: v.description, rate: v.rate ?? undefined, condition: v.condition ?? undefined,
        in_this_form: { from: v.from, to: v.to ?? "in force", by: v.by } }]);
    }
    out.sort((a, b) => b[0] - a[0]); const top = out.length ? out[0][0] : 0;
    return { rows: out.filter((x) => x[0] === top).slice(0, 25).map((x) => x[1]), unapplied: h.unapplied_count, end: h.end_of_cess };
  };
  const ex = await side("gst/exemption-history.json"), cess = await side("gst/cess-history.json");
  const base = Object.entries(r.bases).filter(([, b]: any) => b.in_force_from <= date).pop();
  return { date, rate_notification_in_force: base?.[0], rows: hits.slice(0, 15).map((h) => h[1]), more: Math.max(0, hits.length - 15),
    exemption_entries: ex.rows, compensation_cess_entries: cess.rows,
    caution: `CGST rate; IGST is twice it, and SGST/UTGST equals it. A matching exemption entry (2/2017, from 22 September 2025 10/2025-Central Tax (Rate)) takes the goods out of tax if its description and condition fit; ${ex.unapplied} exemption and ${cess.unapplied} cess amendments could not be applied mechanically. Concessional-rate notifications other than these, and conditions in other columns, are not covered. ${r.unapplied.length} amending instructions (mostly corrigenda citing Gazette page and line, and Explanations) could not be applied mechanically and are not reflected. Several rows can cover one HSN: the more specific description prevails. Not legal advice.`,
    basis: BASIS.cbic };
}

// ---------- GST: time limit for a demand notice and order (ss.73, 74, 74A), from the Act, rule 80 and the notifications

const TN_GROUP1 = ["chandigarh", "delhi", "gujarat", "haryana", "jammu and kashmir", "ladakh", "punjab", "rajasthan", "tamil nadu", "uttar pradesh", "uttarakhand"];
const TN_DISTRICTS = ["chennai", "tiruvallur", "chengalpattu", "kancheepuram", "tirunelveli", "tenkasi", "kanyakumari", "thoothukudi", "virudhunagar"];
// due date of the annual return, FY -> [date, source]
function annualDue(fy: number, state: string, district: string): { date: string; source: string; note?: string } {
  const st = state.toLowerCase().trim(), di = district.toLowerCase().trim();
  if (fy === 2017) {
    if (!st) return { date: "2020-02-05", source: "6/2020-Central Tax (Table, serial 1)", note: "5 February 2020 for Chandigarh, Delhi, Gujarat, Haryana, J&K, Ladakh, Punjab, Rajasthan, Tamil Nadu, UP, Uttarakhand; 7 February 2020 elsewhere. Give the State for the exact date. The earlier date is used here." };
    return TN_GROUP1.includes(st) ? { date: "2020-02-05", source: "6/2020-Central Tax (Table, serial 1)" } : { date: "2020-02-07", source: "6/2020-Central Tax (Table, serial 2)" };
  }
  if (fy === 2018) return { date: "2020-12-31", source: "41/2020-Central Tax, as amended by 69/2020-Central Tax and 80/2020-Central Tax" };
  if (fy === 2019) return { date: "2021-03-31", source: "95/2020-Central Tax, as amended by 4/2021-Central Tax" };
  if (fy === 2020) return { date: "2022-02-28", source: "rule 80(1A) of the CGST Rules, inserted by 40/2021-Central Tax" };
  if (fy === 2022 && st === "tamil nadu" && TN_DISTRICTS.includes(di)) return { date: "2024-01-10", source: "rule 80(1B) of the CGST Rules, inserted by 2/2024-Central Tax" };
  return { date: `${fy + 1}-12-31`, source: "rule 80(1) of the CGST Rules (31 December following the end of the financial year)",
    note: fy === 2022 && st === "tamil nadu" && !di ? "For nine Tamil Nadu districts the date is 10 January 2024 (rule 80(1B)); give the district." : undefined };
}
// orders under s.73(9) for these years: the s.73(10) limit extended under s.168A
const EXT73: Record<number, { date: string; source: string }> = {
  2017: { date: "2023-12-31", source: "9/2023-Central Tax (s.168A), which replaced the 30 September 2023 of 13/2022-Central Tax" },
  2018: { date: "2024-04-30", source: "56/2023-Central Tax (s.168A), which replaced the 31 March 2024 of 9/2023-Central Tax" },
  2019: { date: "2024-08-31", source: "56/2023-Central Tax (s.168A), which replaced the 30 June 2024 of 9/2023-Central Tax" },
};
const addM = (iso: string, months: number) => { const d = new Date(iso + "T00:00:00Z"); const day = d.getUTCDate(); d.setUTCDate(1); d.setUTCMonth(d.getUTCMonth() + months);
  const last = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 0)).getUTCDate(); d.setUTCDate(Math.min(day, last)); return d.toISOString().slice(0, 10); };
const addD = (iso: string, days: number) => { const d = new Date(iso + "T00:00:00Z"); d.setUTCDate(d.getUTCDate() + days); return d.toISOString().slice(0, 10); };

async function noticeTimeLimit(env: Env, args: any) {
  const m = String(args.financial_year ?? "").match(/(20\d\d)\s*[-–/]\s*(\d{2,4})/);
  const fy = m ? +m[1] : NaN;
  const kind = String(args.kind ?? "demand");
  const fraud = /fraud|suppress|wilful|74/i.test(String(args.ground ?? ""));
  if (kind !== "erroneous_refund" && !(fy >= 2017)) return { error: "financial_year must be like 2019-20 (from 2017-18)." };
  const out: any = { inputs: { financial_year: m ? `${m[1]}-${String(+m[1] + 1).slice(2)}` : undefined, kind, ground: fraud ? "fraud, wilful misstatement or suppression" : "any other reason" }, steps: [] };
  const rd = String(args.refund_date ?? "");
  const fyStart = kind === "erroneous_refund" && /^\d{4}-\d\d/.test(rd) ? (+rd.slice(5, 7) >= 4 ? +rd.slice(0, 4) : +rd.slice(0, 4) - 1) : fy;
  const new74A = fyStart >= 2024;
  let start: string, startWhat: string, startSource: string;
  if (kind === "erroneous_refund") {
    if (!/^\d{4}-\d\d-\d\d$/.test(String(args.refund_date ?? ""))) return { error: "For an erroneous refund, give refund_date as YYYY-MM-DD." };
    start = args.refund_date; startWhat = "date of the erroneous refund"; startSource = new74A ? "s.74A(2)" : fraud ? "s.74(10)" : "s.73(10)";
  } else {
    const due = annualDue(fy, String(args.state ?? ""), String(args.district ?? ""));
    start = due.date; startWhat = "due date of the annual return for the year"; startSource = due.source;
    if (due.note) out.steps.push({ note: due.note });
  }
  out.steps.push({ what: startWhat, date: start, source: startSource });
  if (new74A) {
    const notice = addM(start, 42);
    out.section = "74A (financial year 2024-25 onward)";
    out.notice_by = notice; out.steps.push({ what: "last date for the show cause notice: 42 months from that date", date: notice, source: "s.74A(2)" });
    out.order_rule = "order within 12 months of the notice, extendable once by up to 6 months by the Commissioner or an officer authorised by him (reasons recorded in writing, before the 12 months expire)";
    out.steps.push({ what: "order", rule: out.order_rule, source: "s.74A(7)" });
    if (args.notice_date) { out.order_by = addM(args.notice_date, 12); out.order_by_if_extended = addM(args.notice_date, 18); }
  } else {
    const years = fraud ? 5 : 3, sec = fraud ? "74" : "73", lead = fraud ? 6 : 3;
    out.section = sec;
    let order = addM(start, 12 * years), orderSrc = `s.${sec}(10): ${years} years from the ${startWhat}`;
    out.steps.push({ what: `last date for the order under s.${sec}(9), as the Act provides`, date: order, source: orderSrc });
    if (!fraud && kind !== "erroneous_refund" && EXT73[fy]) {
      order = EXT73[fy].date; orderSrc = EXT73[fy].source;
      out.steps.push({ what: "extended under s.168A", date: order, source: orderSrc });
      out.caution = "The s.168A extensions (9/2023 and 56/2023-Central Tax, and the earlier 13/2022) have been challenged before High Courts and the Supreme Court. Check the current state of that litigation before relying on these dates either way.";
    }
    if (!fraud && kind === "erroneous_refund" && start <= "2022-02-28" && addM(start, 36) >= "2020-03-01") {
      const excluded = 730; // 1 March 2020 to 28 February 2022, both days included
      order = addD(order, excluded);
      out.steps.push({ what: "period 1 March 2020 to 28 February 2022 excluded from the computation", date: order, source: "13/2022-Central Tax, clause (ii) (s.168A), deemed in force from 1 March 2020" });
    }
    out.order_by = order;
    out.notice_by = addM(order, -lead);
    out.steps.push({ what: `last date for the show cause notice: at least ${lead} months before the order's time limit`, date: out.notice_by, source: `s.${sec}(2)` });
  }
  const verdicts: any = {};
  if (args.notice_date && out.notice_by) verdicts.notice = args.notice_date <= out.notice_by ? "within time" : `late: issued ${args.notice_date}, last date ${out.notice_by}`;
  if (args.order_date && out.order_by) verdicts.order = args.order_date <= out.order_by ? "within time" : `late: issued ${args.order_date}, last date ${out.order_by}`;
  if (Object.keys(verdicts).length) out.verdict = verdicts;
  out.not_covered = "Not taken into account: the date of service of the notice or order (as opposed to issue), stays or exclusions ordered by a court, State-specific extensions under the State GST Acts, and any notification after the data date. This computes the statutory dates; it is not legal advice.";
  out.basis = BASIS.cbic;
  return out;
}

async function about(env: Env) {
  const meta = await load(env, "meta.json");
  return { ...meta, what_is_checked: BASIS, site: "https://pramana.satyam.fyi", proofs: "https://github.com/sk1122/pramana",
    not_legal_advice: "Pramana reports what the texts say and how they connect. It is not legal advice." };
}

const TOOLS = [
  { name: "get_provision", description: "Text of a section of a central Act or a State Act (name the State, e.g. 'Assam Excise Act'), or an article of the Constitution, with where the text comes from. For the Constitution, give a date to get the article as it stood that day. For the repealed IPC, CrPC or Evidence Act, also returns the successor in the BNS, BNSS or BSA.",
    inputSchema: { type: "object", properties: { act: { type: "string", description: "Act name, short name (IPC, BNS, CrPC, CGST Act) or 'Constitution'" },
      section: { type: "string", description: "Section or article number, e.g. 302, 21A, 16(4)" }, date: { type: "string", description: "Optional YYYY-MM-DD (Constitution only)" } }, required: ["act", "section"] }, run: getProvision },
  { name: "check_citations", description: "Find every citation of a section or article in a document (petition, judgment, contract, notice) and check each: does the Act exist, does the section exist, is it omitted, was the code repealed (with its successor), was the article in force on the date.",
    inputSchema: { type: "object", properties: { text: { type: "string", description: "Document text, up to 200,000 characters" },
      as_of: { type: "string", description: "Optional YYYY-MM-DD: check against the law on this date (default today)" } }, required: ["text"] }, run: checkCitations },
  { name: "old_to_new", description: "Successor of a section of the repealed IPC, CrPC or Indian Evidence Act in the BNS, BNSS or BSA, with the relation (same, merged, split, none) and whether it was read by hand.",
    inputSchema: { type: "object", properties: { code: { type: "string", description: "IPC, CrPC or Evidence Act" }, section: { type: "string" } }, required: ["code", "section"] }, run: oldToNew },
  { name: "new_to_old", description: "Which sections of the IPC, CrPC or Evidence Act a section of the BNS, BNSS or BSA replaced.",
    inputSchema: { type: "object", properties: { act: { type: "string", description: "BNS, BNSS or BSA" }, section: { type: "string" } }, required: ["act", "section"] }, run: newToOld },
  { name: "offence_classification", description: "For a BNS section: whether the offence is cognizable, bailable, and which court tries it, from the BNSS First Schedule.",
    inputSchema: { type: "object", properties: { section: { type: "string", description: "BNS section, e.g. 103 or 303(2)" } }, required: ["section"] }, run: offenceClass },
  { name: "search_law", description: "Find Acts and sections by words in their names, headings and text: central Acts, and State and Union territory Acts (Andaman and Nicobar Islands, Andhra Pradesh, Arunachal Pradesh, Assam, Bihar).",
    inputSchema: { type: "object", properties: { query: { type: "string" }, scope: { type: "string", enum: ["all", "central", "state"], description: "default all" }, limit: { type: "number" } }, required: ["query"] }, run: searchLaw },
  { name: "get_gst_notification", description: "A GST notification by number (e.g. 13/2017-Central Tax (Rate)): date, subject, the provisions it is issued under (resolved against the Acts and Rules), what it amends or rescinds, what later amended or rescinded it, and its text.",
    inputSchema: { type: "object", properties: { notification: { type: "string" }, include_text: { type: "boolean" } }, required: ["notification"] }, run: getNotification },
  { name: "gst_chain_of_authority", description: "For a GST notification: the chain of legal authority behind it, from the notification to the section or rule it is issued under, to the Act, to the articles of the Constitution.",
    inputSchema: { type: "object", properties: { notification: { type: "string" } }, required: ["notification"] }, run: chainOfAuthority },
  { name: "search_gst_documents", description: "Search the full text of GST notifications (2017 onward, all 8 types), circulars, instructions and removal-of-difficulty orders, with optional type and date range.",
    inputSchema: { type: "object", properties: { query: { type: "string" }, kind: { type: "string", enum: ["all", "notification", "circular", "instruction", "order"] },
      type: { type: "string", description: "Notification type, e.g. Central Tax (Rate)" }, from: { type: "string", description: "YYYY-MM-DD" }, to: { type: "string" }, limit: { type: "number" } }, required: ["query"] }, run: searchGst },
  { name: "get_gst_circular", description: "A GST circular, instruction or order by number (e.g. 183/15/2022-GST or 183/15/2022): date, subject, provisions and notifications it cites, text.",
    inputSchema: { type: "object", properties: { number: { type: "string" }, include_text: { type: "boolean" } }, required: ["number"] }, run: getCircular },
  { name: "gst_rate_2017", description: "CGST rate and HSN rows from the original rate schedule, 1/2017-Central Tax (Rate), as first issued. Historical only: later amendments are not applied.",
    inputSchema: { type: "object", properties: { hsn: { type: "string" }, query: { type: "string", description: "words in the description" } } }, run: gstRate2017 },
  { name: "gst_rate_on_date", description: "CGST rate, exemption entries and compensation cess for goods on any date from 1 July 2017 (default today): the rate schedule of 1/2017-Central Tax (Rate) with all its amendments applied, then 9/2025-Central Tax (Rate) from 22 September 2025 with its amendments. Search by HSN code or description words; each row gives the notification and clause that put it in that form, and its full history.",
    inputSchema: { type: "object", properties: { hsn: { type: "string" }, query: { type: "string" }, date: { type: "string", description: "YYYY-MM-DD; default today" } } }, run: gstRateOn },
  { name: "gst_notice_time_limit", description: "Last dates for a GST demand show cause notice and order for a financial year (ss.73, 74, 74A of the CGST Act), from the annual return due date for that year (rule 80 and the notifications extending it) and the s.168A extensions. Give a notice or order date to check whether it was in time. Each step cites its source.",
    inputSchema: { type: "object", properties: { financial_year: { type: "string", description: "e.g. 2019-20" }, ground: { type: "string", description: "'fraud' (fraud, wilful misstatement, suppression: s.74) or 'other' (s.73). From 2024-25 both fall under s.74A." },
      kind: { type: "string", enum: ["demand", "erroneous_refund"] }, refund_date: { type: "string", description: "YYYY-MM-DD, for an erroneous refund" },
      state: { type: "string", description: "State of the principal place of business (matters for 2017-18 and 2022-23)" }, district: { type: "string" },
      notice_date: { type: "string", description: "YYYY-MM-DD, to check" }, order_date: { type: "string", description: "YYYY-MM-DD, to check" } }, required: [] }, run: noticeTimeLimit },
  { name: "related_provisions", description: "The law connected to a section: every section it refers to (in the same Act or another Act, each checked to exist), every section in any Act that refers to it, and the terms it uses that the Act's definitions section defines. Use it to find provisos, exceptions, penalties, procedure and definitions that bear on a section.",
    inputSchema: { type: "object", properties: { act: { type: "string" }, section: { type: "string" }, limit: { type: "number", description: "max incoming references to list, default 60" } }, required: ["act", "section"] }, run: relatedProvisions },
  { name: "bills_affecting", description: "Bills that would change, or did change, a section: amending Bills read instruction by instruction against the Act, and Constitution Amendment Bills (act 'Constitution', with an article) with the rules each would break.",
    inputSchema: { type: "object", properties: { act: { type: "string", description: "Act name, or 'Constitution'" }, section: { type: "string", description: "optional section or article" } }, required: ["act"] }, run: billsAffecting },
  { name: "about_pramana", description: "What the data covers, how each kind of text is checked, and its dates.",
    inputSchema: { type: "object", properties: {} }, run: (env: Env) => about(env) },
];

// ---------- auth and metering

const LIMITS: Record<string, number> = { free: 100, pro: 20000, enterprise: 1000000 };

async function sha256(s: string) {
  const b = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, "0")).join("");
}

async function authorise(req: Request, env: Env): Promise<{ customer: string; plan: string } | Response> {
  const h = req.headers.get("authorization") || "";
  const key = h.startsWith("Bearer ") ? h.slice(7).trim() : new URL(req.url).searchParams.get("key") || "";
  if (!key) {
    if (env.OPEN_ACCESS === "1") return { customer: "local", plan: "enterprise" };
    return new Response(JSON.stringify({ error: "An API key is required: send 'Authorization: Bearer <key>'." }),
      { status: 401, headers: { "content-type": "application/json", "www-authenticate": 'Bearer realm="pramana"' } });
  }
  const rec = await env.KEYS.get(await sha256(key), "json") as any;
  if (!rec) return new Response(JSON.stringify({ error: "Unknown API key." }), { status: 401, headers: { "content-type": "application/json" } });
  return { customer: rec.customer, plan: rec.plan || "free" };
}

async function meter(env: Env, who: { customer: string; plan: string }) {
  if (who.customer === "local") return true;
  const k = `u:${who.customer}:${new Date().toISOString().slice(0, 10)}`;
  const n = Number((await env.USAGE.get(k)) || 0);
  if (n >= (LIMITS[who.plan] ?? LIMITS.free)) return false;
  await env.USAGE.put(k, String(n + 1), { expirationTtl: 60 * 60 * 24 * 400 });
  return true;
}

// ---------- MCP over HTTP

const rpc = (id: any, result: any) => ({ jsonrpc: "2.0", id, result });
const rpcErr = (id: any, code: number, message: string) => ({ jsonrpc: "2.0", id, error: { code, message } });

async function handle(msg: any, env: Env, who: { customer: string; plan: string }) {
  const { id, method, params } = msg;
  if (id === undefined) return null; // a notification: nothing to answer
  switch (method) {
    case "initialize":
      return rpc(id, { protocolVersion: params?.protocolVersion === "2025-03-26" ? "2025-03-26" : PROTOCOL,
        capabilities: { tools: { listChanged: false } }, serverInfo: SERVER,
        instructions: "Indian law as checked data. Each answer says where its text comes from and how far it is checked; pass that on. Not legal advice." });
    case "ping":
      return rpc(id, {});
    case "tools/list":
      return rpc(id, { tools: TOOLS.map(({ run, ...t }) => t) });
    case "tools/call": {
      const t = TOOLS.find((x) => x.name === params?.name);
      if (!t) return rpcErr(id, -32602, `Unknown tool: ${params?.name}`);
      if (!(await meter(env, who)))
        return rpc(id, { isError: true, content: [{ type: "text", text: `Daily limit for the ${who.plan} plan reached.` }] });
      try {
        const out = await (t.run as any)(env, params.arguments || {});
        return rpc(id, { content: [{ type: "text", text: JSON.stringify(out, null, 1) }], structuredContent: out, isError: !!out?.error });
      } catch (e: any) {
        return rpc(id, { isError: true, content: [{ type: "text", text: `Error: ${e?.message || e}` }] });
      }
    }
    default:
      return rpcErr(id, -32601, `Method not found: ${method}`);
  }
}

export default {
  async fetch(req: Request, env: Env): Promise<Response> {
    const url = new URL(req.url);
    if (url.pathname === "/chat") {
      if (req.method !== "POST") return new Response("Method not allowed", { status: 405, headers: { allow: "POST" } });
      return chat(req, env, TOOLS as any);
    }
    const cors = { "access-control-allow-origin": "*", "access-control-allow-headers": "authorization, content-type, mcp-protocol-version, mcp-session-id",
      "access-control-allow-methods": "POST, GET, OPTIONS" };
    if (req.method === "OPTIONS") return new Response(null, { headers: cors });
    if (url.pathname === "/" && req.method === "GET")
      return new Response("Pramana MCP server. Connect an MCP client to /mcp with an API key. https://pramana.satyam.fyi\n",
        { headers: { "content-type": "text/plain", ...cors } });
    if (url.pathname !== "/mcp") return new Response("Not found", { status: 404 });
    if (req.method === "GET") return new Response("Method not allowed", { status: 405, headers: { allow: "POST", ...cors } });
    const who = await authorise(req, env);
    if (who instanceof Response) return who;
    let body: any;
    try { body = await req.json(); } catch { return Response.json(rpcErr(null, -32700, "Parse error"), { status: 400, headers: cors }); }
    const out = Array.isArray(body) ? (await Promise.all(body.map((m) => handle(m, env, who)))).filter(Boolean) : await handle(body, env, who);
    if (!out || (Array.isArray(out) && !out.length)) return new Response(null, { status: 202, headers: cors });
    return Response.json(out, { headers: cors });
  },
};
