-- Supabase > SQL Editor ma RUN karo (supabase.sql pachhi). Photos + puri details bhari dese.
alter table products add column if not exists application text default '';

update products set image='https://www.vishwakarmarotoplast.com/images/article-products.jpg' where title='Article Products';
update products set image='https://www.vishwakarmarotoplast.com/images/S-S-CVT-Vertical-Mould.jpg' where title='S.S. CVT Vertical Mould';
update products set image='https://www.vishwakarmarotoplast.com/images/article-moulds.jpg' where title='Article Moulds';
update products set image='https://www.vishwakarmarotoplast.com/images/vr-capsule-type-box-rotomoulding-machine.jpg' where title='VR Capsule Type Box Rotomoulding Machine';
update products set image='https://www.vishwakarmarotoplast.com/images/rnr-open-flame-rock-n-roll-machin.jpg' where title='RNR Open Flame Rock N Roll Machine';
update products set image='https://www.vishwakarmarotoplast.com/images/roto-1-single-arm-bi-axial-machine.jpg' where title='Roto 1 Single Arm Biaxial Machine';
update products set image='https://www.vishwakarmarotoplast.com/images/roto-4-four-arm-bi-axial-machine.jpg' where title='Roto 4 Four Arm Biaxial Machine';
update products set image='https://www.vishwakarmarotoplast.com/images/vrd-plastics-scrap-grinder.jpg' where title='VRD Plastics Scrap Grinder';
update products set image='https://www.vishwakarmarotoplast.com/images/vmx-high-speed-compounding-mixer.jpg' where title='VMX High Speed Compounding Mixer';
update products set image='https://www.vishwakarmarotoplast.com/images/vrex-extruder-machine-for-colouring-and-compounding.jpg' where title='VREX Extruder Machine';
update products set image='https://www.vishwakarmarotoplast.com/images/vepv-advance-pulverizer-machine.jpg' where title='VEPV Advance Pulverizer Machine';

update products set title='VREX Extruder Machine for Colouring & Compounding' where title='VREX Extruder Machine';
update products set short='Info about S.S. CVT Vertical Mould – we are leading manufacturer & exporter of S.S. CVT Vertical Mould.' where title='S.S. CVT Vertical Mould' and short like 'Leading manufacturer%';

update products set short='LPLC controlled operation (optional).',
features=$$LPLC controlled operation (optional). Rocking with hydraulic system for low power and smooth operation
Old, proven, simple concept of operation
Total process visual, easy operation, higher production, most economical concept
Most recommended, suitable machine for low cost production especially big, hollow and cylindrical products
Most economical machine to produce 3000 to 40,000 Ltrs tanks
Faster payback period especially in bigger size tanks / products
Electrical panel with all digital meters / displays, all features and interlocking
Special roto articles like septic tanks, boats or any long and cylindrical shaped can be produced in RNR
Most preferred machine as START UP project due to low cost and low investment$$,
application=$$For large size tanks like 3000 to 40,000 Ltrs / 10,000 USG and large size simple and cylindrical roto articles
START UP project due to low cost$$ where title='RNR Open Flame Rock N Roll Machine';

update products set specs='', application=$$Large tanks of 3000 to 40,000 L / 10,000 USG and large simple, cylindrical roto articles
Startup projects$$ where title='Roto 1 Single Arm Biaxial Machine';

update products set features=$$Robust & heavy steel construction body
Operation at less vibration
Long lasting & maintenance free operation
Higher output at low power consumption
Easy removal of screen for cleaning
Wide range of models for better selection
Rotary knives designed with scissors cut action and effective cutting angle to ensure effective grinding
Grinding knives are made from special alloy steel and hardened for longer life with easy adjustment facility
Side feeding attachment for pipes and material loading can be offered as optional
Grinding screen, top opening, feeding attachment are designed for easy opening, maintenance and change
Special designed rotor type grinder suitable for grinding of variety of materials including injection molded, blow molded, rotational molded articles, pipes, etc.$$,
application=$$Specially designed for grinding clean waste of the following products
Blow molded articles like bottles, jerry cans, drums, jars, etc.
Injection molded hollow articles like buckets, baskets, cabinets, etc.
Rotational molded articles, scrap of plastic tanks
Pipes from pipe dia 20 mm to 200 mm OD$$ where title='VRD Plastics Scrap Grinder';

update products set features=$$High speed compounding mixer is suitable for homogenized and uniform mixing of polymers with other ingredients to prepare a good quality ready formulation which is used for further process
Robust construction, compact & convenient design
Mixing vessel outer jacket is made from 5 mm thick mild steel plate & inner from 2 mm thick S.S. plate
Temperature sensor & indicator for precise measuring of material temperature
Faster mixing with excellent homogenization
Powder coated electrical panel with dust proof construction equipped with ammeter, voltmeter, and temperature indicator with thermocouple, starter & other necessary electrical equipments
All switch gears & inputs of reputed & reliable make$$ where title='VMX High Speed Compounding Mixer';

update products set features=$$Screw and barrel made from special alloy steel and duly nitride hardened
Pelletiser blades made from special material
Helical main gear box with inbuilt thrust bearing housing provided
PLC controlled panel & touch screen (optional)
Heating zones are fully protected and enclosed with covers to prevent heat losses
Cold start protection system for the safety of screw, gear box and bearing housing
Special design screw and barrel to get best quality and homogeneous melt quality
Auto hopper loader for auto granules feeding in hopper (optional on request)$$,
application=$$Optional features: water chiller / cooling tower, auto hopper loader, PLC controls and air knife can be supplied upon customer request$$ where title like 'VREX Extruder Machine%';

update products set features=$$Fine pulverizing system suitable for pulverizing scrap of PVC pipes into fine powder
Complete robust & very sturdy structure for sound & vibration free operation
Electromagnetic vibrating feeder for uniform & controlled feeding of material
Main grinding disc of special hardened material & gas nitrided for longer life
Effective water cooling system for main mill body, grinding disc & bearing housing
Temperature monitoring of disc mill & thereby ease of control on feed rate
Vibratory screen for effective separation of coarse & fine particles of pulverized materials
Air lock valve assembly with cyclone hopper for effective separation of air & pulverized material
High speed blower with motor for efficient suction of ground material & to convey up to the cyclone system
Electrical panel with dust proof construction equipped with reputed make electrical switch gears & with all necessary controls
All components & bought out parts are of reputed & reliable make
Complete machine with superior grade paint with five stage process$$ where title='VEPV Advance Pulverizer Machine';
