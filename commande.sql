USE covoit2025;
CREATE TABLE CovoItUser (
    id INT(11) PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(30) NOT NULL,
    prenom VARCHAR(25) NOT NULL,
    tel CHAR(10) NOT NULL,
    mail VARCHAR(50) NOT NULL,
    mdp VARCHAR(64) NOT NULL
);

CREATE TABLE OfficeCovoit (
    id INT(11) PRIMARY KEY AUTO_INCREMENT,
    jour ENUM('lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi') NOT NULL,
    heure TIME NOT NULL,
    date DATE NOT NULL,
    lieu VARCHAR(40) NOT NULL,
    chauffeur INT(11) NOT NULL,
    FOREIGN KEY (chauffeur) REFERENCES CovoItUser(id) ) ;

    INSERT INTO CovoItUser (nom, prenom, tel, mail, mdp) VALUES
('Dupont', 'Jean', '0612345678', 'jean.dupont@email.com', SHA2('Password123!', 256)),
('Martin', 'Marie', '0623456789', 'marie.martin@email.com', SHA2('SecurePass456', 256)),
('Bernard', 'Pierre', '0634567890', 'pierre.bernard@email.com', SHA2('MyPass789!', 256)),
('Dubois', 'Sophie', '0645678901', 'sophie.dubois@email.com', SHA2('SophiePass2024', 256)),
('Moreau', 'Luc', '0656789012', 'luc.moreau@email.com', SHA2('LucPassword!', 256));

INSERT INTO OfficeCovoit (jour, heure, date, lieu, chauffeur) VALUES
('lundi', '08:30:00', '2024-01-15', 'Paris Gare de Lyon', 1),
('mardi', '09:00:00', '2024-01-16', 'Paris Opéra', 2),
('mercredi', '08:45:00', '2024-01-17', 'Paris Châtelet', 3),
('jeudi', '08:15:00', '2024-01-18', 'Paris Montparnasse', 4),
('vendredi', '09:30:00', '2024-01-19', 'Paris République', 5),
('lundi', '08:00:00', '2024-01-22', 'Paris Bastille', 1),
('mardi', '08:45:00', '2024-01-23', 'Paris Nation', 2);