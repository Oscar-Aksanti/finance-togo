-- Création de la table clients

CREATE TABLE clients (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom TEXT NOT NULL,
    pays TEXT,
    date_creation DATE
);

-- Création de la Table produits

CREATE TABLE produits (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom TEXT NOT NULL,
    prix NUMERIC(10,2) NOT NULL
);

-- Création de la table Ventes
CREATE TABLE ventes (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
    produit_id INT NOT NULL REFERENCES produits(id) ON DELETE CASCADE,
    quantite INT CHECK (quantite > 0),
    date_vente DATE NOT NULL
);

-- Insertion de quelques clients

INSERT INTO clients (nom, pays, date_creation) VALUES
('Aminata', 'Sénégal', '2025-01-10'),
('Jean', 'France', '2025-02-01'),
('Fatou', 'Cameroun', '2025-01-15'),
('Luc', 'Belgique', '2025-02-05');

-- Insertion de quelques produits

INSERT INTO produits (nom, prix) VALUES
('Ordinateur Portable', 1200),
('Casque Audio', 80),
('Souris USB', 30),
('Clé USB 32GB', 15);

-- Insertion de quelques ventes

INSERT INTO ventes (client_id, produit_id, quantite, date_vente) VALUES
(1, 1, 1, '2025-02-10'),    1200 x 1
(1, 2, 2, '2025-02-10'),     80 x
(2, 3, 1, '2025-02-11'),     30
(3, 2, 1, '2025-02-12'),     80
(4, 4, 3, '2025-02-12');     15.  1405



--  QUELQUES QUESTIONS AUXQUELLES REPONDRE

-- 1. Lister tous les produits 

SELECT * FROM produits

-- 2. Quels sont les produits premium (>100$)

Select * from produits where prix > 100;

-- 3. Combien avons-nous vendu au total?

SELECT SUM(v.quantite * p.prix) AS total_ventes
FROM ventes v
JOIN produits p ON v.produit_id = p.id;

-- 4. Quel pays génèrent plus de ventes?

SELECT c.pays, sum(v.quantite * p.prix) AS volume
FROM ventes v
JOIN clients c  ON v.client_id = c.id
JOIN produits p ON v.produit_id = p.id
GROUP BY c.pays
LIMIT 1;
 
 

-- 5. Le client Aminata a réalisé combien de ventes?

SELECT c.nom, count(v.client_id) as "nombre de ventes"
FROM clients c 
JOIN ventes v ON c.id = v.client_id
WHERE c.nom = 'Aminata'
GROUP BY c.nom;

