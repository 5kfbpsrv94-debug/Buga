
export default async function handler(req, res) {
  const token = process.env.TMDB_READ_ACCESS_TOKEN;
  if (!token) return res.status(503).json({ error: "TMDB_READ_ACCESS_TOKEN is not configured" });
  const path = String(req.query.path || "");
  const allowed = /^\/(search\/(multi|tv|movie)|tv\/\d+(\/season\/\d+)?|movie\/\d+)(\?.*)?$/;
  if (!allowed.test(path)) return res.status(400).json({ error: "Unsupported TMDB endpoint" });
  try {
    const upstream = await fetch("https://api.themoviedb.org/3" + path, {
      headers: { Authorization: `Bearer ${token}`, accept: "application/json" }
    });
    const body = await upstream.json();
    res.setHeader("Cache-Control", "s-maxage=300, stale-while-revalidate=3600");
    return res.status(upstream.status).json(body);
  } catch {
    return res.status(502).json({ error: "TMDB request failed" });
  }
}
