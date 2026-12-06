do $$
declare
  allowed_ids text := $ids$
    'd38cb229-bd8b-49ee-a70f-7c71512e2d29'::uuid,
    '25553c31-1d1e-49f7-88b4-3cca091f5362'::uuid
  $ids$;
  t text;
begin
  foreach t in array array['department', 'courses', 'students'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('revoke all on table public.%I from anon, authenticated', t);
    execute format('grant select on table public.%I to authenticated', t);
    execute format('drop policy if exists class_operator_access on public.%I', t);
    execute format(
      'create policy class_operator_access on public.%I
       for all to authenticated
       using ((select auth.uid()) in (%s))
       with check ((select auth.uid()) in (%s))',
      t, allowed_ids, allowed_ids
    );
  end loop;
end;
$$;
grant usage on schema public to authenticated;
grant insert, update, delete on public.students to authenticated;
grant usage, select on sequence public.students_student_id_seq
to authenticated;
revoke all on public.student_directory from anon, authenticated;
grant select on public.student_directory to authenticated;
