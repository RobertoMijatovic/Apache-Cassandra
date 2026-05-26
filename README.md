# Apache Cassandra — Vježba

## Opis projekta

Ovaj repozitorij sadrži rješenje laboratorijske vježbe iz Apache Cassandre.  
Projekt demonstrira rad s distribuiranom wide-column bazom podataka koristeći Docker Compose i Cassandra Query Language (CQL).

U projektu su obrađeni:
- pokretanje Cassandra okruženja pomoću Dockera
- kreiranje keyspace-a i tablica
- INSERT, SELECT, UPDATE i DELETE upiti
- TTL (Time To Live)
- Lightweight Transactions (LWT)
- Secondary Index
- Materialized View
- agregacijski upiti
- završni zadatak za platformu online tečajeva


## Pokretanje projekta

### 1. Pokretanje Cassandra okruženja

U terminalu pozicionirati se u mapu projekta i pokrenuti:

docker compose up -d

Provjera statusa containera:

docker compose ps

Pregled logova:

docker compose logs cassandra -f

Pričekati poruku:


Starting listening for CQL clients



### 2. Spajanje na Cassandra cqlsh konzolu

Spajanje na cqlsh:

docker exec -it (ime containera ili ID) cqlsh


### 3. Pokretanje CQL upita

Svi upiti nalaze se u datoteci:

queries.cql

Upiti se mogu kopirati direktno u cqlsh konzolu ili izvršiti naredbom:

SOURCE 'queries.cql';

### Opis datoteka

- `docker-compose.yml`  
  Docker Compose konfiguracija za Apache Cassandru

- `queries.cql`  
  Svi CQL upiti iz vježbe i završnog zadatka

- `ODGOVORI.md`  
  Pisani odgovori na teorijska pitanja iz zadataka

- `screenshots/`  
  Screenshotovi izvršenih upita i rezultata iz cqlsh konzole


## Napomena

Materialized View funkcionalnost može biti onemogućena u službenom Cassandra Docker image-u te zahtijeva dodatnu konfiguraciju `cassandra.yaml` datoteke. U ovom radu Materialized View nije odrađen jer se mora pri kreiranju kontenjera odraditi konfiguracija i ne može naknadno, trebalo bi izbrisati kontenjer i odraditi sve od početka.