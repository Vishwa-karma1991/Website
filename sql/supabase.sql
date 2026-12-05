-- Supabase > SQL Editor ma aakhu paste kari RUN karo
create table if not exists settings(key text primary key, value text);
create table if not exists products(
  id bigint generated always as identity primary key,
  title text not null, icon text default '🏭', short text default '',
  features text default '', specs text default '', image text default '',
  sort int default 0, active boolean default true);
create table if not exists enquiries(
  id bigint generated always as identity primary key,
  name text check (char_length(name)<=200), company text check (char_length(company)<=200),
  phone text check (char_length(phone)<=100), email text check (char_length(email)<=200),
  msg text check (char_length(msg)<=3000), created_at timestamptz default now(), seen boolean default false);

alter table settings enable row level security;
alter table products enable row level security;
alter table enquiries enable row level security;

create policy "public read settings" on settings for select using (true);
create policy "admin settings" on settings for all to authenticated using (true) with check (true);
create policy "public read products" on products for select using (active);
create policy "admin products" on products for all to authenticated using (true) with check (true);
create policy "anyone can send enquiry" on enquiries for insert to anon, authenticated with check (true);
create policy "admin enquiries" on enquiries for all to authenticated using (true) with check (true);

insert into storage.buckets(id,name,public) values('uploads','uploads',true) on conflict do nothing;
create policy "public read uploads" on storage.objects for select using (bucket_id='uploads');
create policy "admin write uploads" on storage.objects for all to authenticated using (bucket_id='uploads') with check (bucket_id='uploads');

insert into products(title,icon,short,features,specs,sort) values
('Article Products','🛢️','Leading manufacturer & exporter of rotomoulded article products.','','',0),
('S.S. CVT Vertical Mould','⚙️','Leading manufacturer & exporter of all types of S.S. CVT moulds.','','',1),
('Article Moulds','🧩','Leading manufacturer & exporter of article moulds.','','',2),
('VR Capsule Type Box Rotomoulding Machine','🔥','Machine capacity up to 5000 litres.',
$$Low gas consumption, 3 to 3.5 kg per round
Oven inside S.S. sheet and outside M.S. sheet with rib; two hydraulic cylinders for see-saw movement
In-house designed and manufactured hydraulic power pack
75 mm wall thickness; insulation of 25 mm seal wool and 50 mm rock wool
Heavy duty hinge and drive shaft pedestal; high temperature bearings for mould rotation
Hydraulic door opening
5° inclination on both sides with degree adjustment; user-friendly electrical control panel$$,
$$Machine capacity | Up to 5000 litre (300x4, 500x4, 750x2, 1000x2, 1500x1, 1200x1, 1500x1)
Production per 12 hour | 40 minutes required for 3-layer tank production. 500 L 4 tanks or 1000 L 2 tanks; 1500 L 1 tank or 2000 L 1 tank; 3000 L 1 tank or 5000 L 1 tank
Total cycle time | 30 min for double layer tank
Production per day | 36000 L of 3-layer tanks, 54 tanks (500 L 36 tanks & 1000 L 18 tanks)
Electrical load | 3 HP
Fuel consumption | LPG gas fired (3.5 kg per cycle)
Processing temperature | 210 °C – 250 °C
Manpower required | 2 semi-skilled + 1 operator
Pit size | Length 14 ft, width 11 ft, depth 7 ft$$,3),
('RNR Open Flame Rock N Roll Machine','🔄','PLC controlled operation (optional).','','',4),
('Roto 1 Single Arm Biaxial Machine','🏭','Low capital investment; best for startup projects.',
$$Low capital investment; best for startup projects
Minimum overheads due to less space & automatic operation
Low cost machine to produce best quality 2/3/4 layer tanks with minimum weights
Excellent quality multilayer tanks possible
Any type of rotomoulded product at low investment, faster ROI
Unskilled operator can run the machine
Less rejection rate; low power and fuel consumption
Most suitable machine to produce even bigger size tanks$$,
'Application | Large tanks of 3000 to 40,000 L / 10,000 USG and large simple, cylindrical roto articles; startup projects',5),
('Roto 4 Four Arm Biaxial Machine','🚀','Faster production with 3/4 arm design.',
$$Faster production due to 3/4 arms design
Produce all tank sizes/mix simultaneously
Microprocessor based PLC controlled operation (optional)
Uniquely designed oven chamber for efficient transfer into moulds and reduced cycle time
Special seal between doors and oven body to prevent heat loss
Facility to produce 3/4 layer and foam tanks, with controls for mould positioning
Smooth, silent operation with reduced wastage
Interchangeable arms; lowest operating cost and faster payback
All types of rotomoulding items on the same machine
Safety features, interlocking, audio and visual alarm systems$$,'',6),
('VRD Plastics Scrap Grinder','♻️','Plastics scrap grinding machine.','','',7),
('VMX High Speed Compounding Mixer','🌀','High speed compounding mixer.','','',8),
('VREX Extruder Machine','🎨','Extruder for colouring & compounding.','','',9),
('VEPV Advance Pulverizer Machine','💨','Advanced pulverizer machine.','','',10);

alter table products add column if not exists application text default '';
