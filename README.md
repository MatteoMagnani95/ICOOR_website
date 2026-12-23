# ICOOR v6.1 — migrazione dal CMS WordPress
## Aggiornare dalla versione 6.0 o 6.0.1

Usare la ZIP ICOOR_v6_1_aggiornamento.zip: contiene soltanto i file da sostituire, compresa la correzione pubblica v6.0.1. Non è necessario eseguire SQL di nuovo. Non cancellare i dati, non cambiare le variabili Vercel. Il gestionale ha dashboard, filtri, anteprime file, editor a schede, menu controllato e archivio con revisione affiancata.

## Aggiornare la versione 5.1 esistente

**Non creare un nuovo progetto Supabase e non cancellare quello in uso.** I dati, gli utenti amministrativi, le pagine e il portfolio esistenti sono mantenuti. Questa versione usa lo stesso schema pubblico di v5.1, con due nuove tabelle private.

1. Prima di tutto esportare un backup dei dati del progetto Supabase in uso.
2. In Supabase → SQL Editor → New query, eseguire integralmente `supabase/10_v6_schema.sql` (oppure il file separato ICOOR_v6_schema.sql). Non eseguire di nuovo gli SQL 01–09 su un progetto v5.1 già funzionante.
3. In una nuova query eseguire integralmente **ICOOR_v6_dati_privati.sql** (consegnato a parte, NON va su GitHub). È una singola transazione: non eseguire solo un pezzo.
4. Eseguire `supabase/11_v6_check.sql` (oppure ICOOR_v6_verifica.sql). Attese su un progetto v5.1 integro: 116 pagine, 117 voci menu, 4 articoli (3 pubblicati, 1 bozza), 28 progetti storici (26 pubblicati, 2 in revisione), 1281 riferimenti media e fino a 26 record di progetto con metadati storici. Le tabelle dell'archivio devono avere RLS abilitata e nessun permesso per anon.
5. Estrarre la ZIP e caricare i file direttamente nella root del repository GitHub (Non caricare la ZIP come unico file). Usare preferibilmente GitHub Desktop; la struttura è app/, components/, lib/, scripts/, supabase/, tests/. Il file package-lock.json è incluso. Non includere node_modules, .next, file .env o l'archivio privato. Mantenere anche .gitignore.
6. Vercel rileva il commit; mantenere le variabili Supabase già configurate e Node 22.x. Attendere la build e aprire prima un Preview Deployment. Non cambiare dominio del sito precedente finché il recupero dei contenuti non è completato.

## Cosa è disponibile
- /admin → Archivio CMS: ricerca, stato di revisione, testo e metadati originali. Se un percorso esiste già si può aprire il contenuto attuale o recuperare il testo originale nell'editor. Solo Salva cambia il database pubblico. I nuovi contenuti iniziano in bozza, fuori dal menu. I contenuti privati/protetti non vengono pubblicati automaticamente. I metadati storici dei 26 progetti pubblici vengono aggiunti alle schede esistenti senza sostituire i dati editoriali curati.
- /admin → Menu: riordino drag & drop o frecce. Ogni contenuto ha una propria etichetta, posizione header/footer/entrambi e pagina padre. La gerarchia viene gestita separatamente. Le 117 voci del vecchio CMS sono consultabili in Archivio CMS: non vengono imposte in automatico al menu corrente.
- Editor: testo e blocchi riordinabili, formattazione semplice; nessun HTML eseguibile importato.
- Trasparenza: righe documentali per titolo, anno, categoria e allegato, disponibili nei contenuti sotto /transparency-in-administration. Verificare che ogni documento sia corretto e autorizzato prima di pubblicare. Non tutti i campi ACF preesistenti sono automaticamente riprodotti: i dati originari restano disponibili per revisione.
- Progetti: portfolio v5.1, nove progetti prioritari, pagine di dettaglio, dati originali aggiunti ai 26 progetti pubblici e alias degli URL /projects/...
- Contatti: campi equivalenti a Contact Form 7, invio opzionale con Turnstile + Resend. Senza configurazione il sito mostra l'indirizzo email. Nessuna email reale è stata inviata in fase di test.

## Verifica dopo deployment
Aprire / e /admin; con l'account staff esistente verificare Dashboard, contenuti, Archivio CMS, Menu, file. Controllare che visitando il sito senza accesso non siano visibili le bozze o l'archivio. Provare una bozza fittizia, riordino menu e un allegato innocuo, poi rimuoverli. Verificare /api/health (release 6.1.0), /european-projects, /projects/fenix e /transparency-in-administration.

## Ripristinare immagini e documenti originali
L'esportazione WordPress non include i binari: 1281 è il numero di riferimenti, non di file scaricati. Serve una copia locale autorizzata della cartella **wp-content/uploads** da hosting o backup aggiornato. Non caricarla su GitHub.

Il file `scripts/import_legacy_media.py` automatizza il confronto e caricamento nel bucket privato, usando un account staff già autorizzato. Python 3.9+ (senza librerie esterne). Prima effettuare una simulazione. Esempio Terminale macOS/Linux, dalla root del progetto:

```bash
export ICOOR_SUPABASE_URL="https://YOUR_PROJECT_REF.supabase.co"
export ICOOR_SUPABASE_KEY="YOUR_PUBLISHABLE_OR_ANON_KEY"
python3 scripts/import_legacy_media.py --uploads "/percorso/wp-content/uploads"
```

Per eseguire davvero il caricamento aggiungere `--apply` e confermare il progetto. Verranno chiesti email e password staff nel terminale. Nessuna service-role key. Il report CSV è privato. Formati: quelli ammessi nel bucket corrente, max 25 MB; file troppo grandi o non supportati sono elencati ma NON alterati. I file sono importati in libreria, non pubblicati. Nell'Archivio CMS, il recupero di un testo collega i riferimenti esatti a file già importati. Verificare a mano URL modificati, miniature, varianti, collegamenti e loghi. I contenuti v5.1 già pubblicati non vengono modificati in massa.

## Configurare il modulo contatti (opzionale)
1. Configurare un sito Cloudflare Turnstile per il dominio effettivo e una verifica del mittente su Resend.
2. Pubblicare l'informativa privacy appropriata e inserire il relativo URL.
3. Aggiungere in Vercel:
   - NEXT_PUBLIC_SITE_URL: URL HTTPS canonico (il dominio deve coincidere con il dominio Turnstile; invio non attivo su anteprime con origine diversa)
   - NEXT_PUBLIC_TURNSTILE_SITE_KEY: chiave pubblica Turnstile
   - TURNSTILE_SECRET_KEY: segreto server
   - RESEND_API_KEY: segreto server
   - ICOOR_CONTACT_FROM: mittente verificato
   - ICOOR_CONTACT_TO: destinatario autorizzato
   - NEXT_PUBLIC_CONTACT_PRIVACY_URL: URL dell'informativa
4. Redeploy e testare una richiesta reale autorizzata. Richiede configurazione esterna; nessun account o piano è stato attivato. Non salvare i segreti su GitHub.

## Sviluppo e installazione nuova
Per un nuovo ambiente vuoto, NON già operativo, seguire prima la guida README_v51.md per SQL 01, 02, 03, 06, 08; poi 10 e dati privati. Il codice non crea né resetta gli utenti. Copiare env.example in .env.local e inserire i valori del progetto. Avviare `npm ci`, `npm test`, `npm run build`, `npm run dev`.

Limiti: la schermata plugin del vecchio WordPress non ha risposto (HTTP 500); non sono note e testate eventuali funzioni dei plugin non esportate. La grafica resta quella originale v5.1 sviluppata per il nuovo sito. È necessario collaudare i dati, i permessi, l'invio email e i flussi CMS sul progetto di destinazione. Non sostituire ancora il dominio originale.
