-- Relances d'impayés : un envoi peut être un envoi normal ou une relance (niveau 1 à 3).
alter table public.envois_documents add column if not exists nature text not null default 'envoi'
  check (nature in ('envoi', 'relance'));
alter table public.envois_documents add column if not exists niveau smallint
  check (niveau is null or niveau between 1 and 3);
