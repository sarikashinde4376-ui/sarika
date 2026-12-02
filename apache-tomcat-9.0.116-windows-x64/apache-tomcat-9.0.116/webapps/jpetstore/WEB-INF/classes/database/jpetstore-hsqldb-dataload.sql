INSERT INTO sequence VALUES('ordernum', 1000);

INSERT INTO signon VALUES('j2ee','j2ee');
INSERT INTO signon VALUES('ACID','ACID');

INSERT INTO account VALUES('j2ee','yourname@yourdomain.com','ABC', 'XYX', 'OK', '901 San Antonio Road', 'MS UCUP02-206', 'Palo Alto', 'CA', '94303', 'USA',  '555-555-5555');
INSERT INTO account VALUES('ACID','acid@yourdomain.com','ABC', 'XYX', 'OK', '901 San Antonio Road', 'MS UCUP02-206', 'Palo Alto', 'CA', '94303', 'USA',  '555-555-5555');

INSERT INTO profile VALUES('j2ee','english','DOGS',1,1);
INSERT INTO profile VALUES('ACID','english','CATS',1,1);

INSERT INTO bannerdata VALUES ('FISH','<image src="../images/banner_fish.gif">');
INSERT INTO bannerdata VALUES ('CATS','<image src="../images/banner_cats.gif">');
INSERT INTO bannerdata VALUES ('DOGS','<image src="../images/banner_dogs.gif">');
INSERT INTO bannerdata VALUES ('REPTILES','<image src="../images/banner_reptiles.gif">');
INSERT INTO bannerdata VALUES ('BIRDS','<image src="../images/banner_birds.gif">');

INSERT INTO category VALUES ('FISH','Fish','<image src="../images/fish_icon.gif"><font size="5" color="blue"> Fish</font>');
INSERT INTO category VALUES ('DOGS','Dogs','<image src="../images/dogs_icon.gif"><font size="5" color="blue"> Dogs</font>');
INSERT INTO category VALUES ('REPTILES','Reptiles','<image src="../images/reptiles_icon.gif"><font size="5" color="blue"> Reptiles</font>');
INSERT INTO category VALUES ('CATS','Cats','<image src="../images/cats_icon.gif"><font size="5" color="blue"> Cats</font>');
INSERT INTO category VALUES ('BIRDS','Birds','<image src="../images/birds_icon.gif"><font size="5" color="blue"> Birds</font>');

-- India-specific Pet Data with realistic pricing and locations

-- Dogs with Indian context
INSERT INTO product VALUES ('K9-BD-01','DOGS','Labrador Retriever','<image src="../images/K9-BD-01.jpg">Friendly and loyal family companion, perfect for Indian homes');
INSERT INTO product VALUES ('K9-PO-02','DOGS','Golden Retriever','<image src="../images/K9-PO-02.jpg">Intelligent and gentle, great with children');
INSERT INTO product VALUES ('K9-DL-01','DOGS', 'German Shepherd','<image src="../images/K9-DL-01.jpg">Loyal guard dog and intelligent companion');
INSERT INTO product VALUES ('K9-RT-01','DOGS', 'Pug','<image src="../images/K9-RT-01.jpg">Lovable companion dog, perfect for apartments');
INSERT INTO product VALUES ('K9-RT-02','DOGS', 'Beagle','<image src="../images/K9-RT-02.jpg">Playful and curious, ideal for active families');
INSERT INTO product VALUES ('K9-CW-01','DOGS', 'Boxer','<image src="../images/K9-CW-01.jpg">Energetic and protective family guardian');

-- Cats
INSERT INTO product VALUES ('FL-DSH-01','CATS','Persian Cat','<image src="../images/FL-DSH-01.jpg">Elegant and calm, loves indoor comfort');
INSERT INTO product VALUES ('FL-DLH-02','CATS','Maine Coon','<image src="../images/FL-DLH-02.jpg">Gentle giant, great with families');

-- Birds
INSERT INTO product VALUES ('AV-CB-01','BIRDS','Cockatiel','<image src="../images/AV-CB-01.jpg">Melodious companion bird, easy to train');
INSERT INTO product VALUES ('AV-SB-02','BIRDS','Budgerigar','<image src="../images/AV-SB-02.jpg">Colorful and chatty, perfect for beginners');

-- Fish
INSERT INTO product VALUES ('FI-FW-01','FISH', 'Guppy','<image src="../images/banner_fish.gif">Colorful and easy to care for');
INSERT INTO product VALUES ('FI-FW-02','FISH', 'Betta Fish','<image src="../images/banner_fish.gif">Stunning colors, low maintenance');

-- Update supplier with Indian details
DELETE FROM supplier;
INSERT INTO supplier VALUES (1,'Pet Haven India','Verified','12 MG Road, Near Metro Station','Sector 15','Bangalore','KA','560001','+91-80-4567-8901');
INSERT INTO supplier VALUES (2,'Paws & Claws Mumbai','Verified','Linking Road, Bandra West','Near KFC','Mumbai','MH','400050','+91-22-2645-6789');
INSERT INTO supplier VALUES (3,'Delhi Pet Paradise','Verified','Nehru Place Metro Station','Shop 45','New Delhi','DL','110019','+91-11-4567-1234');

-- Dogs with realistic Indian data (attr1=size, attr2=breed, attr3=age, attr4=vaccination, attr5=location)
DELETE FROM item;
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-6','K9-BD-01',35000,25000,1,'P','Adult Male','Labrador Retriever','2 Years','Fully Vaccinated','Bangalore, KA');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-7','K9-BD-01',32000,22000,1,'P','Young Female','Labrador Retriever','8 Months','Vaccinated + Booster','Mumbai, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-8','K9-PO-02',45000,32000,2,'P','Adult Male','Golden Retriever','3 Years','All Vaccinations Done','Mumbai, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-9','K9-DL-01',28000,20000,3,'P','Puppy Male','German Shepherd','4 Months','Partially Vaccinated','New Delhi, DL');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-10','K9-DL-01',55000,40000,1,'P','Adult Female','German Shepherd','2.5 Years','Fully Vaccinated','Bangalore, KA');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-22','K9-RT-02',18000,12000,1,'P','Adult Male','Beagle','1.5 Years','Vaccinated','Pune, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-23','K9-RT-02',15000,10000,2,'P','Puppy Female','Beagle','3 Months','Vaccination in Progress','Hyderabad, TS');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-24','K9-RT-01',22000,15000,2,'P','Adult Male','Pug','2 Years','Fully Vaccinated','Chennai, TN');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-25','K9-RT-01',20000,13000,3,'P','Young Female','Pug','10 Months','Vaccinated + Dewormed','Kolkata, WB');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-26','K9-CW-01',38000,27000,1,'P','Adult Male','Boxer','2 Years','All Shots Updated','Bangalore, KA');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-27','K9-CW-01',35000,25000,2,'P','Young Female','Boxer','8 Months','Partially Vaccinated','Mumbai, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-28','K9-RT-01',42000,30000,3,'P','Adult Male','Golden Retriever','3 Years','Fully Vaccinated','New Delhi, DL');

-- Cats
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-14','FL-DSH-01',15000,10000,1,'P','Adult Male','Persian','2 Years','Vaccinated','Bangalore, KA');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-15','FL-DSH-01',18000,12000,2,'P','Kitten Female','Persian','4 Months','Vaccination Done','Mumbai, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-16','FL-DLH-02',25000,18000,1,'P','Adult Female','Maine Coon','2.5 Years','Fully Vaccinated','Chennai, TN');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-17','FL-DLH-02',28000,20000,2,'P','Adult Male','Maine Coon','3 Years','All Vaccinations','Hyderabad, TS');

-- Birds
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-18','AV-CB-01',2500,1500,1,'P','Adult Male','Cockatiel','1 Year','Vaccinated','Pune, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-19','AV-SB-02',800,400,2,'P','Young Male','Budgerigar','6 Months','Healthy','Mumbai, MH');

-- Fish
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-20','FI-FW-01',150,80,1,'P','Adult Male','Guppy','8 Months','Healthy','Bangalore, KA');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-21','FI-FW-01',200,100,2,'P','Adult Female','Guppy','6 Months','Healthy','Kolkata, WB');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-1','FI-FW-02',350,180,1,'P','Adult Male','Betta','1 Year','Healthy','Chennai, TN');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-2','FI-FW-02',400,200,2,'P','Adult Female','Betta','8 Months','Healthy','Hyderabad, TS');

-- Additional fish items
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-3','FI-FW-01',120,60,1,'P','Adult','Guppy Mix','4 Months','Healthy','Pune, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-4','FI-FW-02',280,140,2,'P','Young','Betta Halfmoon','5 Months','Healthy','Mumbai, MH');
INSERT INTO item (itemid, productid, listprice, unitcost, supplier, status, attr1, attr2, attr3, attr4, attr5) VALUES('EST-5','FI-FW-02',320,160,1,'P','Adult','Betta Crowntail','1 Year','Healthy','Bangalore, KA');

INSERT INTO inventory (itemid, qty ) VALUES ('EST-1',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-2',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-3',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-4',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-5',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-6',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-7',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-8',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-9',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-10',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-11',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-12',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-13',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-14',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-15',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-16',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-17',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-18',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-19',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-20',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-21',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-22',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-23',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-24',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-25',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-26',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-27',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-28',10000);

