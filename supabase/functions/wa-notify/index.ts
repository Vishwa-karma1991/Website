// Supabase Edge Function: new enquiry -> WhatsApp message to the owner
// Secrets needed (Edge Functions > Secrets): WEBHOOK_SECRET, WA_TO
//  Option A (easy, free, unofficial): CALLMEBOT_KEY
//  Option B (official Meta WhatsApp Cloud API): WA_TOKEN, WA_PHONE_ID  (+ optional WA_TEMPLATE, WA_LANG)
Deno.serve(async (req) => {
  if (req.headers.get("x-webhook-secret") !== Deno.env.get("WEBHOOK_SECRET"))
    return new Response("forbidden", { status: 403 });
  const { record: r } = await req.json();
  const text =
    `🔔 New Enquiry – Vishwakarma Roto Plast\n` +
    `Name: ${r.name}\nCompany/Country: ${r.company || "-"}\nPhone: ${r.phone}\n` +
    `Email: ${r.email || "-"}\nMessage: ${r.msg || "-"}`;
  const to = (Deno.env.get("WA_TO") || "").replace(/\D/g, ""); // 918347054832

  const token = Deno.env.get("WA_TOKEN"), pid = Deno.env.get("WA_PHONE_ID");
  if (token && pid) {
    const tpl = Deno.env.get("WA_TEMPLATE");
    const body = tpl
      ? { messaging_product: "whatsapp", to, type: "template", template: { name: tpl, language: { code: Deno.env.get("WA_LANG") || "en" },
          components: [{ type: "body", parameters: [{ type: "text", text: text.replace(/\n+/g, " | ") }] }] } }
      : { messaging_product: "whatsapp", to, type: "text", text: { body: text } };
    const res = await fetch(`https://graph.facebook.com/v20.0/${pid}/messages`, {
      method: "POST", headers: { Authorization: `Bearer ${token}`, "Content-Type": "application/json" }, body: JSON.stringify(body) });
    return new Response(await res.text(), { status: res.ok ? 200 : 502 });
  }
  const key = Deno.env.get("CALLMEBOT_KEY");
  if (key) {
    const res = await fetch(`https://api.callmebot.com/whatsapp.php?phone=${to}&apikey=${key}&text=${encodeURIComponent(text)}`);
    return new Response(await res.text(), { status: res.ok ? 200 : 502 });
  }
  return new Response("no WhatsApp provider configured", { status: 500 });
});
