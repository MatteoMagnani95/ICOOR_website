-- Struttura iniziale, non sostituisce la migrazione dei contenuti originali.
begin;
insert into public.icoor_content(path,kind,title,body,parent_path,status,nav_order,show_in_nav) values
('/','page','ICOOR','Interuniversity Consortium for Optimization and Operation Research',null,'published',0,true),
('/who-we-are-giusto','page','About us','',null,'published',10,true),
('/research-pubblication','page','Research','',null,'published',20,true),
('/our-projects','page','Projects','',null,'published',30,true),
('/european-projects','page','All projects','',null,'published',40,true),
('/contributions','page','Focus','',null,'published',50,true),
('/news-events','page','News & events','',null,'published',60,true),
('/operation-research','page','Work with us','',null,'published',70,true),
('/contact','page','Contacts','c/o DISMI, University of Modena and Reggio Emilia
Via Amendola 2, pad. Morselli
42122 Reggio Emilia - ITALY
C.F. - 02875691202',null,'published',80,true),
('/transparency-in-administration','page','Amministrazione trasparente','',null,'published',90,true)
on conflict(path) do nothing;
insert into public.icoor_content(path,kind,title,body,parent_path,status,nav_order,show_in_nav) values
('/transparency-in-administration/statuto','page','Statuto','','/transparency-in-administration','published',0,false),
('/transparency-in-administration/disposizioni-generali','page','Disposizioni generali','','/transparency-in-administration','published',10,false),
('/transparency-in-administration/organizzazione','page','Organizzazione','','/transparency-in-administration','published',20,false),
('/transparency-in-administration/consulenti-e-collaboratori','page','Consulenti e collaboratori','','/transparency-in-administration','published',30,false),
('/transparency-in-administration/personale','page','Personale','','/transparency-in-administration','published',40,false),
('/transparency-in-administration/bandi-di-concorso','page','Bandi di concorso','','/transparency-in-administration','published',50,false),
('/transparency-in-administration/performance','page','Performance','','/transparency-in-administration','published',60,false),
('/transparency-in-administration/enti-controllati','page','Enti controllati','','/transparency-in-administration','published',70,false),
('/transparency-in-administration/attivita-e-procedimenti','page','Attività e procedimenti','','/transparency-in-administration','published',80,false),
('/transparency-in-administration/provvedimenti','page','Provvedimenti','','/transparency-in-administration','published',90,false),
('/transparency-in-administration/controlli-sulle-imprese','page','Controlli sulle imprese','','/transparency-in-administration','published',100,false),
('/transparency-in-administration/bandi-di-gara-e-contratti','page','Bandi di gara e contratti','','/transparency-in-administration','published',110,false),
('/transparency-in-administration/sovvenzioni-contributi-sussidi-vantaggi-economici','page','Sovvenzioni, contributi, sussidi, vantaggi economici','','/transparency-in-administration','published',120,false),
('/transparency-in-administration/bilanci','page','Bilanci','','/transparency-in-administration','published',130,false),
('/transparency-in-administration/beni-immobili-e-gestione-patrimonio','page','Beni immobili e gestione patrimonio','','/transparency-in-administration','published',140,false),
('/transparency-in-administration/controlli-e-rilievi-sull-amministrazione','page','Controlli e rilievi sull’amministrazione','','/transparency-in-administration','published',150,false),
('/transparency-in-administration/servizi-erogati','page','Servizi erogati','','/transparency-in-administration','published',160,false),
('/transparency-in-administration/pagamenti-dell-amministrazione','page','Pagamenti dell’amministrazione','','/transparency-in-administration','published',170,false),
('/transparency-in-administration/opere-pubbliche','page','Opere pubbliche','','/transparency-in-administration','published',180,false),
('/transparency-in-administration/pianificazione-e-governo-del-territorio','page','Pianificazione e governo del territorio','','/transparency-in-administration','published',190,false),
('/transparency-in-administration/informazioni-ambientali','page','Informazioni ambientali','','/transparency-in-administration','published',200,false),
('/transparency-in-administration/interventi-straordinari-e-di-emergenza','page','Interventi straordinari e di emergenza','','/transparency-in-administration','published',210,false),
('/transparency-in-administration/altri-contenuti','page','Altri contenuti','','/transparency-in-administration','published',220,false)
on conflict(path) do nothing;
commit;
