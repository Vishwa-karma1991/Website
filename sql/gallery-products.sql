-- Catalog mathi gallery photos + Roto 4 technical table + Schematic Diagram page.
-- Order: (supabase.sql -> update-products.sql -> final-products.sql ->) aa file. Pehla images/gallery folder GitHub ma upload karo.
alter table products add column if not exists gallery text default '';

update products set gallery='/images/gallery/article-products-1.jpg' where title='Article Products';
update products set gallery='/images/gallery/ss-cvt-vertical-mould-1.jpg' where title='S.S. CVT Vertical Mould';
update products set gallery='/images/gallery/article-moulds-1.jpg' where title='Article Moulds';
update products set gallery='/images/gallery/roto-1-1.jpg' || chr(10) || '/images/gallery/roto-1-2.jpg' where title='Roto 1 Single Arm Biaxial Machine';
update products set gallery='/images/gallery/roto-4-1.jpg' || chr(10) || '/images/gallery/roto-4-2.jpg' || chr(10) || '/images/gallery/roto-4-3.jpg' || chr(10) || '/images/gallery/schematic-diagram.jpg',
 specs=$$Machine Model | ROTO4-1000X2 | ROTO4-2000 | ROTO4-5000 | ROTO4-10000
No. of Arms (Nos) | 4 straight | 3 str. + 1 L | 3 str. + 1 L | 3 str. + 1 L
Max. Tank size (Ltr) | 1000x2 / 500x4 | 1000x2 / 2000x1 | 1500x2 / 5000x1 | 10,000x1
Fuel | Diesel / LPG | Diesel / LPG | Diesel / LPG | Diesel / LPG
Total load (hp) | 31 | 33 | 48 | 72
Dimensions l x b x h (Mtr) | 13 x 11 x 6 | 13.50 x 11 x 6 | 17 x 13 x 6 | 18 x 15 x 8$$
 where title='Roto 4 Four Arm Biaxial Machine';
update products set gallery='/images/gallery/vmx-mixer-1.jpg' || chr(10) || '/images/gallery/vmx-mixer-2.jpg' || chr(10) || '/images/gallery/vmx-mixer-3.jpg' where title='VMX High Speed Compounding Mixer';
update products set gallery='/images/gallery/vrex-extruder-1.jpg' || chr(10) || '/images/gallery/vrex-extruder-2.jpg' where title like 'VREX Extruder Machine%';

-- Schematic Diagram: alag product page (juni site na menu ma hatu)
update products set sort=sort+1 where sort>=7 and not exists (select 1 from products where title='Schematic Diagram');
insert into products(title,icon,short,image,sort)
select 'Schematic Diagram','📐','Schematic diagram and technical specification of ROTO 4 biaxial machines.','/images/gallery/schematic-diagram.jpg',7
where not exists (select 1 from products where title='Schematic Diagram');
