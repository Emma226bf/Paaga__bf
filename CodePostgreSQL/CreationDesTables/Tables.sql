" utilisateurs_social "
CREATE TABLE utilisateurs_social(
    id_us_com BIGINT  NOT NULL UNIQUE SERIAL PRIMARY KEY,
    nom_us VARCHAR(50) NOT NULL,
    prenom_us VARCHAR(255) NOT NULL,
    date_de_naissance DATE NOT NULL,
    date_inscripton DATE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    numero VARCHAR(12),
    email VARCHAR(100)
);

" utilisateurs_sante "
CREATE TABLE utilisateur_sante (
    id_us_sant BIGINT NOT NULL UNIQUE SERIAL PRIMARY KEY,
    group_sanguin VARCHAR(4),
    ant_medical VARCHAR(255),
    nom_besoin VARCHAR(100),
    num_besoin VARCHAR(12),
    date_debut_menstru DATE NOT NULL,
    date_fin_menstru DATE NOT NULL,
    dure_cycle INT NOT NULL

);

" anonymes"
CREATE TABLE anonymes (
    id_anonym BIGINT NOT NULL SERIAL PRIMARY KEY UNIQUE,
    pseudo_anonym VARCHAR NOT NULL 
);

"contenus "
CREATE TABLE contenus (

);
