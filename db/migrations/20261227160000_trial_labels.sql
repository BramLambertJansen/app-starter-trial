-- migrate:up
-- Trial table of this app (ticket 62 of the kit): it proves that a kit update leaves an own migration alone. No personal
-- data, no owner: every signed-in user may read it, nobody writes it through the API.
create table public.trial_labels (
  id uuid primary key default gen_random_uuid(),
  label text not null unique,
  constraint trial_labels_label_length check (char_length(label) >= 1 and char_length(label) <= 100)
);
alter table public.trial_labels enable row level security;
alter table public.trial_labels force row level security;

grant select on public.trial_labels to app_authenticated;

create policy trial_labels_select_signed_in on public.trial_labels
  for select to app_authenticated using ((select app.current_user_id()) is not null);

-- Retention catalogue: FORCE is off only within this migration transaction.
alter table app.retention no force row level security;
insert into app.retention values ('public.trial_labels', null, null, 'app', 'configuration, no personal data');
alter table app.retention force row level security;

-- migrate:down
-- Append-only: no down migrations.
