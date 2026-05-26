# Zadatak 1

## Koji port Cassandra eksponira?
Cassandra eksponira port 9042.

## Čemu služi port 9042?
Port 9042 služi za CQL (Cassandra Query Language) komunikaciju između Cassandra baze i klijenata poput cqlsh konzole ili aplikacijskih drivera.

## Zašto Cassandra nema web browser sučelje kao Neo4j?
Cassandra je distribuirana baza podataka fokusirana na visoke performanse i rad kroz CQL klijente i aplikacijske drivere. Administracija i upiti se izvršavaju kroz terminalske alate i vanjske monitoring sustave umjesto kroz ugrađeno web sučelje.


# Zadatak 2

## Zašto je partition key kritičan u Cassandri?
Partition key određuje na kojem čvoru u klasteru će podaci biti spremljeni. Cassandra koristi hash partition key-a za distribuciju podataka između nodova, pa dobar izbor partition key-a direktno utječe na performanse i raspodjelu opterećenja.

## Što je hot partition problem?
Ako veliki broj zapisa koristi isti partition key, svi podaci završavaju na istoj particiji i istom čvoru. To može uzrokovati preopterećenje jednog noda, sporije izvršavanje upita i loše performanse cijelog Cassandra klastera.


# Zadatak 4

## Zašto je ALLOW FILTERING problematičan?
ALLOW FILTERING uzrokuje full table scan jer Cassandra mora pregledati velik broj particija i podataka koji nisu indeksirani. Kod velikih količina podataka to može ozbiljno usporiti klaster i povećati opterećenje svih čvorova.

## Razlika između partition key i clustering column
Partition key određuje gdje se podaci fizički spremaju u klasteru, dok clustering column određuje sortiranje podataka unutar jedne particije. U tablici narudzbe korisnik_id je partition key, a created_at clustering column koji omogućuje sortiranje narudžbi po datumu.


# Zadatak 5

## Što je tombstone?
Tombstone je marker kojim Cassandra označava obrisani podatak. Kada se izvrši DELETE, podatak se ne briše odmah nego Cassandra zapisuje tombstone kako bi svi čvorovi u klasteru znali da je zapis obrisan.

## Kada Compaction čisti tombstone?
Tombstone se fizički uklanja tijekom Compaction procesa nakon isteka gc_grace_seconds perioda. Compaction spaja SSTable datoteke i trajno uklanja obrisane podatke.


# Zadatak 6

## Secondary Index vs Materialized View
Secondary Index koristi se za jednostavno filtriranje po stupcima male kardinalnosti poput statusa ili dostupnosti proizvoda. Materialized View koristi se kada je potreban potpuno novi pristupni obrazac s drugačijim primary key-em, primjerice pretraga narudžbi po statusu ili gradu bez korištenja ALLOW FILTERING.

## Napomena za Materialized View
Materialized View nije bilo moguće omogućiti u lokalnom Docker Cassandra 5 okruženju jer je funkcionalnost po defaultu onemogućena u službenom Docker image-u bez dodatne konfiguracije cassandra.yaml datoteke. Da bi ga omogućio potrebno je izbrisati kontenjer i kreirati ga i odraditi sve od početka.


# Završni zadatak — Online tečajevi

## Zašto koristiti Cassandru umjesto PostgreSQL-a?
Cassandru bih koristio za platformu online tečajeva u situacijama kada sustav ima velik broj korisnika i vrlo visok write throughput, primjerice milijune događaja poput upisa, napretka studenata i pregleda lekcija. Cassandra je pogodna za globalno distribuirane sustave gdje podaci moraju biti dostupni u više data centara bez jedne točke kvara.

TTL funkcionalnost korisna je za automatsko isticanje trial pristupa tečajevima bez potrebe za dodatnim cron poslovima ili ručnim brisanjem podataka. Cassandra također omogućuje horizontalno skaliranje dodavanjem novih nodova bez značajnog downtime-a.

Za razliku od PostgreSQL-a, Cassandra nije fokusirana na kompleksne JOIN upite i relacijski model, nego na vrlo brzo pisanje i čitanje podataka po unaprijed definiranim pristupnim obrascima. PostgreSQL bi bio bolji izbor za sustave s mnogo relacija i kompleksnih transakcija, dok je Cassandra bolja za distribuirane sustave s ogromnim količinama podataka i velikim brojem simultanih korisnika.