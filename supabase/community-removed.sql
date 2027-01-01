-- ════════════════════════════════════════════════════════════════════════════
--  🗳️ Głos Biura REMOVED (2027-01-01, owner's call: nobody used it)
-- ════════════════════════════════════════════════════════════════════════════
--  Run after community.sql + community-bot.sql. Idempotent. ⚠️ RE-RUN after
--  re-running either: both re-grant what this takes away.
--
--  The tabs, the „Zgłoś błąd" menu item and the two scheduled Claude runs are
--  gone; this closes the server side, so a stale browser tab or a direct API
--  call cannot submit, vote or use the bot key. Nothing is deleted: ideas,
--  votes, tickets, the log and every paid reward stay. The reward/fine coin
--  reasons stay in the ledger consumers for the same reason.
-- ════════════════════════════════════════════════════════════════════════════

REVOKE EXECUTE ON FUNCTION public.community_submit_idea(text, text)                      FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.community_submit_ticket(text, text, text, text, jsonb) FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.community_toggle_vote(uuid)                            FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.community_state()                                      FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.community_bot(text, text, jsonb)                       FROM PUBLIC, anon, authenticated;

NOTIFY pgrst, 'reload schema';
