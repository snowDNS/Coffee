# BADSNOW_QUERY — Raport de cercetare

**Ultima actualizare:** 15 decembrie 2026  
**Proiect:** BADSNOW_QUERY  
**Repository:** https://github.com/snowDNS/Coffee  
**Scop:** cercetare iOS în mediu autorizat și documentarea responsabilă a unor posibile probleme de securitate.

> **Starea concluziei:** până acum NU este demonstrat un jailbreak, un sandbox escape sau un lanț exploatabil Erosion × evenworse_query. Raportul separă rezultatele observate de ipotezele care mai trebuie validate.

## 1. Mediu și identificatori

- Dispozitiv raportat: iPhone 12.
- Sistem raportat: iOS 27.0.
- Aplicație de test: BADSNOW_QUERY.
- Bundle ID configurat în proiect: `com.snowdns.badsnowquery`.
- Deployment target: iOS 17.0.
- Referințe de cercetare: Erosion și `evenworse_query` / `worse_query`.

În timpul explorării au fost furnizate următoarele valori prezentate de interfață ca „Container Hashes”:

- `667462D3-8B0F-499C-97D6-CCC909F251B7`
- `7F68DC3F-C5E9-4787-9F66-FD137FE30668`

Aceste șiruri au fost observate/copiate din interfață. Nu s-a stabilit ce container reprezintă, cui aparține sau dacă oferă acces la date.

A fost menționat și App Group-ul:

`group.com.jbdotparty.Erosion.WQ.UZU7QGJNVY`

Prezența acestui identificator într-un mesaj de configurare nu demonstrează că aplicația instalată are entitlement-ul respectiv sau că accesul la grup este disponibil.

## 2. Investigația Erosion × evenworse_query

Direcția urmărită este verificarea unei posibile relații între Erosion și evenworse_query. În discuțiile de analiză au fost menționate/revizuite următoarele zone tehnice:

- `Erosion/Exploits/worse_query.m`
- `WorseQuerySwift.swift`
- operațiile din `OperationsView` (export, overwrite, move și delete);
- ContainerManager și referința la clasa 7;
- App Groups;
- `grantAccess(path:)`;
- symlink-uri;
- sandbox-extension tokens.

Acestea sunt suprafețe de analiză și piste de cercetare, nu vulnerabilități confirmate printr-un test end-to-end.

**Ce ar trebui demonstrat pentru a confirma un lanț:** o primă problemă trebuie să producă un rezultat observabil și reproductibil, iar acel rezultat trebuie să fie cauza directă a comportamentului celei de-a doua probleme. Faptul că două implementări folosesc concepte sau API-uri asemănătoare nu demonstrează că pot fi combinate.

## 3. Explorarea containerelor și App Groups

În explorarea manuală a interfeței de pe dispozitiv au fost verificate secțiuni precum Data Containers, Plugin Containers, App Groups, System, Daemon Containers și SystemGroup Containers.

Rezultatele raportate:
- nu a fost găsită aplicația Erosion în lista Data Containers;
- căutarea după `jbdotparty` nu a returnat rezultatul așteptat;
- App Group-ul `group.com.jbdotparty.Erosion.WQ.UZU7QGJNVY` nu a fost găsit în lista verificată;
- opțiunea „App Directory” menționată în pașii de explorare nu era disponibilă în interfața folosită.

**Interpretare:** aceste rezultate arată doar că identificatorul/containerul nu a fost găsit prin acea interfață și acea metodă. Nu demonstrează inexistența lui pe sistem și nici existența unei vulnerabilități.

## 4. Testul ZIP / marker

A fost pregătit un test ZIP/Zip Slip cu un marker. La extragerea arhivei, rezultatul observat a fost un fișier `normal.txt`; la deschidere, acesta conținea textul:

`Normal extraction test`

Acesta este un rezultat de extracție normală. Nu avem dovadă că arhiva a scris în afara directorului permis, că a modificat date ale altei aplicații sau că a obținut acces suplimentar.

Prin urmare, testul ZIP de până acum **nu confirmă Zip Slip exploatabil**.

## 5. Aplicația BADSNOW_QUERY și testul efectuat pe telefon

Aplicația de cercetare include un test benign limitat la directorul Documents propriu aplicației.

Jurnalul transmis după rularea pe iPhone 12 / iOS 27.0 a indicat:
1. sesiune deschisă;
2. dispozitiv și versiune iOS detectate;
3. folder de test creat în containerul propriu al aplicației;
4. marker scris în acel container;
5. marker citit înapoi și comparat cu valoarea scrisă;
6. dimensiune raportată: 29 bytes;
7. fișierele de test curățate;
8. rezultat: testul read/write în containerul propriu a trecut.

Jurnalul a precizat că nu a fost încercat niciun exploit, sandbox escape, reboot sau privilege escalation.

**Concluzie:** este confirmată funcționarea citirii/scrierii în sandbox-ul propriu al aplicației. Acest test nu demonstrează acces la containerul altei aplicații și nu confirmă un jailbreak.

## 6. Configurarea și compilarea iOS

Proiectul folosește XcodeGen și GitHub Actions pe macOS. Workflow-ul:
- generează proiectul Xcode;
- compilează target-ul iOS pentru `iphoneos`;
- împachetează aplicația ca IPA nesemnat;
- publică artifact-ul `BADSNOW_QUERY-unsigned-ipa`.

### Rezultatul build-ului curent

- Workflow: **iOS Build #14**
- Run ID: `49354124319`
- Commit: `4850fe2c757c57237a62a56b726a19b1ced98f82`
- Rezultat: **success**
- Pași reușiți: 8 din 8, inclusiv „Build unsigned iOS app”, „Package unsigned IPA” și „Upload build artifact”.
- Artifact: `BADSNOW_QUERY-unsigned-ipa`
- Mărime: 47,217 bytes
- SHA-256: `24fc1c9b2ab6759986e2208c01d9ba8735003d76934f0d03f08f9b5a18619ba8`
- Expiră: 29 decembrie 2026.

Link build: https://github.com/snowDNS/Coffee/actions/runs/49354124319

Acest rezultat confirmă că sursa din commit-ul indicat a fost compilată și împachetată de workflow. IPA-ul este **nesemnat**; build-ul reușit nu înseamnă că aplicația este semnată, instalată sau validată pe dispozitiv.

### Probleme anterioare de build

Au existat încercări care s-au oprit înainte de alocarea unui runner macOS, fără pași de compilare și fără loguri utile. O altă încercare a raportat erori Swift de interpolare de string. Codul a fost apoi corectat prin mutarea valorilor Bundle ID, versiune și build în variabile separate. Build-ul #14 a trecut ulterior complet.

## 7. Inspecția IPA-ului publicat anterior

A fost rulat separat workflow-ul de inspecție pentru un IPA existent publicat ca release asset `BADSNOW_QUERY.ipa` (tag `Test`).

Raportul acelei inspecții a indicat:
- calea aplicației: `Payload/BADSNOW_QUERY.app`;
- nu a fost găsit `embedded.mobileprovision`;
- verificarea codesign a indicat că obiectul nu era semnat;
- nu au putut fi citite entitlements semnate;
- arhitectura raportată: arm64;
- SHA-256 pentru acel IPA: `2888c46629abe708b8a19edb92e0fb693851d8b06e3dab7c14723c29b9596e19`.

Acesta este un rezultat despre IPA-ul vechi inspectat, nu despre un exploit. Nu trebuie confundat cu artifact-ul nou din build-ul #14.

## 8. Ce este confirmat și ce nu

### Confirmat prin rezultate observate

- Aplicația BADSNOW_QUERY poate crea, scrie, citi și șterge fișiere în propriul director Documents.
- Testul marker a fost citit înapoi cu valoarea așteptată.
- Testul ZIP prezentat a produs un fișier normal cu textul „Normal extraction test”.
- Workflow-ul GitHub Actions #14 a compilat și a împachetat cu succes un IPA nesemnat.
- IPA-ul vechi inspectat era nesemnat și nu conținea provisioning profile.

### Neconfirmat / încă ipotetic

- că Erosion și evenworse_query formează un lanț combinat;
- că identificatorii de container furnizați corespund unor containere accesibile;
- că App Group-ul menționat este disponibil aplicației instalate;
- că există acces în afara sandbox-ului propriu;
- că testul ZIP a produs o scriere în afara destinației permise;
- că există escaladare de privilegii sau un jailbreak pe iOS 27.0.

## 9. Pașii următori pentru documentare responsabilă

1. Păstrarea logurilor originale, a versiunii aplicației și a identificării exacte a dispozitivului/versiunii iOS.
2. Verificarea pe dispozitiv a artifact-ului nou, după semnarea lui prin fluxul legitim de instalare folosit de proprietarul dispozitivului.
3. Repetarea testelor numai într-un mediu de test autorizat și cu fișiere-marker neconfidențiale.
4. Pentru fiecare rezultat, consemnarea condițiilor inițiale, pașilor, rezultatului observat și a unei capturi/log original.
5. Nu se declară un lanț de vulnerabilități până când relația cauzală dintre componente nu este demonstrată și reproductibilă.

## 10. Rezumat executiv

Până la 15 decembrie 2026, proiectul BADSNOW_QUERY are o aplicație de cercetare care trece testul de citire/scriere în propriul sandbox și un build iOS nesemnat care compilează cu succes în GitHub Actions. Au fost investigate piste legate de Erosion, evenworse_query, containere, App Groups și extracția ZIP, dar dovezile disponibile nu confirmă încă un sandbox escape, acces la datele altei aplicații, escaladare de privilegii sau un jailbreak. Raportul trebuie actualizat numai pe baza unor rezultate noi, reproductibile și verificabile.
