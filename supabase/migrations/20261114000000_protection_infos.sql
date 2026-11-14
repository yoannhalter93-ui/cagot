-- Garde-fou : une mise à jour ne peut pas vider les infos d'une entreprise déjà renseignée
-- (ex. : appli qui n'a pas réussi à charger les infos puis enregistre un formulaire vide).
create or replace function public.proteger_infos_entreprise() returns trigger
language plpgsql set search_path = '' as $$
begin
  if coalesce(old.infos->>'nom', '') <> '' and coalesce(new.infos->>'nom', '') = '' then
    raise exception 'Les infos de l''entreprise ne peuvent pas être effacées (nom vide).' using errcode = 'P0001';
  end if;
  return new;
end $$;

drop trigger if exists proteger_infos_entreprise on public.entreprises;
create trigger proteger_infos_entreprise before update on public.entreprises
  for each row execute function public.proteger_infos_entreprise();
