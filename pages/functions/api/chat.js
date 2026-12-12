// pramana.satyam.fyi/api/chat -> the MCP Worker's /chat. Adds the visitor's IP, vouched for by a shared secret,
// so the Worker can apply its per-visitor daily limit. The OpenAI key lives only in the Worker.
const UPSTREAM = "https://pramana-mcp.savarkararchive.workers.dev/chat";
export async function onRequestPost({ request, env }) {
  const origin = request.headers.get("origin");
  if (origin && new URL(origin).host !== new URL(request.url).host)
    return new Response(JSON.stringify({ error: "Not allowed." }), { status: 403, headers: { "content-type": "application/json" } });
  return fetch(env.CHAT_UPSTREAM || UPSTREAM, {
    method: "POST",
    headers: { "content-type": "application/json", "x-pramana-ip": request.headers.get("cf-connecting-ip") || "",
      "x-pramana-proxy": env.PROXY_SECRET || "" },
    body: request.body,
  });
}
