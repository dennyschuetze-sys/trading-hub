-- EA-Monitor: Kürzel wie im Wächter zulassen, z. B. T5-2 für das zweite The5ers-Konto (Five Percent Online 2).
alter table public.ea_accounts drop constraint ea_accounts_tag_check;
alter table public.ea_accounts add constraint ea_accounts_tag_check check (tag ~ '^T[0-9]{1,2}(-[0-9])?$');
alter table public.ea_positions drop constraint ea_positions_tag_check;
alter table public.ea_positions add constraint ea_positions_tag_check check (tag ~ '^T[0-9]{1,2}(-[0-9])?$');
