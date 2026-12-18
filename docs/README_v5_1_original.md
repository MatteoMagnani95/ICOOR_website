# ICOOR v5.1 — Visual refinement

Aggiornamento grafico della v5: card di ricerca selezionabili e animate, titoli non numerati, rimozione dei contatori pubblici, fondi scientifici differenziati e layout responsive. I numeri scientifici, i nomi ufficiali e i dati amministrativi restano invariati. Nessuna nuova migrazione SQL. Il file storico `supabase/08_portfolio.sql` contiene la correzione v5.0.1 già distribuita; non rieseguirlo se la migrazione è stata completata.

# ICOOR v5.0 — scientific website & research portfolio

## Aggiornamento dalla v4 (non reinstallare Supabase)

1. Salva un backup del repository e del database ICOOR. Crea un branch `redesign-v5` su GitHub e, se possibile, utilizza un database di staging per il collaudo. Il database reale non è stato modificato da questo pacchetto.
2. Verifica che la migrazione v4 `supabase/06_site_content.sql` sia già stata eseguita e che `/european-projects` esista. Esegui `supabase/08_portfolio.sql` sul database di collaudo: aggiunge due colonne JSONB, aggiorna testi di seed riconoscibili e integra il portfolio. Non ripetere gli SQL di schema o admin. Esegui `supabase/09_portfolio_check.sql` e controlla che i 42 progetti attesi siano presenti, i duplicati assenti e `exposed_drafts=0`. Il numero pubblicato può essere inferiore se esistono bozze: la migrazione ne conserva lo stato.
3. Estrai lo ZIP patch nella radice del branch (oppure usa il progetto completo). Conserva i file e i media personalizzati. Usa GitHub Desktop se l'upload da browser salta cartelle. Non committare file .env o credenziali. Il branch Vercel Preview deve avere le variabili Supabase già configurate per il database di collaudo. Facendo la migrazione sul database di produzione, anche la v4 pubblica può mostrare i nuovi contenuti: la preview da sola non isola i dati.
4. Esegui `npm install`, `npm run check`, `npm test`, `npm run build`. Su Vercel apri la preview del branch; non promuovere prima di collaudare. Imposta `NEXT_PUBLIC_SITE_URL` al dominio pubblico previsto per canonical e sitemap. Non cambiare DNS.
5. Prova `/`, `/european-projects`, `/zevup`, `/nous`, `/sensei`, `/5g-meta-2`, `/5gmeta`, `/admin`, `/transparency-in-administration`, `/api/health`, `/sitemap.xml`, `/robots.txt`. Testa filtri combinati, demo shortest path, vista smartphone e tastiera. Accedi con admin esistente; prova aggiornamento, bozza, pubblicazione, associazione logo dalla libreria e link media; verifica da utente anonimo che bozze e relativi allegati siano inaccessibili. Verifica inoltre notizie, pagine storiche e allegati.
6. Dopo backup e review, applica 08 e 09 al database reale e unisci il branch nel ramo di produzione. Il rollback del codice è tramite Vercel/GitHub; il rollback dei dati richiede il backup, non cancellare colonne o record alla cieca.

## Logo e asset

Il portfolio non carica loghi da server esterni: usa un file locale approvato o un'immagine caricata e associata nel CMS, altrimenti mostra un acronimo neutro. I file binari non sono stati scaricati nell'ambiente di preparazione. `scripts/portfolio-sources.json` raccoglie fonti e riferimenti ai kit; la matrice `verification.csv` distingue candidato da logo verificato.

Dopo avere verificato autorizzazioni e licenze:

```sh
python scripts/download_project_logos.py --authorized --download
# Controlla logo-review/<nome>/candidate.*; rinomina i loghi corretti in logo.png / logo.jpg ecc.
# Per kit ZIP e progetti senza asset diretto, inserisci manualmente il logo ufficiale nella stessa cartella.
python scripts/download_project_logos.py --authorized --install
```

Il secondo comando installa soltanto immagini esplicitamente selezionate, scrive `public/projects`, `public/assets`, `lib/local-assets.mjs` e il report. Per SVG, scarica e verifica sicurezza e contenuto manualmente; non incorporare SVG non revisionati. Alternativa: carica il logo direttamente nel CMS e selezionalo nel progetto. I riferimenti ai kit non sono una prova che i file siano stati acquisiti. Per fotografie, news e documentazione v4 restano i riferimenti e lo script legacy: non sono tutti archiviati localmente.

## Stato delle verifiche

- 42 schede di progetto nel dataset di migrazione (34 storiche, 8 aggiuntive; ZEV-UP aggiornato senza un secondo record). Database remoto non ispezionato.
- 27 test unitari locali superati; controllo import e file richiesti superato; 34 file JS/JSX analizzati sintatticamente senza errori.
- Build Next.js non completata: `npm install` fallisce con EAI_AGAIN su registry.npmjs.org. Non è stato svolto un test browser, TypeScript semantico, audit WCAG, test remoto Auth/RLS, esecuzione migrazione o deployment preview.
- Fonti ufficiali e dati verificati elencati nella matrice; contributi, date, budget, coordinatori, loghi e descrizioni integrali non tutti disponibili. Nessuna mappa di partner non verificati, nessun emblema o dicitura di finanziamento inventata. Layout, typography, performance e accessibilità da validare sul deployment reale.

---

# Documentazione precedente v4 (storico)
# ICOOR v4.0 — contenuti istituzionali e sito pubblico

## Aggiornamento del progetto v3 già funzionante

1. Fai una copia del database e del repository. Nel progetto ICOOR esistente, apri Supabase SQL Editor e verifica il file `supabase/06_site_content.sql`, poi eseguilo una sola volta. È una migrazione contenuti, non modifica schema, Auth, RLS o Storage. Inserisce i contenuti mancanti; aggiorna testi vuoti o identici ai seed originari, descrizioni vuote e navigazione ancora identica al seed. Conserva stati, allegati e modifiche ai testi già personalizzati. Non eseguire nuovamente `01_schema.sql` o `03_admin.sql`.
2. Carica i file della v4 nella radice di GitHub, mantenendo le cartelle. Non serve cambiare repository, Vercel o le variabili d'ambiente. In alternativa usa lo ZIP patch, che contiene solo i file modificati rispetto alla v3. Non eliminare le cartelle v3 funzionanti.
3. Verifica `/`, `/members-2`, `/european-projects`, `/keystone`, `/news-events`, `/transparency-in-administration`, `/admin` e `/api/health` (`release: 4.0.0`). Accedi al CMS e prova pubblicazione, allegati e navigazione.

## Contenuti e provenienza

Il file `scripts/content-sources.json` elenca le 93 schede e pagine e le fonti pubbliche. Include 34 schede progetti, 21 news, 23 categorie amministrative e 15 pagine istituzionali. Le descrizioni sono sintesi rielaborate in inglese del sito indicizzato; per le schede non completamente accessibili vengono indicati i collegamenti originali. I documenti individuati sono collegamenti esterni, non copie archiviate nel nuovo Storage. I numeri dei membri riflettono la pagina Members (9 università); la pagina About Us del sito originale riportava invece 8. Verificare eventuali aggiornamenti istituzionali e incarichi prima della pubblicazione definitiva.

Il sito mostra i riferimenti alle immagini originali e a immagini/logo reperiti presso fonti istituzionali (Politecnico di Milano, Politecnico di Torino, CORDIS, ALICE e OLGA). Il download dei file immagine non era accessibile dall'ambiente di preparazione. Il logo e le immagini usano quindi URL esterni con fallback visivo. Per rendere indipendente il sito dai server originali, dopo avere verificato i diritti di riutilizzo, esegui nella cartella del repository:

```sh
python scripts/download_assets.py --authorized
```

Il comando scarica le risorse recuperabili, scrive `public/assets`, aggiorna `lib/local-assets.mjs` e produce `scripts/assets-report.json`. Carica questi file su GitHub insieme. Per caricare altre immagini e documenti usa il CMS: scegli Foto e documenti, carica il file e collegalo al contenuto. I testi supportano semplici titoli `## Titolo`, elenchi `- voce`, link `[testo](URL)` e immagini `![descrizione](URL)`; HTML e script non sono eseguiti. I loghi non reperiti non sono inventati.

## Limiti da verificare prima della sostituzione del dominio

La v4 è una ricostruzione funzionale/editoriale, non una copia pixel-per-pixel di Colibri. Non è stato possibile acquisire l'intero HTML/CSS WordPress, tutti i loghi e tutti gli allegati, né verificare l'aspetto reale delle immagini recuperate. L'archivio documentale e gli articoli integrali necessitano della migrazione autorizzata dal WordPress originale. Non dismettere il sito originale fino a verifica completa dei documenti, link, contenuti, ruoli e visualizzazione. I test unitari passano (18/18); la build completa Next.js e la migrazione sul Supabase remoto non sono state eseguite in questo ambiente. Gli script di importazione precedenti sono opzionali e richiedono revisione: non eseguirli alla cieca dopo questa migrazione.

---

## Documentazione tecnica precedente (v3, per riferimento)

# ICOOR — sito pubblico e CMS · v3.0.0

Applicazione Next.js con Supabase Postgres, Authentication e Storage privato. Il repository non contiene credenziali né dipende dagli account Sesto Continente. Il layout pubblico iniziale è una ricostruzione, non una copia pixel-perfect: occorre migrare e validare il materiale WordPress originale con autorizzazione. Le 23 categorie di Amministrazione trasparente sono preconfigurate.

## Aggiornamento del progetto già pubblicato (v1/v2 → v3)

**Non ricreare il database Supabase.** Le tabelle, i dati, i ruoli, lo storage e le variabili Vercel sono compatibili e non cambiano. Non rieseguire `01_schema.sql` né `03_admin.sql` se già configurati.

1. Estrai lo ZIP. Fai un backup/commit del repository esistente. Rimuovi le cartelle obsolete `app/[[...slug]]`, `app/[...slug]`, `app/_components` e `app/api/media/[id]` se presenti. Non eliminare la directory `.git` locale.
2. Copia tutti i file estratti alla radice del repository collegato a Vercel. Tutte le directory del nuovo archivio hanno nomi semplici. Il solo file nascosto è `.gitignore`, necessario per escludere segreti e artefatti locali. Non caricare `.env.local` o segreti. Rivedi il diff prima di pubblicare.
3. Committa e invia su `main` (o sulla branch collegata). Vercel avvia la nuova build. `npm run build` verifica file e import, e segnala eventuali vecchie cartelle da eliminare.
4. Nei Build Logs devono figurare `/`, `/router`, `/admin`, `/api/health`, `/api/media` e Proxy. `proxy.js` riscrive internamente i percorsi pubblici e i download: gli indirizzi esterni restano invariati. Apri `/api/health`: `{"ok":true,"homepage":"ok","release":"3.0.0"}` indica che la homepage è leggibile tramite le credenziali pubbliche. `not_configured` = variabili assenti/non valide; `database_error` = query/connessione fallita; `not_found` = homepage non visibile. L'endpoint restituisce 503 in caso di errore.
5. Apri `/`, `/contact`, `/transparency-in-administration`, `/admin`; verifica accesso e lettura dei contenuti. Controlla la pubblicazione/ritiro e gli allegati in un ambiente di test, con dati fittizi. Se necessario, `supabase/05_existing_project_check.sql` esegue una verifica anonima in sola lettura (nessuna modifica).

Le sezioni successive valgono per un'installazione da zero.

## 1. GitHub (account dedicato)

1. Crea un repository privato vuoto, ad esempio `icoor-website`.
2. Estrai lo ZIP. Carica i file **contenuti** nello ZIP estratto alla radice del repository, senza una cartella annidata aggiuntiva. Includi `.gitignore` e `env.example` (nessuna credenziale reale).
3. Se usi Git in locale: apri il terminale nella cartella estratta, quindi `git init`, `git add .`, `git commit -m "Initial ICOOR CMS"`, `git branch -M main`, `git remote add origin https://github.com/TUO-ACCOUNT/icoor-website.git`, `git push -u origin main`. Sostituisci TUO-ACCOUNT con l'account reale. Non caricare `node_modules`, `.env.local` o l'archivio privato originale.

## 2. Supabase

1. Crea un nuovo progetto `ICOOR` nella tua organizzazione, preferibilmente in una regione UE. Controlla piano e costi prima di confermare. Non riutilizzare un database di altri progetti.
2. SQL Editor > New query: esegui `supabase/01_schema.sql` una sola volta. Poi esegui `supabase/02_seed.sql` (ripetibile senza sovrascrivere pagine). Gli script sono già in ordine; per il primo setup puoi anche eseguire il file combinato ICOOR_setup.sql fornito separatamente.
3. Authentication > Users > Add user: crea il tuo utente con email e password forte, confermalo secondo il flusso della dashboard. In Authentication > Sign In / Providers disattiva le registrazioni pubbliche (la pagina CMS non espone registrazione). Usa un account diverso per ogni redattore.
4. Apri `supabase/03_admin.sql`, sostituisci `SOSTITUISCI@ESEMPIO.IT` con l'email appena creata e esegui nel SQL Editor. La tabella `icoor_staff` autorizza esplicitamente gli utenti del CMS; non basta possedere un account Auth. Per un editor usa lo stesso script impostando `editor` al posto di `admin` in entrambi i punti. I due ruoli in questa versione hanno gli stessi permessi sui contenuti; la gestione degli utenti resta in Supabase.
5. Esegui `supabase/04_check.sql`. Il conteggio iniziale è 33 pagine pubblicate (10 sezioni + 23 categorie), almeno uno staff e bucket `icoor-media` con `public=false`; `visible_drafts` deve essere 0. Se SQL Editor non consente `set local role anon`, verifica via browser non autenticato come indicato sotto.
6. Nel pannello Connect o Project Settings > API Keys copia Project URL e **Publishable key** (oppure anon key legacy). Non usare service_role o secret key e non condividere la password del database.

## 3. Vercel

1. Accedi al nuovo account Vercel, New Project > Import Git Repository, scegli il repository ICOOR. Autorizza Vercel ad accedere solo al repository necessario. Framework: Next.js, Root Directory: radice contenente `package.json`, Node.js 22.x. Verifica piano e costi applicabili al sito istituzionale.
2. Environment Variables: aggiungi `NEXT_PUBLIC_SUPABASE_URL` e `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` coi valori del nuovo progetto. Separa eventuale ambiente di test; non usare un database reale per test distruttivi. Nessun segreto server è necessario per l'architettura iniziale.
3. Deploy. Attendi lo stato Ready nella dashboard, apri l'indirizzo `*.vercel.app` assegnato, poi `/admin` e accedi con l'utente creato. Per cambi di variabili di ambiente esegui un nuovo deployment. Imposta Site URL in Supabase Auth sull'URL definitivo di preview o produzione secondo necessità; non aggiungere wildcard non necessarie ai redirect.
4. I push sul branch di produzione collegato attivano build/deployment automatici. I contenuti CMS, invece, vengono letti dinamicamente dal database senza ricompilare.
5. Non collegare il dominio icoor.it e non cambiare DNS finché non hai completato il collaudo e ottenuto l'autorizzazione al rilascio.

## 4. Uso del gestionale

- `/admin`: login, dashboard con conteggi e menu Contenuti / Foto e documenti.
- Crea o modifica pagine, notizie, progetti, bandi/documenti; scegli sezione padre, stato bozza/pubblicato, testo, descrizione breve, data, ordine, visibilità nel menu e descrizione SEO.
- Carica nella libreria immagini (PNG, JPG, WebP, GIF), PDF, DOCX/XLSX/PPTX, TXT, MP4 fino a 25 MB. Inserisci un testo alternativo, poi seleziona il file nel contenuto. Solo i file associati ad almeno un contenuto pubblicato sono visibili al pubblico. I link di download pubblici vengono firmati su richiesta e scadono dopo 120 secondi; un URL già firmato rimane valido fino alla scadenza. Non caricare documenti sensibili destinati a pubblicazione indiscriminata. Il filtro MIME/estensione non sostituisce una scansione malware.
- Per togliere un allegato dal pubblico, rimuovilo da tutti i contenuti pubblicati o mettili in bozza. Per cancellarlo, scollegalo da tutti i contenuti anche in bozza, poi rimuovilo dalla libreria. Le pagine con figli non possono essere cancellate prima di rimuovere/spostare i figli.
- Il testo è gestito come testo semplice (non un editor visuale WordPress). Le voci di menu derivano dalle pagine pubblicate selezionate nel CMS; non è inclusa traduzione automatica, cronologia revisioni o gestione utenti dal CMS. Logo, layout generale e footer richiedono modifica del codice in questa release.

## 5. Migrazione del sito originale

Se sei autorizzato a utilizzare contenuti, immagini e marchi originali:

- Preferibile: esportazione WordPress (pagine, post, media e backup Colibri). Mappa struttura, layout, menu, metadati, traduzioni e allegati, verifica le licenze. Il sito in questo ZIP ha solo struttura e dati identificativi essenziali, non contiene i testi completi o immagini originali.
- Alternativa se l'API REST WordPress è pubblica: esegui `python scripts/import_wordpress.py --authorized` in locale con Python 3 e accesso a Internet. Produce `wordpress_review.sql` e report JSON. Rivedi entrambi, poi esegui il SQL in Supabase dopo schema e seed; le nuove pagine sono bozze e le pagine iniziali con testo già presente non vengono sovrascritte. Il tool converte in testo semplice; non migra layout, categorie WordPress, allegati o media. Se API non disponibile usa esportazione ufficiale.
- Per archiviare la grafica pubblica originale: `python scripts/archive_original.py --authorized`. Recupera risorse raggiungibili nel rispetto di robots.txt; controlla `archive/mirror/import-report.json`. È un archivio di riferimento per la ricostruzione del layout: non è installato come parte dell'app, non eseguire JS originale non verificato nello stesso dominio del CMS. Non caricare archive/ su GitHub senza revisione. Non importa funzionalità server WordPress o moduli di contatto, né garantisce tutti gli asset esterni.
- Carica media autorizzati tramite CMS e collega alle pagine. Verifica ogni pagina, link, scaricamento, breakpoint e contenuto. Il form contatti originale, cookie/analytics, multilingua, eventuali plugin e integrazioni esterne devono essere inventariati e riprodotti separatamente. Configura policy privacy/cookie in base alle funzionalità effettive prima di pubblicare.

## 6. Sviluppo e test

```bash
# Node.js 22.x
npm install
npm test
npm run build
npm run dev
```

Prima di avviare, copia `env.example` in `.env.local` e configura i due valori. Visita http://localhost:3000/admin. Dopo `npm install` verifica gli aggiornamenti di sicurezza (`npm audit`), conferma la build e committa il `package-lock.json` generato; per installazioni successive usa `npm ci`. Le dipendenze dirette sono fissate; il lockfile non è stato generato in questo ambiente offline. I test unitari locali non usano Supabase; verificano struttura, filtri, stati diagnostici e controlli locali, ma non dimostrano l'effettiva sicurezza delle policy in produzione.

### Collaudo obbligatorio su nuovo progetto (non sul sito reale)

- Utente anonimo: pagine pubblicate visibili, bozza non visibile, `/api/media/<id>` di file solo in bozza risponde 404; tentativi di scrittura tramite Data API negati.
- Utente Auth senza riga `icoor_staff`: accesso al CMS rifiutato, nessuna scrittura permessa in DB o storage.
- Staff: login, creazione bozza, upload, collegamento file, salvataggio, pubblicazione, visualizzazione da finestra anonima, rimozione pubblicazione, verifica 404 su nuova richiesta, logout.
- Testa anche rinomina, cancellazione e errori di dimensione/formato file; verifica il comportamento dei figli quando una pagina padre è in bozza. In questa versione un figlio pubblicato resta raggiungibile direttamente anche se il padre è in bozza: gestisci anche lo stato dei figli.
- Controlla Supabase Security Advisor, dipendenze, console browser e log Vercel; configura backup adeguati e revisione accessi. Valuta MFA per amministratori e limiti upload/scansione file prima del rilascio.
- La build completa e l'esecuzione delle migrazioni su Supabase non sono state eseguite qui: mancano accesso alla rete npm e il nuovo account. Non puntare subito il dominio reale.

## Verifiche della release 3.0.0

- 13/13 test unitari superati in Node 22.
- `npm run check` supera il controllo dei file richiesti e degli import relativi.
- La build completa non è stata eseguita: `npm install` fallisce qui con EAI_AGAIN (risoluzione DNS del registry npm). Il lockfile non è disponibile. Verifica build e collegamento effettivo dal tuo Vercel. Le versioni delle dipendenze dirette sono quelle del pacchetto precedente, che sul tuo account ha raggiunto lo stato Ready.
- Nessuna migrazione distruttiva o modifica a Supabase; nessun accesso al repository o al deployment del nuovo account. La replica grafica esatta e l'importazione integrale dei contenuti originali sono ancora da completare.

## Struttura

`app/` frontend, CMS e route di download; `components/` componenti condivisi; `proxy.js` routing dinamico senza cartelle speciali; `lib/` client Supabase e validazione; `supabase/` schema/seed/bootstrap/verifica; `scripts/` strumenti di migrazione; `tests/` test locali. Tutto il codice è modificabile in GitHub.
