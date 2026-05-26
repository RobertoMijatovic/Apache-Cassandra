-- KORAK 1 — PROVJERA OKRUŽENJA

SELECT now() FROM system.local;


-- KORAK 2 — KEYSPACE I TABLICE

CREATE KEYSPACE IF NOT EXISTS vjezba
WITH replication = {
  'class': 'SimpleStrategy',
  'replication_factor': 1
};

USE vjezba;


CREATE TABLE narudzbe (
  korisnik_id UUID,
  created_at TIMESTAMP,
  narudzba_id UUID,
  ukupno DECIMAL,
  status TEXT,
  grad TEXT,
  PRIMARY KEY (korisnik_id, created_at)
) WITH CLUSTERING ORDER BY (created_at DESC);


CREATE TABLE proizvodi (
  id UUID PRIMARY KEY,
  naziv TEXT,
  cijena DECIMAL,
  kategorija TEXT,
  dostupnost BOOLEAN
);


CREATE TABLE recenzije (
  proizvod_id UUID,
  korisnik_id UUID,
  ocjena INT,
  komentar TEXT,
  created_at TIMESTAMP,
  PRIMARY KEY (proizvod_id, korisnik_id)
);


CREATE TABLE pregledi_proizvoda (
  korisnik_id UUID,
  vrijeme_pregleda TIMESTAMP,
  proizvod_id UUID,
  uredjaj TEXT,
  PRIMARY KEY (korisnik_id, vrijeme_pregleda)
) WITH CLUSTERING ORDER BY (vrijeme_pregleda DESC);


DESCRIBE TABLES;

DESCRIBE TABLE narudzbe;


-- KORAK 3 — INSERT PODATAKA

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Laptop Pro 15', 1299.99, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Bežične slušalice', 149.99, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Ergonomska stolica', 349.00, 'namjestaj', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Mehanička tipkovnica', 89.99, 'elektronika', false);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Monitor 27"', 499.00, 'elektronika', true);

INSERT INTO proizvodi (id, naziv, cijena, kategorija, dostupnost)
VALUES (uuid(), 'Radni stol', 279.00, 'namjestaj', true);


SELECT * FROM proizvodi;


INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  11111111-1111-1111-1111-111111111111,
  toTimestamp(now()),
  uuid(),
  1449.98,
  'isporuceno',
  'Zagreb'
);

INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  11111111-1111-1111-1111-111111111111,
  toTimestamp(now()),
  uuid(),
  349.00,
  'u_obradi',
  'Zagreb'
);

INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  11111111-1111-1111-1111-111111111111,
  toTimestamp(now()),
  uuid(),
  89.99,
  'isporuceno',
  'Zagreb'
);


INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  22222222-2222-2222-2222-222222222222,
  toTimestamp(now()),
  uuid(),
  499.00,
  'isporuceno',
  'Split'
);

INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  22222222-2222-2222-2222-222222222222,
  toTimestamp(now()),
  uuid(),
  279.00,
  'otkazano',
  'Split'
);


INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  33333333-3333-3333-3333-333333333333,
  toTimestamp(now()),
  uuid(),
  599.00,
  'u_obradi',
  'Mostar'
);

INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  33333333-3333-3333-3333-333333333333,
  toTimestamp(now()),
  uuid(),
  199.00,
  'isporuceno',
  'Sarajevo'
);

INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  33333333-3333-3333-3333-333333333333,
  toTimestamp(now()),
  uuid(),
  999.00,
  'u_obradi',
  'Tuzla'
);



INSERT INTO recenzije (
  proizvod_id,
  korisnik_id,
  ocjena,
  komentar,
  created_at
)
VALUES (
  38042cc4-12d2-4f10-93c5-5e4f42d9faab,
  11111111-1111-1111-1111-111111111111,
  5,
  'Odličan laptop, brz i tih.',
  toTimestamp(now())
);



INSERT INTO recenzije (
  proizvod_id,
  korisnik_id,
  ocjena,
  komentar,
  created_at
)
VALUES (
  22711160-dd67-44bd-b79f-381d45e01e2e,
  22222222-2222-2222-2222-222222222222,
  4,
  'Dobra kupnja, baterija mogla bolja.',
  toTimestamp(now())
);



INSERT INTO recenzije (
  proizvod_id,
  korisnik_id,
  ocjena,
  komentar,
  created_at
)
VALUES (
  fae23982-bd37-4173-8498-c1eb0eee944a,
  11111111-1111-1111-1111-111111111111,
  5,
  'Spasila mi je leđa!',
  toTimestamp(now())
);


SELECT * FROM proizvodi;

SELECT * FROM narudzbe;

SELECT COUNT(*) FROM narudzbe;



INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  11111111-1111-1111-1111-111111111111,
  '2026-05-26 11:30:00.441000+0000',
  uuid(),
  9999.99,
  'isporuceno',
  'Zagreb'
);


-- KORAK 4 — SELECT UPITI

SELECT korisnik_id, created_at, ukupno, status
FROM narudzbe
WHERE korisnik_id = 11111111-1111-1111-1111-111111111111;


SELECT *
FROM narudzbe
WHERE korisnik_id = 11111111-1111-1111-1111-111111111111
AND created_at >= '2024-01-01 00:00:00+0000';


SELECT *
FROM narudzbe
WHERE korisnik_id = 11111111-1111-1111-1111-111111111111
LIMIT 2;


SELECT naziv, cijena, kategorija, dostupnost
FROM proizvodi;


SELECT naziv, cijena
FROM proizvodi
WHERE kategorija = 'elektronika'
ALLOW FILTERING;


SELECT naziv, cijena
FROM proizvodi
WHERE dostupnost = true
ALLOW FILTERING;


INSERT INTO narudzbe (
  korisnik_id,
  created_at,
  narudzba_id,
  ukupno,
  status,
  grad
)
VALUES (
  44444444-4444-4444-4444-444444444444,
  toTimestamp(now()),
  uuid(),
  9.99,
  'test',
  'Mostar'
)
USING TTL 30;


SELECT TTL(status), TTL(ukupno), status, grad
FROM narudzbe
WHERE korisnik_id = 44444444-4444-4444-4444-444444444444;


-- KORAK 5 — UPDATE I DELETE


UPDATE narudzbe
SET status = 'isporuceno'
WHERE korisnik_id = 33333333-3333-3333-3333-333333333333
AND created_at = '2026-05-26 11:36:11.838000+0000';


SELECT *
FROM narudzbe
WHERE korisnik_id = 33333333-3333-3333-3333-333333333333;



INSERT INTO proizvodi (
  id,
  naziv,
  cijena,
  kategorija,
  dostupnost
)
VALUES (
  a5a99d1f-75da-4b07-8ee5-4309c5d22fe6,
  'Novi proizvod',
  49.99,
  'ostalo',
  true
)
IF NOT EXISTS;



DELETE FROM narudzbe
WHERE korisnik_id = 33333333-3333-3333-3333-333333333333
AND created_at = '2026-05-26 11:36:10.567000+0000';


-- KORAK 6 — INDEX I AGREGACIJE

CREATE INDEX idx_dostupnost
ON proizvodi (dostupnost);


SELECT naziv, cijena
FROM proizvodi
WHERE dostupnost = true;


CREATE MATERIALIZED VIEW narudzbe_po_statusu AS
SELECT *
FROM narudzbe
WHERE status IS NOT NULL
AND korisnik_id IS NOT NULL
AND created_at IS NOT NULL
PRIMARY KEY (status, korisnik_id, created_at)
WITH CLUSTERING ORDER BY (korisnik_id ASC, created_at DESC);


SELECT *
FROM narudzbe_po_statusu
WHERE status = 'isporuceno';


SELECT SUM(ukupno)
FROM narudzbe
WHERE korisnik_id = 33333333-3333-3333-3333-333333333333;


SELECT AVG(ukupno)
FROM narudzbe
WHERE korisnik_id = 33333333-3333-3333-3333-333333333333;