
-- #Insérer au moins 5 restaurants : un fermé, un sans plat et au moins 3 types de cuisine.

INSERT INTO restaurants(nom, cuisines, pseudo_gerant, ouvert) 
VALUES 
       ('Barista', 'MAROCAINE', 'Barista_gerant', true),
       ('Cora', 'ITALIENNE', 'Cora_gerant', true),
       ('Mogala', 'STREETFOOD', 'Mogala_gerant', false),
       ('Termina', 'HEALTY', 'Termina_gerant', true),
       ('Candys', 'DESSERT', 'Candys_gerant', true);
       ('Sundys', 'DESSERT', 'Sundys_gerant', true);

-- # Insérer au moins 20 plats : 5 catégories minimum, prix variés et dates réparties sur plusieurs mois.

INSERT INTO plats(nom, categorie, prix, temps_preparation, date_ajout, restaurant_id)
VALUES
('Tajine poulet citron', 'Tajine', 75, 45, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Barista')),

('Couscous royal', 'Couscous', 90, 60, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Barista')),

('Pastilla poulet', 'Pastilla', 65, 50, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Barista')),

('Tajine viande pruneaux', 'Tajine', 85, 55, CURRENT_DATE + INTERVAL '3 months',
 (SELECT id FROM restaurants WHERE nom = 'Barista')),

('Pizza Margherita', 'Pizza', 60, 20, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Cora')),

('Pizza 4 fromages', 'Pizza', 80, 25, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Cora')),

('Salade Cesar', 'Salade', 45, 15, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Cora')),

('Pizza vegetarienne', 'Pizza', 70, 25, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Cora')),

('Burger Classic', 'Burger', 55, 15, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Mogala')),

('Burger Cheese', 'Burger', 65, 20, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Mogala')),

('Salade poulet', 'Salade', 40, 15, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Mogala')),

('Burger Double', 'Burger', 85, 25, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Mogala')),

('Salade fraicheur', 'Salade', 35, 10, CURRENT_DATE + INTERVAL '3 months',
 (SELECT id FROM restaurants WHERE nom = 'Termina')),

('Salade avocat', 'Salade', 50, 15, CURRENT_DATE + INTERVAL '3 months',
 (SELECT id FROM restaurants WHERE nom = 'Termina')),

('Couscous legumes', 'Couscous', 70, 50, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Termina')),

('Salade quinoa', 'Salade', 55, 20, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Termina')),

('Gateau chocolat', 'Dessert', 35, 30, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Candys')),

('Tiramisu', 'Dessert', 40, 20, CURRENT_DATE + INTERVAL '3 months',
 (SELECT id FROM restaurants WHERE nom = 'Candys')),

('Jus orange', 'Boisson', 20, 5, CURRENT_DATE + INTERVAL '1 month',
 (SELECT id FROM restaurants WHERE nom = 'Candys')),

('Cheesecake', 'Dessert', 45, 25, CURRENT_DATE + INTERVAL '2 months',
 (SELECT id FROM restaurants WHERE nom = 'Candys'));

