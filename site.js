// Website no database vagar chale chhe: products = products.js, settings = niche FIELDS ma default values.
const sb = (window.supabase && window.CFG) ? supabase.createClient(CFG.url, CFG.key) : null;
// key: [label, type, default]  types: text, area, color, image, code
const FIELDS = {
'Brand & Colours': {
 company:['Company name','text','Vishwakarma Roto Plast'],
 logo:['Logo (PNG/JPG/WebP/SVG)','image','logo.png'],
 color_ac:['Main colour (red)','color','#D92D27'],
 color_ch:['Second colour (charcoal)','color','#4f5253']},
'Hero Slider & Highlights': {
 slides:['Hero slides – one per line: background image URL | small text | big text | paragraph | button text | button link | front image URL (optional)','area','/images/sliders/slide_1.jpg|Welcome To Our Company|Vishwakarma Roto Plast|Rotomoulding machinery manufacturer & exporter from Ahmedabad, India.|Explore Products|#products|\n/images/sliders/slide_2.jpg|S.S. CVT|Vertical Mould|We are leading manufacturer & exporter of all types of S.S. CVT Mould.|Read more|#products|/images/sliders/product_1.png'],
 marquee:['Scrolling strip (one item per line)','area','ROTOMOULDING MACHINES\nS.S. CVT MOULDS\nBIAXIAL MACHINES\nGRINDERS & MIXERS\nEXTRUDERS\nEXPORTED WORLDWIDE'],
 stats:['Counters (value|label per line)','area','10+|Years of expertise\n5000 L|Max capsule capacity\n11|Product lines\nGlobal|Reach & export']},
'About': {
 about_img:['About photo','image','/images/team.jpg'],
 about_title:['About heading','text','General Introduction – Vishwakarma Roto Plast'],
 about_text:['About text (blank line = new paragraph)','area','Vishwakarma roto plast has been established and led by visionary technical leader Mr. Arjun Katariya and Suresh Panchal, who has over ten years of extensive and really professional expertise in the plastics machine building industry. He has a thorough understanding of engineering methods, standards, and an automated system-oriented work culture. Our committed staff provides clients with high-quality goods and services.\n\nWith an equal focus on client happiness, our team works to consistently improve product performance.\n\nWe run our current activities out of well-organized facilities in Gujarat\u2019s rapidly rising industrial zone, which is close to Ahmedabad. Gujarat is a model state for the nation due to its impressive industrial and infrastructure expansion. In the near future, we intend to expand our business on a much larger scale.\n\nVishwakarma Roto Plast is a premier India-based manufacturer specializing in high-performance rotational molding machinery. With a strong focus on precision engineering and technological innovation, the company provides robust, energy-efficient solutions designed to meet the rigorous demands of the modern plastics industry. Serving both domestic and international markets, Vishwakarma Roto Plast has built a global reputation for excellence, delivering reliable machinery and exceptional craftsmanship that empowers businesses worldwide to achieve superior manufacturing efficiency.'],
 pills:['Highlights (title|text per line)','area','Global Reach|Manufacturer specializing in high-performance rotational molding machinery.\nInnovation|Our committed staff provides clients with high-quality goods and services.\nVersatility|The prime motto of our team is to provide utmost satisfaction to the clients.']},
'Products section': {
 prod_title:['Products heading','text','Our All Products'],
 prod_sub:['Products sub-text','text','We are leading manufacturer & exporter of all types of Rotational Molding Machinery.'],
 spec_title:['Machine details heading','text','Machine Details'],
 spec_sub:['Machine details sub-text','text','Specifications and features of our flagship rotomoulding machines.']},
'Contact': {
 address:['Address','area','Sahitya Industrial Hub, 257, Bakrol-Gatrad Rd, Bakrol Bujrang, Ahmedabad, Gujarat 382430, India'],
 contacts:['Contact persons (Name: phone, one per line)','area','Arjun Katariya: +91 96014 90898 \nSuresh Panchal: +91 83470 54832'],
 enquiry_wa:['Popup enquiry → WhatsApp number (digits only, with country code)','text','918347054832'],
 popup_delay:['Auto-open enquiry popup after N seconds (0 = off)','text','20'],
 phone1:['Phone 1 (with +country code)','text','+91 96014 90898'],
 phone2:['Phone 2','text','+91 83470 54832'],
 email:['Email (enquiries and contact)','text','vishwakarmafabandsolutions@gmail.com'],
 website:['Website','text','www.vishwakarmarotoplast.in'],
 whatsapp:['WhatsApp number (digits only, with country code)','text','918347054832'],
 catalog:['Catalog PDF link (URL)','text','/catalog.pdf'],
 map:['Google Map embed URL (optional)','text',''],
 map_img:['Map image (shown if no Google Map URL)','image',''],
 facebook:['Facebook URL','text',''],instagram:['Instagram URL','text','https://www.instagram.com/vishwakarmarotopalast'],linkedin:['LinkedIn URL','text',''],youtube:['YouTube URL','text','https://www.youtube.com/@vishwakarmarotoplast']},
'SEO & Advanced': {
 seo_title:['SEO title','text','Roto Moulding Machine Manufacturer | Vishwakarma Roto Plast, Ahmedabad'],
 seo_desc:['SEO description','area','Vishwakarma Roto Plast, Ahmedabad: roto moulding (rotomoulding) machine manufacturer and exporter. Roto plast machines, S.S. CVT moulds, grinders, mixers and pulverizers.'],
 footer:['Footer text','text','© Vishwakarma Roto Plast · Ahmedabad, India'],
 head_code:['Code in <head> (Google Analytics, etc.)','code',''],
 extra_html:['Extra HTML block (shown above Contact)','code',''],
 custom_css:['Custom CSS','code','']}};
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const lines = s => String(s || '').split(/\r?\n/).map(x => x.trim()).filter(Boolean);
async function loadSettings() {
  const m = {};
  return k => { if (k in m) return m[k]; for (const g in FIELDS) if (FIELDS[g][k]) return FIELDS[g][k][2]; return ''; };
}

function headerHTML(S, prods) {
  const cat = S('catalog');
  return '<header><div class="wrap"><nav><a class="lgw" href="/#top" style="--lg:url(\'' + esc(S('logo')) + '\')"><img class="lg" src="' + esc(S('logo')) + '" alt="' + esc(S('company')) + '"></a>' +
  '<ul id="mn"><li><a href="/#top">Home</a></li><li><a href="/#about">About Us</a></li><li class="dd"><a href="/#products">All Products ▾</a><ul>' +
  prods.map(p => '<li><a href="/product?id=' + p.id + '">' + esc(p.title) + '</a></li>').join('') + '</ul></li>' +
  '<li><a href="/videos">Product Videos</a></li><li><a href="/#enquiry">Send Enquiry</a></li><li><a href="/#contact">Contact Us</a></li>' +
  (cat ? '<li><a href="' + esc(cat) + '" download target="_blank" rel="noopener">⬇ Download</a></li>' : '') + '</ul>' +
  '<div style="display:flex;gap:8px;align-items:center"><button id="tg" aria-label="Theme">◐</button><button id="mb" aria-label="Menu">☰</button></div></nav></div></header>';
}
function footerHTML(S) {
  const soc = ['facebook', 'instagram', 'linkedin', 'youtube'].filter(k => S(k)).map(k => '<a href="' + esc(S(k)) + '" class="s-' + k + '" target="_blank" rel="noopener" aria-label="' + k + '" title="' + k + '"><i class="fa-brands fa-' + k + '" aria-hidden="true"></i></a>').join('');
  const ph = String(S('whatsapp')).replace(/\D/g, '');
  return (ph ? '<a class="wa" href="https://wa.me/' + ph + '" target="_blank" rel="noopener" aria-label="WhatsApp">✆</a>' : '') +
  '<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">' +
  '<footer><div class="wrap">' + esc(S('footer')) + '<div class="soc">' + soc + '</div></div></footer>';
}
function wireChrome() {
  document.getElementById('tg').onclick = () => { const r = document.documentElement, d = r.dataset.theme ? r.dataset.theme === 'dark' : matchMedia('(prefers-color-scheme:dark)').matches; r.dataset.theme = d ? 'light' : 'dark'; };
  const mn = document.getElementById('mn'); document.getElementById('mb').onclick = () => mn.classList.toggle('open');
  mn.querySelectorAll('a').forEach(a => a.addEventListener('click', () => mn.classList.remove('open')));
  addEventListener('scroll', () => { const h = document.documentElement; document.getElementById('pg').style.width = (h.scrollTop / (h.scrollHeight - h.clientHeight) * 100) + '%'; });
}
function applyTheme(S) {
  document.querySelector('meta[name=theme-color]').content = S('color_ac');
  document.getElementById('dyn').textContent = ':root{--ac:' + S('color_ac') + ';--ch:' + S('color_ch') + '}' + S('custom_css');
  if (S('head_code')) { const t = document.createElement('div'); t.innerHTML = S('head_code');
    t.querySelectorAll('script').forEach(o => { const n = document.createElement('script'); [...o.attributes].forEach(a => n.setAttribute(a.name, a.value)); n.text = o.text; document.head.appendChild(n); }); }
}

function enquiryPopup(S) {
  const num = String(S('enquiry_wa')).replace(/\D/g, ''); if (!num) return;
  const m = document.createElement('div'); m.className = 'eqm';
  m.innerHTML = '<div class="eqc" role="dialog" aria-modal="true" aria-label="Enquiry"><button class="eqx" type="button" aria-label="Close">×</button><h3>Send Enquiry on WhatsApp</h3><p>Fill your details – WhatsApp will open with your enquiry ready to send.</p>' +
    '<form><input name="n" placeholder="Your name" required maxlength="100"><input name="c" placeholder="Company / Country" maxlength="100"><input name="p" type="tel" placeholder="Phone / WhatsApp (with country code)" required maxlength="30"><input name="e" type="email" placeholder="Email (optional)" maxlength="100"><input name="pr" placeholder="Product (optional)" maxlength="150"><textarea name="m" rows="3" placeholder="Your requirement" maxlength="1000"></textarea><button class="btn" type="submit">Send on WhatsApp ✆</button></form></div>';
  document.body.appendChild(m);
  const b = document.createElement('button'); b.className = 'eqb'; b.type = 'button'; b.textContent = '✎ Enquiry'; document.body.appendChild(b);
  const f = m.querySelector('form'), close = () => m.classList.remove('on');
  const open = prod => { if (prod) f.pr.value = prod; m.classList.add('on'); try { sessionStorage.setItem('eqs', '1'); } catch (e) {} setTimeout(() => f.n.focus(), 60); };
  b.onclick = () => open(); m.querySelector('.eqx').onclick = close;
  m.onclick = e => { if (e.target === m) close(); }; addEventListener('keydown', e => { if (e.key === 'Escape') close(); });
  document.addEventListener('click', e => { const a = e.target.closest('a'); if (!a) return; const h = a.getAttribute('href') || '';
    if (/#enquiry$/.test(h)) { e.preventDefault(); open(new URL(h, location.href).searchParams.get('p') || ''); } });
  f.onsubmit = e => { e.preventDefault(); const d = Object.fromEntries(new FormData(f));
    const msg = ['*New Enquiry – ' + S('company') + '*', 'Name: ' + d.n, 'Company/Country: ' + (d.c || '-'), 'Phone: ' + d.p, 'Email: ' + (d.e || '-'), 'Product: ' + (d.pr || '-'), 'Requirement: ' + (d.m || '-'), 'Page: ' + location.href].join('\n');
    const url = 'https://wa.me/' + num + '?text=' + encodeURIComponent(msg);
    const save = Promise.resolve(sb && sb.from('enquiries').insert({ name: d.n, company: d.c, phone: d.p, email: d.e, msg: (d.pr ? '[' + d.pr + '] ' : '') + d.m })).catch(() => {});
    const w = window.open(url, '_blank'); if (!w) save.then(() => { location.href = url; });
    f.reset(); close(); };
  const delay = +S('popup_delay') || 0; let seen = false; try { seen = !!sessionStorage.getItem('eqs'); } catch (e) {}
  if (delay > 0 && !seen) setTimeout(() => { if (!m.classList.contains('on')) open(); }, delay * 1000);
}
