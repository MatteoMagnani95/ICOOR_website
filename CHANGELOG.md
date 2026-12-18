# ICOOR Studio 2.0 — 18 dicembre 2026

## Aggiunto
- Area Studio a tre colonne, anteprima reale a viewport desktop/tablet/mobile, selezione di sezioni, riordino drag and drop/frecce.
- Componenti modulari di testo, card, galleria, immagine, video, liste news/progetti/documenti e CTA; riordino, rimozione, duplicazione e visibilità.
- Editing non distruttivo e inquadrature di foto/cover/card/allegati e loghi progetto.
- Dashboard, ricerca, gestione contenuti e media, upload multipli, testo alternativo e verifica link interni.
- Impostazioni header/footer/menu/logo, palette, font, spaziatura per sezione, animazioni semplici, favicon, traduzioni editoriali.
- Bozze private persistenti, autosave, pubblicazione controllata, storico, ripristino, controllo conflitti e autorizzazioni distinte.
- Migrazione additiva 10, test unitari Studio, test SQL PostgreSQL embedded, smoke browser mock ripetibile, lockfile e gitignore.

## Modificato
- Resa home e pagine basata su StudioRender, usato anche nell'anteprima. Mantiene componenti scientifici e portfolio originali.
- Contenuti pubblici caricati con client anonimo e dati pubblicati.
- Scrittura diretta del contenuto pubblico da authenticated rimossa; pubblicazione via RPC autorizzata.
- Aggiornata versione del pacchetto e dell'endpoint health.

## Conservato
- Seed originali, 42 record progetto, contenuti e URL, script di importazione, database e bucket esistenti, metadata e filtri portfolio, demo shortest path.
- README originale in docs/; test preesistenti (solo valore di versione del test health aggiornato).
