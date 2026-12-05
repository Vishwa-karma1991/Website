-- Aakhri SQL. Order: supabase.sql -> update-products.sql -> aa file (final-products.sql).
-- Aa file RUN karya PACHHI j site "images" folder na photos vaparse. Pehla images folder GitHub ma upload karo.

-- 1) Product na naam juni site na menu mujab
update products set title='VR-Capsule Type Box Rotomoulding Machine' where title='VR Capsule Type Box Rotomoulding Machine';
update products set title='VREX Extruder Machine for Colouring & Compounding' where title='VREX Extruder Machine';

-- 2) Juni site ni homepage ni short lines
update products set short='We are leading manufacturer & exporter of Article Products.' where title='Article Products';
update products set short='We are leading manufacturer & exporter of S.S. CVT Vertical Mould.' where title='S.S. CVT Vertical Mould';
update products set short='We are leading manufacturer & exporter of Article Moulds.' where title='Article Moulds';
update products set short='Machine capacity: up to 5000 litre.' where title='VR-Capsule Type Box Rotomoulding Machine';
update products set short='Low capital investment; best for startup project.' where title='Roto 1 Single Arm Biaxial Machine';

-- 3) Photos: tamari potani site na /images folder mathi
update products set image='/images/article-products.jpg' where title='Article Products';
update products set image='/images/S-S-CVT-Vertical-Mould.jpg' where title='S.S. CVT Vertical Mould';
update products set image='/images/article-moulds.jpg' where title='Article Moulds';
update products set image='/images/vr-capsule-type-box-rotomoulding-machine.jpg' where title='VR-Capsule Type Box Rotomoulding Machine';
update products set image='/images/rnr-open-flame-rock-n-roll-machin.jpg' where title='RNR Open Flame Rock N Roll Machine';
update products set image='/images/roto-1-single-arm-bi-axial-machine.jpg' where title='Roto 1 Single Arm Biaxial Machine';
update products set image='/images/roto-4-four-arm-bi-axial-machine.jpg' where title='Roto 4 Four Arm Biaxial Machine';
update products set image='/images/vrd-plastics-scrap-grinder.jpg' where title='VRD Plastics Scrap Grinder';
update products set image='/images/vmx-high-speed-compounding-mixer.jpg' where title='VMX High Speed Compounding Mixer';
update products set image='/images/vrex-extruder-machine-for-colouring-and-compounding.jpg' where title like 'VREX Extruder Machine%';
update products set image='/images/vepv-advance-pulverizer-machine.jpg' where title='VEPV Advance Pulverizer Machine';

-- 4) About photo
insert into settings(key,value) values ('about_img','/images/team.jpg')
on conflict (key) do update set value=excluded.value;
