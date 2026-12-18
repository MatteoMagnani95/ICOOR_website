# ICOOR Studio 2.0 — rapporto di collaudo
Data: 18 dicembre 2026. **Nessun intervento sulla produzione.**

## Esiti

| Prova | Esito | Evidenza |
|---|---|---|
| Controllo file e import | PASS | npm run check |
| Build Next.js 16.4.6 | PASS | npm run build, compilazione, prerender e routing completati |
| Suite automatica | PASS | 36/36 test, 0 fallimenti |
| Seed e portfolio originale | PASS | 42 record distinti, nove progetti prioritari, filtri, periodi, URL e grafi |
| Migrazione SQL 10 | PASS locale | PGlite (motore PostgreSQL embedded); schema originale + seed + contenuto + portfolio; migrazione eseguita due volte |
| Ruoli SQL | PASS locale | editor salva ma pubblicazione e update diretto negati; anon non legge bozze; outsider non vede bozze; admin pubblica e assegna ruoli |
| Bozze e cronologia | PASS locale | pubblicazione atomica, conflitto versione, versioni precedente/pubblicata, ritiro, cancellazione e ripristino testati |
| Modello visuale | PASS | ordinamento immutabile, crop limitato, riferimenti media, traduzioni fallback, validazione link/tema |
| Browser Chromium | PASS con API mock | login, area admin, iframe e modifica live; viewport mobile 390px, rotazione e zoom; aggiunta card, drag/drop e spostamento tramite freccia; salvataggio, pubblicazione, cronologia; header, footer e font globale |
| Supabase reale (Auth/Storage) | NON ESEGUITO | richiede staging configurato e account di test |
| Vercel preview e responsive su dispositivi fisici | NON ESEGUITO | richiede deploy staging |
| Sicurezza end-to-end live e collaudo di tutti i tipi di file | NON ESEGUITO | verificare su staging, senza dati di produzione |

## Ambiente

Node 24.24.0 nel container di test; target dichiarato Node 22.x come nel sorgente originale. npm 11.21.3. Dipendenze applicative bloccate tramite package-lock.json. Browser Chromium headless in ambiente isolato e API Supabase simulate; il test database ha invece eseguito le query PostgreSQL effettive su PGlite, con schemi Auth/Storage minimi locali. Non equivale a testare il servizio Supabase gestito.

## Correzioni individuate durante le prove

- Browser standard del container incompleto: usato Chromium headless locale separato.
- Studio richiedeva etichette HTML esplicite sui campi con toolbar: corrette.
- I controlli freccia del riordino richiedevano nomi accessibili: aggiunti.
- Versione health aggiornata nel test associato.
- Concorrenza su ritiro/eliminazione: controllo dell'ultima versione aggiunto e testato.
- Riferimenti media separati dagli allegati visibili, per evitare esposizione accidentale di loghi come allegati.

## Limiti noti

Il risultato è un CMS visuale modulare; non è un editor libero di ogni singolo nodo HTML. I layout scientifici originali, widget e alcune label restano componenti specializzati. Le duplicazioni di sezioni native riutilizzano i campi della pagina. L'editing foto è non distruttivo e CSS-based, non una suite di fotoritocco; non genera file compressi o ritagli fisici. Le traduzioni sono manuali e parziali (testi editoriali, non tutte le label e metadata del portfolio). Gli account Auth si creano dalla console Supabase. L'autosave e il ripristino sono per contenuto; non è prevista pubblicazione atomica di tutto il sito. Il controllo link rileva percorsi interni mancanti nel Markdown, non verifica HTTP esterno. La libreria media usa URL firmati temporanei.

## Checklist prima del rilascio
- [ ] Backup DB + Storage e predisposizione staging isolato.
- [ ] Esecuzione migrazione sul clone del database e verifica dei ruoli.
- [ ] Avvio preview Vercel con variabili staging (Node 22).
- [ ] Login admin/editor, upload immagini/PDF/video, preview, collegamenti e rimozione file.
- [ ] Creazione e modifica pagina/progetto/news/documento, salvataggio/ritiro/ripristino e verifica anonima.
- [ ] Verifica dei contenuti originali, logo, link e resa mobile.
- [ ] Accettazione esplicita, backup produzione e solo dopo rilascio coordinato.

I log sintetici sono in docs/qa/.
