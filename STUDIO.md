# ICOOR Studio — aggiornamento incrementale
1. Eseguire `supabase/10_studio.sql` una sola volta nel progetto ICOOR esistente (dopo le migrazioni originali). Non rieseguire seed o schema iniziale.
2. Caricare il contenuto della cartella su GitHub mantenendo le variabili Vercel esistenti.
3. Accedere a /admin, caricare immagini in Foto e documenti e aprire ICOOR Studio.
4. Selezionare un contenuto, aggiungere sezioni e card, modificare immagini, salvare la bozza o pubblicare il layout. La cronologia consente di ricaricare una configurazione precedente e ripubblicarla.

Il gestore contenuti originale rimane disponibile per pagine, news, progetti, documenti, menu e metadati. Studio aggiunge blocchi in fondo alle pagine e configurazione del marchio e del footer dalla homepage. La preview mostra i blocchi aggiuntivi, non l'intera pagina pubblica. La pubblicazione del layout non cambia lo stato editoriale della pagina. I file originali non vengono ritagliati fisicamente. I controlli responsive sono approssimazioni. Le sezioni native preesistenti non sono ancora riordinabili dal builder; i colori globali dipendono dalle variabili CSS usate dal tema. Non sono inclusi autosave, undo/redo globale o versionamento dei testi originali. Codice non collaudato su richiesta.
