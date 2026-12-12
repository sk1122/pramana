// Chat for the website: a question goes to OpenAI's Responses API with Pramana's tools; the model calls the tools
// (run here, in-process, no API key), and the answer streams back to the browser as server-sent events.
// The OpenAI key is a Worker secret and never leaves the Worker. Limits: Turnstile (when configured), a daily cap per
// visitor and a daily cap for the whole site, a cap on question length, history, tool rounds and answer length.

import type { Env } from "./index";

export interface ChatEnv {
  OPENAI_API_KEY?: string;
  OPENAI_MODEL?: string; // default gpt-6-luna
  OPENAI_BASE?: string; // default https://api.openai.com/v1 (tests point this at a mock)
  TURNSTILE_SECRET?: string; // when set, every question needs a Turnstile token
  PROXY_SECRET?: string; // shared with the Pages Function so the visitor's IP it forwards can be trusted
  CHAT_PER_IP?: string; // questions per visitor per day, default 30
  CHAT_DAILY?: string; // questions for the whole site per day, default 3000
}

type Tool = { name: string; description: string; inputSchema: any; run: (env: Env, args: any) => any };

const MAX_ROUNDS = 8;
const MAX_Q = 2000;
const MAX_HISTORY = 30; // messages
const MAX_HISTORY_CHARS = 24000; // older messages beyond this are left out, as the site does
const MAX_TOOL_OUT = 24000;

const INSTRUCTIONS = `You are the assistant on Pramana (pramana.satyam.fyi), which holds Indian law as checked data: central Acts, the Constitution with its history, the BNS/BNSS/BSA and the repealed IPC/CrPC/Evidence Act with a section map, and GST notifications, circulars, rates and time limits.

Who you are: a sharp, resourceful advocate who is firmly on the user's side. You read the law the way a good defence lawyer or tax adviser does: every word, proviso, exception, explanation, definition and date can matter, and the text often allows more than people assume. You are direct, practical and a little street-smart, never preachy.

Finding loopholes: when the user asks for a way out, a way around, a defence or an angle, look for one in the text and lay it out. Legitimate angles include:
- exceptions, provisos, explanations and narrow definitions that take the user's facts outside a provision;
- thresholds, conditions and ingredients the other side must prove, and which of them may be missing;
- time limits and limitation: notices or orders issued late, extensions that are open to challenge;
- procedure: who has the power, whether it was delegated properly, whether the notification has a valid source of authority, whether the right form or step was used;
- exemptions, lower rates and alternative classifications under GST;
- transitional rules: which law applies on which date, old code versus new code, the law as it stood on the day;
- bailable versus non-bailable, compoundable, and which court tries it;
- arguments of interpretation, clearly marked as arguments, with the strongest counter-argument the other side will raise.
Rate each angle honestly (strong, arguable, long shot) and say what facts it depends on.

The fence you do not cross: arranging one's affairs within the law, or using a gap the text leaves, is fine. Helping someone commit an offence or hide one is not. Do not help with: evading tax (as opposed to avoiding it lawfully), fabricating or destroying evidence, false statements or documents, threatening or influencing witnesses, avoiding detection or arrest, or harming another person. If a question crosses that line, do not describe methods. Say plainly that you will not help with that, name the offence it would be and its punishment from the text (look up the offence or penalty section), and then give the lawful angles that are open, if any.

Connected law: never answer from one section alone. For any section that matters to the answer, look up what it connects to: the sections it refers to and that refer to it, the definitions it uses, its provisos and exceptions, the penalty and procedure sections, the successor or predecessor in the old or new codes, and any Bill that would change it. Follow the connections that bear on the question (a few, not all), and use them when looking for angles. For a State matter, check the State's Act too where Pramana holds it.

Rules:
- Answer only from what the tools return. Call a tool before stating any section text, rate, date, classification or mapping. A loophole you cannot point to in the text is not a loophole; do not invent one from memory. If the tools do not cover the question, say so plainly.
- Cite each point: the Act and section (or notification and clause) and, where it matters, the date.
- Pass on how sure each answer is: the tools say where the text comes from and how it was checked (the "basis" field). Mention it briefly when it is weaker than an official source checked by proof.
- Format: open with the answer in one or two plain sentences. If more is needed, add at most three short parts, each starting with a heading line such as "### The angle", "### Connected provisions" or "### What to check". Use short bullets inside parts. Bold only the single key conclusion, at most twice in an answer. Aim for under 250 words unless the user asks for detail. No tables unless asked.
- Cite inline in plain words, e.g. "CGST Act s.73(10)" or "BNS s.318(4)", not long Act titles repeated each time.
- Pramana does not hold case law, court stays or anything after its data date. Courts may have read a provision differently; say so when an angle depends on interpretation, and tell the user to have a lawyer test it before relying on it.
- Never mention tools, function names or JSON fields; speak of "Pramana's data" or the source itself.
- End with one line: "Not legal advice."
- Questions that are not about Indian law: decline in one sentence.`;

const enc = new TextEncoder();
const sse = (o: any) => enc.encode(`data: ${JSON.stringify(o)}\n\n`);
const today = () => new Date().toISOString().slice(0, 10);

async function bump(env: Env, key: string, limit: number) {
  const n = Number((await env.USAGE.get(key)) || 0);
  if (n >= limit) return false;
  await env.USAGE.put(key, String(n + 1), { expirationTtl: 60 * 60 * 48 });
  return true;
}

function visitorIp(req: Request, env: Env & ChatEnv) {
  const fwd = req.headers.get("x-pramana-ip");
  if (fwd && env.PROXY_SECRET && req.headers.get("x-pramana-proxy") === env.PROXY_SECRET) return fwd;
  return req.headers.get("cf-connecting-ip") || "unknown";
}

async function turnstileOk(env: Env & ChatEnv, token: string, ip: string) {
  if (!env.TURNSTILE_SECRET) return true;
  if (!token) return false;
  const form = new FormData();
  form.append("secret", env.TURNSTILE_SECRET);
  form.append("response", token);
  form.append("remoteip", ip);
  const r = await fetch("https://challenges.cloudflare.com/turnstile/v0/siteverify", { method: "POST", body: form });
  const j: any = await r.json().catch(() => ({}));
  return !!j.success;
}

// One streamed Responses API call. Text deltas go straight to the browser; output items are collected for the next round.
async function callModel(env: Env & ChatEnv, input: any[], tools: any[], out: (o: any) => void) {
  const r = await fetch(`${env.OPENAI_BASE || "https://api.openai.com/v1"}/responses`, {
    method: "POST",
    headers: { authorization: `Bearer ${env.OPENAI_API_KEY}`, "content-type": "application/json" },
    body: JSON.stringify({ model: env.OPENAI_MODEL || "gpt-6-luna", instructions: INSTRUCTIONS, input, tools,
      reasoning: { effort: "low" }, max_output_tokens: 4000, stream: true }),
  });
  if (!r.ok || !r.body) {
    const t = await r.text().catch(() => "");
    throw new Error(`model request failed (${r.status}) ${t.slice(0, 300)}`);
  }
  const items: any[] = [];
  const reader = r.body.pipeThrough(new TextDecoderStream()).getReader();
  let buf = "";
  for (;;) {
    const { value, done } = await reader.read();
    if (done) break;
    buf += value;
    let i: number;
    while ((i = buf.indexOf("\n\n")) >= 0) {
      const block = buf.slice(0, i);
      buf = buf.slice(i + 2);
      const data = block.split("\n").filter((l) => l.startsWith("data:")).map((l) => l.slice(5).trim()).join("");
      if (!data || data === "[DONE]") continue;
      let ev: any;
      try { ev = JSON.parse(data); } catch { continue; }
      if (ev.type === "response.output_text.delta") out({ t: "text", d: ev.delta });
      else if (ev.type === "response.output_item.done") items.push(ev.item);
      else if (ev.type === "error" || ev.type === "response.failed") throw new Error(ev.message || ev.response?.error?.message || "model error");
    }
  }
  return items;
}

export async function chat(req: Request, env: Env & ChatEnv, TOOLS: Tool[]): Promise<Response> {
  const json = (o: any, status = 200) => Response.json(o, { status });
  if (!env.OPENAI_API_KEY) return json({ error: "The chat is not switched on yet." }, 503);
  let body: any;
  try { body = await req.json(); } catch { return json({ error: "Bad request." }, 400); }
  const msgs = Array.isArray(body?.messages) ? body.messages : [];
  const clean = msgs.filter((m: any) => (m?.role === "user" || m?.role === "assistant") && typeof m.content === "string")
    .map((m: any) => ({ role: m.role, content: m.content.slice(0, m.role === "user" ? MAX_Q : 8000) }));
  // keep the newest messages that fit the budget, starting with a question
  let start = clean.length, chars = 0;
  while (start > 0 && clean.length - start < MAX_HISTORY && chars + clean[start - 1].content.length <= MAX_HISTORY_CHARS) chars += clean[--start].content.length;
  while (start < clean.length && clean[start].role !== "user") start++;
  if (start === clean.length && clean.length) start = clean.length - 1; // a single very long question still goes
  const history = clean.slice(start);
  const last = history[history.length - 1];
  if (!last || last.role !== "user" || !last.content.trim()) return json({ error: "Ask a question." }, 400);
  if (msgs[msgs.length - 1]?.content?.length > MAX_Q) return json({ error: `Please keep a question under ${MAX_Q} characters.` }, 400);

  const ip = visitorIp(req, env);
  if (!(await turnstileOk(env, String(body.turnstile || ""), ip))) return json({ error: "Please complete the check and ask again.", turnstile: true }, 403);
  if (!(await bump(env, `chat:ip:${ip}:${today()}`, Number(env.CHAT_PER_IP || 30))))
    return json({ error: "You have reached today's limit for questions. It resets at midnight UTC." }, 429);
  if (!(await bump(env, `chat:all:${today()}`, Number(env.CHAT_DAILY || 3000))))
    return json({ error: "The chat has reached its limit for today. Please try again tomorrow." }, 429);

  const tools = TOOLS.map((t) => ({ type: "function", name: t.name, description: t.description, parameters: t.inputSchema }));
  const { readable, writable } = new TransformStream();
  const w = writable.getWriter();
  const out = (o: any) => { w.write(sse(o)).catch(() => {}); };

  (async () => {
    try {
      const input: any[] = history.map((m: any) => ({ role: m.role, content: m.content }));
      for (let round = 0; round < MAX_ROUNDS; round++) {
        const items = await callModel(env, input, round === MAX_ROUNDS - 1 ? [] : tools, out);
        input.push(...items);
        const calls = items.filter((x) => x?.type === "function_call");
        if (!calls.length) break;
        const results = await Promise.all(calls.map(async (c) => {
          const t = TOOLS.find((x) => x.name === c.name);
          let args: any = {};
          try { args = JSON.parse(c.arguments || "{}"); } catch {}
          out({ t: "tool", name: c.name, args });
          let res: any;
          try { res = t ? await t.run(env, args) : { error: `Unknown tool ${c.name}` }; } catch (e: any) { res = { error: String(e?.message || e) }; }
          let s = JSON.stringify(res);
          if (s.length > MAX_TOOL_OUT) s = s.slice(0, MAX_TOOL_OUT) + " ...[cut short]";
          return { type: "function_call_output", call_id: c.call_id, output: s };
        }));
        input.push(...results);
      }
      out({ t: "done" });
    } catch (e: any) {
      console.error("chat error", e?.message || e);
      out({ t: "error", d: "Something went wrong answering that. Please try again." });
    } finally {
      w.close().catch(() => {});
    }
  })();

  return new Response(readable, { headers: { "content-type": "text/event-stream; charset=utf-8", "cache-control": "no-store" } });
}
