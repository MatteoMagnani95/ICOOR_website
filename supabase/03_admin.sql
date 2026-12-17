-- Prima creare l'utente in Authentication > Users > Add user.
-- Sostituire SOLO l'indirizzo di esempio con la vera email amministrativa.
do $$
declare uid uuid;
begin
 select id into uid from auth.users where lower(email)=lower('SOSTITUISCI@ESEMPIO.IT');
 if uid is null then raise exception 'Utente non trovato: crealo in Authentication e sostituisci la email'; end if;
 insert into public.icoor_staff(user_id,role) values(uid,'admin') on conflict(user_id) do update set role='admin';
end $$;
