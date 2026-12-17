# ICOOR — sito pubblico e CMS

Applicazione Next.js con Supabase Postgres, Authentication e Storage privato. Il repository non contiene credenziali né dipende dagli account Sesto Continente. Il layout pubblico iniziale è una ricostruzione, non una copia pixel-perfect: occorre migrare e validare il materiale WordPress originale con autorizzazione. Le 23 categorie di Amministrazione trasparente sono preconfigurate.

## 1. GitHub (account dedicato)

1. Crea un repository privato vuoto, ad esempio `icoor-website`.
2. Estrai lo ZIP. Carica i file **contenuti** nella cartella ICOOR-GitHub alla radice del repository, senza una cartella annidata aggiuntiva. Includi `.gitignore` e `.env.example` (nessuna credenziale reale).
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

Prima di avviare, copia `.env.example` in `.env.local` e configura i due valori. Visita http://localhost:3000/admin. Dopo `npm install` verifica gli aggiornamenti di sicurezza (`npm audit`), conferma la build e committa il `package-lock.json` generato; per installazioni successive usa `npm ci`. Le dipendenze dirette sono fissate; il lockfile non è stato generato in questo ambiente offline. I quattro test unitari locali non usano Supabase; non dimostrano l'effettiva sicurezza delle policy in produzione.

### Collaudo obbligatorio su nuovo progetto (non sul sito reale)

- Utente anonimo: pagine pubblicate visibili, bozza non visibile, `/api/media/<id>` di file solo in bozza risponde 404; tentativi di scrittura tramite Data API negati.
- Utente Auth senza riga `icoor_staff`: accesso al CMS rifiutato, nessuna scrittura permessa in DB o storage.
- Staff: login, creazione bozza, upload, collegamento file, salvataggio, pubblicazione, visualizzazione da finestra anonima, rimozione pubblicazione, verifica 404 su nuova richiesta, logout.
- Testa anche rinomina, cancellazione e errori di dimensione/formato file; verifica il comportamento dei figli quando una pagina padre è in bozza. In questa versione un figlio pubblicato resta raggiungibile direttamente anche se il padre è in bozza: gestisci anche lo stato dei figli.
- Controlla Supabase Security Advisor, dipendenze, console browser e log Vercel; configura backup adeguati e revisione accessi. Valuta MFA per amministratori e limiti upload/scansione file prima del rilascio.
- La build completa e l'esecuzione delle migrazioni su Supabase non sono state eseguite qui: mancano accesso alla rete npm e il nuovo account. Non puntare subito il dominio reale.

## Struttura

`app/` frontend, CMS e route di download; `lib/` client Supabase e validazione; `supabase/` schema/seed/bootstrap/verifica; `scripts/` strumenti di migrazione; `tests/` test locali. Tutto il codice è modificabile in GitHub.
