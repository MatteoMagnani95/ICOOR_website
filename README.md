# ICOOR Studio 2.0

CMS visuale per il sito ICOOR. Evoluzione del sorgente v5.1 consegnato, non ricostruzione da zero. Next.js 16.4.6, React 19.3.1, Supabase Auth/PostgreSQL/Storage; deploy su Vercel. Il portfolio originale di 42 progetti, gli script, i seed, gli URL, i filtri di ricerca e la demo scientifica sono conservati. Il contenuto già presente nel database non viene sovrascritto dalla migrazione Studio.

## Aggiornamento di un progetto esistente

1. Crea un ambiente di staging isolato (progetto Supabase e Vercel distinti). Effettua un backup verificato di database e bucket Storage; replica i dati solo nello staging.
2. Verifica che il database sia già al livello di `supabase/08_portfolio.sql` (eseguire i controlli in 09, senza rieseguire seed sul database esistente).
3. Esegui **una sola volta** il file `supabase_migration.sql` (identico a `supabase/10_studio.sql`) nel SQL Editor del database di staging. È transazionale; è stato testato anche due volte consecutivamente.
4. Estrai l'archivio. Nella radice del repository devono trovarsi `package.json`, `app/`, `components/`, `lib/`, `supabase/`, `scripts/` e `tests/`. Non caricare l'archivio stesso come unico file del repository.
5. Con Node 22.x: `npm ci`, `npm test`, `npm run build`. Vercel usa Next.js come framework; imposta le variabili d'ambiente **del database di staging** secondo `env.example`. Non usare mai una chiave service-role o secret nel frontend.
6. Apri `/admin`, accedi con un account esistente in Supabase Auth e presente in `icoor_staff`. Le credenziali precedenti sono conservate.
7. Collauda pubblicazione, immagini, anteprima, link, ruoli e percorsi pubblici nello staging. Dopo accettazione e backup, applica la migrazione allo stesso database della produzione e pubblica il codice coordinatamente. I vecchi client amministrativi non potranno più scrivere direttamente nella tabella pubblica; questa è una modifica intenzionale per proteggere il workflow.

## Nuovo database vuoto

Per un'installazione completamente nuova, esegui in ordine 01_schema.sql, 02_seed.sql, 06_site_content.sql, 08_portfolio.sql, 10_studio.sql. 03_admin.sql richiede l'inserimento dell'UUID di un utente già creato via Supabase Auth. 04, 05, 07, 09 sono script di controllo, non migrazioni da applicare alla cieca. Per ulteriori istruzioni di importazione e sorgenti, vedi docs/README_v5_1_original.md.

## Uso di Studio

- **Dashboard:** riepilogo, bozze, verifica dei link interni nei testi.
- **Contenuti:** filtra pagine, news, progetti e documenti; crea, duplica o modifica. Imposta la sezione padre, ordine, URL e visibilità nel menu. Una modifica URL può invalidare vecchi link; controlla la dashboard.
- **Visual builder:** scegli una pagina, seleziona un blocco nell'anteprima oppure nella struttura. Trascina le sezioni o usa le frecce. Aggiungi testo, card, galleria, immagine, video, elenchi dinamici di news/progetti/documenti o call-to-action. Le sezioni native conservano il layout originale, ma sono riordinabili o nascondibili. Le copie di una sezione nativa condividono i campi della pagina; per contenuti indipendenti aggiungi sezioni personalizzate.
- **Immagini:** scegli dalla libreria oppure carica; trascina nell'inquadratura, usa zoom 0.5–3×, spostamento X/Y, rapporto, rotazione a 90° e reset. Le modifiche sono parametri per singola collocazione, non distruggono il file. Le immagini attualmente già esistenti in Markdown mantengono la resa originale. Per inquadrarle nel nuovo editor usa copertina, allegato o una sezione foto.
- **Anteprima:** iframe con lo stesso componente del sito pubblico, viewport 1440/768/390 px e opzione di adattamento alla colonna. Il blocco selezionato ha un bordo nell'anteprima; link disabilitati durante l'editing. La pagina corrente mostra il contenuto in lavorazione; gli altri contenuti sono quelli pubblicati. Questo non è un builder di layout arbitrario pixel per pixel.
- **Media:** foto, PDF, Office, TXT, MP4; massimo 25 MB per file, upload multiplo anche via drag & drop, testo alternativo, preview e apertura. Per sostituire un'immagine o documento in una sezione carica il nuovo file, selezionalo e salva. Originali e file usati dalla cronologia restano intatti. Non è previsto un servizio separato di ottimizzazione/compressione dei file.
- **Header, footer e design:** apri le voci dedicate. La configurazione globale è nella bozza della homepage: pubblicare la homepage per applicarla. Logo header/footer, dimensioni, nome, menu/etichette/link, contatti, link footer, colonne, palette, font, raggi, favicon. Alcuni stili dei componenti scientifici sono deliberatamente fissi.
- **SEO e lingue:** descrizione e cover social, favicon globale, selettore lingua e traduzioni manuali di titolo, descrizione, testo, campi homepage e titoli/testi di sezioni personalizzate. Fallback all'inglese. Le etichette tecniche e il contenuto dettagliato dei progetti non hanno traduzione completa automatica; l'inglese rimane la lingua di base.
- **Progetti:** acronimo, metadata, programma, grant, date, logo, categorie, fonti, contributo, impatto, budget, news e documenti correlati. I campi originali rimangono disponibili. L'ordine e la visibilità sono configurabili.
- **Pubblicazione:** salvataggio manuale o automatico dopo 12 secondi di inattività. Una bozza persistente non cambia il sito pubblico. Gli admin pubblicano una pagina alla volta. Il salvataggio verifica versione e conflitti; in caso di conflitto, riaprire la pagina prima di riprovare. Undo/redo è locale alla sessione e alla revisione aperta. Cronologia delle pubblicazioni precedenti, ripristino come nuova bozza e successiva pubblicazione esplicita.
- **Permessi:** editor salva bozze e gestisce media non distruttivamente; admin può pubblicare, ritirare, eliminare, scartare bozze e assegnare ruoli a utenti già registrati in Auth. La creazione e il reset degli account restano nella console Supabase.

## Criteri di sicurezza e dati

Il browser usa soltanto una chiave pubblicabile. RLS su bozze e cronologia; funzioni RPC verificano ruolo lato database, controllo concorrenza per contenuto e data ultima versione. Le scritture dirette da authenticated su icoor_content sono revocate. Il sito pubblico usa client anonimo e legge solo published. Storage resta privato, URL firmati temporanei. Non inserire mai credenziali in questo ZIP. La migrazione non elimina le tabelle esistenti. L'eliminazione di record padre con figli viene bloccata dalla FK; spostare i figli prima di eliminare un padre.

## Verifiche e limiti

Vedi TEST_REPORT.md. I test unitari e SQL locali non sostituiscono il collaudo con Auth/Storage reali del progetto Supabase e con il dominio Vercel. Lo ZIP originario non contiene file asset locali per tutti i loghi (lib/local-assets.mjs era vuoto); i contenuti sorgente e i riferimenti vengono preservati, non sono stati scaricati nuovi asset. Nessuna modifica effettuata a produzione.

## Comandi

```bash
npm ci
npm test
npm run check
npm run build
npm run dev
```

Per ripetere il browser smoke test mock (senza produzione), con Chromium installato:
```bash
NEXT_PUBLIC_SUPABASE_URL=http://127.0.0.1:54399 NEXT_PUBLIC_SUPABASE_ANON_KEY=local-test-key npm run dev -- --port 3101 --hostname 127.0.0.1
# in un altro terminale
CHROMIUM_PATH=/usr/bin/chromium node scripts/studio-browser-test.mjs
```
