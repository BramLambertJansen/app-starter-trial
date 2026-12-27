-- public.trial_labels: the policy by name, with and without an actor, and no write privilege. Rolled back.
begin;
set search_path = tap, public;
select plan(4);

create function pg_temp.count_as(p_user text) returns text language plpgsql as $$
declare v_result text;
begin
  set local role app_authenticated;
  perform set_config('app.user_id', p_user, true);
  begin
    execute 'select count(*) from public.trial_labels' into v_result;
  exception when others then
    v_result := 'ERROR ' || sqlstate;
  end;
  reset role;
  perform set_config('app.user_id', '', true);
  return v_result;
end $$;

alter table public.trial_labels no force row level security;
insert into public.trial_labels (label) values ('one'), ('two');
alter table public.trial_labels force row level security;

select is(pg_temp.count_as('user-a'), '2', 'trial_labels_select_signed_in: a signed-in user reads every label');
select is(pg_temp.count_as(''), '0', 'trial_labels_select_signed_in: without an actor there is no row');
select policies_are('public', 'trial_labels', array['trial_labels_select_signed_in'], 'trial_labels has exactly one policy');
select table_privs_are(
  'public', 'trial_labels', 'app_authenticated', array['SELECT'], 'app_authenticated only reads trial_labels'
);

select * from finish();
rollback;
