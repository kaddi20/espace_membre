--Ajouter 4 formation
INSERT INTO formation (name)
VALUES
('Développement web'),
('Design graphique'),
('Data'),
('Cybersécurité');

--Ajouter 6 membres
INSERT INTO member (nom, prenom, email, password, formation_id) VALUES
('Martin', 'Léa', 'lea.martin@example.com', 'HASH', 1),
('Bernard', 'Hugo', 'hugo.bernard@example.com', 'HASH', 1),
('Laurent', 'Emma', 'emma.laurent@example.com', 'HASH', 2),
('Moreau', 'Lucas', 'lucas.moreau@example.com', 'HASH', 1),
('Petit', 'Chloé', 'chloe.petit@example.com', 'HASH', 3),
('Roux', 'Nathan', 'nathan.roux@example.com', 'HASH', 2);

--Ajouter 8 connexions
INSERT INTO connexion (member_id, date_connexion) VALUES
(1, '2026-12-21 09:05:00'),
(1, '2026-12-22 09:10:00'),
(1, '2026-12-24 14:30:00'),
(2, '2026-12-21 09:12:00'),
(2, '2026-12-23 10:00:00'),
(3, '2026-12-22 08:55:00'),
(5, '2026-12-23 16:20:00'),
(5, '2026-12-24 09:00:00');

--Afficher chaque membre avec le nom de sa formation, par ordre alphabetique du nom
SELECT  member.nom , member.prenom , formation.name
from member
inner join formation ON member.formation_id=formation.id
ORDER BY member.nom ASC;

--Le nombre de membres de chaque formation, meme celles qui n'en ont aucun
SELECT formation.name, COUNT(member.id) as nomber_formation
from formation 
LEFT JOIN member ON formation.id=member.formation_id
GROUP BY formation.id,formation.name;

--Les membres qui ne se sont jamais connectes
SELECT member.nom, member.prenom 
FROM member
LEFT JOIN connexion ON member.id=connexion.member_id
WHERE connexion.id IS NULL;

--La dernière connexion de chaque membre
SELECT member.nom, member.prenom,MAX(connexion.date_connexion) AS derniere_connexion
FROM member LEFT JOIN connexion ON member.id = connexion.member_id
GROUP BY  member.id,member.nom,member.prenom;

--Toutes les connexions avec le nom du membre et sa formation, de la plus recente a la plus anciene
SELECT connexion.date_connexion,member.nom,formation.name
FROM connexion INNER JOIN member ON connexion.member_id = member.id
INNER JOIN formation ON member.formation_id = formation.id
ORDER BY connexion.date_connexion DESC;