-- INSERT : ajouter un plat à un restaurant.

INSERT INTO plats(nom, categorie,  prix, temps_preparation, calories,  nombre_commandes, date_ajout, restaurant_id)
VALUES 
    ('poulet', 'Tajine', 48, 55, 3000, 3,CURRENT_DATE + INTERVAL '1 hour',
    (SELECT id FROM restaurants WHERE nom = 'Cora'));

-- #UPDATE : augmenter le nombre de commandes d'un plat de 1.

UPDATE plats
SET nombre_commandes = nombre_commandes - 1
WHERE nom = 'poulet';

-- # DELETE : retirer un plat de la carte.

DELETE FROM plats
WHERE id = 6;