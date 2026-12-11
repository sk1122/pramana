// pramana.satyam.fyi/mcp -> the MCP Worker (same request: method, headers incl. Authorization, body)
const UPSTREAM = "https://pramana-mcp.savarkararchive.workers.dev/mcp";
export async function onRequest({ request }) {
  const u = new URL(request.url);
  return fetch(new Request(UPSTREAM + u.search, request));
}
