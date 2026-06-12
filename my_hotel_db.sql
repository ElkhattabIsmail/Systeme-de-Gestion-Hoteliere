
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


CREATE TABLE `chambre` (
  `id_chambre` int(11) NOT NULL,
  `prix_nuit` decimal(15,2) NOT NULL,
  `status` varchar(50) NOT NULL,
  `id_reservation` int(11) NOT NULL,
  `id_type_chambre` int(11) NOT NULL
) 



INSERT INTO `chambre` (`id_chambre`, `prix_nuit`, `status`, `id_reservation`, `id_type_chambre`) VALUES
(101, 300.00, 'Occupée', 1, 1),
(102, 400.00, 'Occupée', 2, 2),
(201, 600.00, 'Disponible', 3, 3);


CREATE TABLE `client` (
  `id_client` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `prenom` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `telephone` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `id_reservation` int(11) NOT NULL
) 


INSERT INTO `client` (`id_client`, `nom`, `prenom`, `address`, `telephone`, `email`, `id_reservation`) VALUES
(1, 'Benali', 'Ahmed', 'Casablanca', '0612345678', 'ahmed@gmail.com', 1),
(2, 'Alami', 'Sara', 'Rabat', '0623456789', 'sara@gmail.com', 2),
(3, 'Karimi', 'Youssef', 'Marrakech', '0634567890', 'youssef@gmail.com', 3);

CREATE TABLE `paiment` (
  `id_paiment` int(11) NOT NULL,
  `date_paiment` datetime NOT NULL,
  `montant_paiment` decimal(15,2) NOT NULL,
  `mode_paiment` decimal(15,2) NOT NULL
) 


INSERT INTO `paiment` (`id_paiment`, `date_paiment`, `montant_paiment`, `mode_paiment`) VALUES
(1, '2026-06-01 10:00:00', 1200.00, 1.00),
(2, '2026-06-02 14:30:00', 800.00, 2.00),
(3, '2026-06-03 09:15:00', 1500.00, 1.00);


CREATE TABLE `reservation` (
  `id_reservation` int(11) NOT NULL,
  `date_arrivee` datetime NOT NULL,
  `date_depart` datetime NOT NULL,
  `date_reservation` datetime NOT NULL,
  `status_reservation` varchar(50) NOT NULL,
  `motant_total` decimal(15,2) NOT NULL,
  `id_paiment` int(11) NOT NULL
) 


INSERT INTO `reservation` (`id_reservation`, `date_arrivee`, `date_depart`, `date_reservation`, `status_reservation`, `motant_total`, `id_paiment`) VALUES
(1, '2026-06-10 14:00:00', '2026-06-15 12:00:00', '2026-06-01 10:05:00', 'Confirmée', 1200.00, 1),
(2, '2026-06-12 14:00:00', '2026-06-16 12:00:00', '2026-06-02 14:35:00', 'Confirmée', 800.00, 2),
(3, '2026-06-20 14:00:00', '2026-06-25 12:00:00', '2026-06-03 09:20:00', 'En attente', 1500.00, 3);


CREATE TABLE `sejour` (
  `id_sejour` int(11) NOT NULL,
  `date_checkin` datetime NOT NULL,
  `date_checkout` datetime NOT NULL,
  `statut_sejour` varchar(50) NOT NULL,
  `id_reservation` int(11) NOT NULL
) 



INSERT INTO `sejour` (`id_sejour`, `date_checkin`, `date_checkout`, `statut_sejour`, `id_reservation`) VALUES
(1, '2026-06-10 14:00:00', '2026-06-15 12:00:00', 'Terminé', 1),
(2, '2026-06-12 14:00:00', '2026-06-16 12:00:00', 'En cours', 2),
(3, '2026-06-20 14:00:00', '2026-06-25 12:00:00', 'Prévu', 3);


CREATE TABLE `type_chambre` (
  `id_type_chambre` int(11) NOT NULL,
  `nom_type` varchar(50) NOT NULL,
  `description` varchar(100) NOT NULL,
  `capacite` int(11) NOT NULL
) 


INSERT INTO `type_chambre` (`id_type_chambre`, `nom_type`, `description`, `capacite`) VALUES
(1, 'Simple', 'Chambre simple pour une personne', 1),
(2, 'Double', 'Chambre double pour deux personnes', 2),
(3, 'Suite', 'Suite de luxe avec salon', 4);


ALTER TABLE `chambre`
  ADD PRIMARY KEY (`id_chambre`),
  ADD KEY `id_reservation` (`id_reservation`),
  ADD KEY `id_type_chambre` (`id_type_chambre`);


ALTER TABLE `client`
  ADD PRIMARY KEY (`id_client`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `id_reservation` (`id_reservation`);

ALTER TABLE `paiment`
  ADD PRIMARY KEY (`id_paiment`);

ALTER TABLE `reservation`
  ADD PRIMARY KEY (`id_reservation`),
  ADD KEY `id_paiment` (`id_paiment`);

ALTER TABLE `sejour`
  ADD PRIMARY KEY (`id_sejour`),
  ADD UNIQUE KEY `id_reservation` (`id_reservation`);

ALTER TABLE `type_chambre`
  ADD PRIMARY KEY (`id_type_chambre`);

ALTER TABLE `chambre`
  ADD CONSTRAINT `chambre_ibfk_1` FOREIGN KEY (`id_reservation`) REFERENCES `reservation` (`id_reservation`),
  ADD CONSTRAINT `chambre_ibfk_2` FOREIGN KEY (`id_type_chambre`) REFERENCES `type_chambre` (`id_type_chambre`);


ALTER TABLE `client`
  ADD CONSTRAINT `client_ibfk_1` FOREIGN KEY (`id_reservation`) REFERENCES `reservation` (`id_reservation`);


ALTER TABLE `reservation`
  ADD CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`id_paiment`) REFERENCES `paiment` (`id_paiment`);

ALTER TABLE `sejour`
  ADD CONSTRAINT `sejour_ibfk_1` FOREIGN KEY (`id_reservation`) REFERENCES `reservation` (`id_reservation`);
COMMIT;
