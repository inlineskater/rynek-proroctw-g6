-- ════════════════════════════════════════════════════════════════════════════
--  🗳️ Głos Biura — DROPPED (owner's call, 2027-01-01: the whole automation goes)
-- ════════════════════════════════════════════════════════════════════════════
--  Run ONCE in the Supabase SQL Editor, after the frontend that no longer has
--  the tabs is live (it already is). Idempotent. ⚠️ IRREVERSIBLE: deletes every
--  idea, vote, bug ticket, the public event log and the bot key hash.
--
--  Coins already paid out (community_idea_reward / community_bug_reward) and
--  fines (community_abuse_fine) stay in coin_transactions, so the three reasons
--  stay in economy-stats.sql, tabs/stats.js and ACT_COIN_REASONS on purpose —
--  removing them would make old ledger rows render as raw slugs.
-- ════════════════════════════════════════════════════════════════════════════

DO $$
DECLARE r record;
BEGIN
  -- 1. every community_* function, whatever its signature
  FOR r IN
    SELECT p.oid::regprocedure AS sig
      FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace
     WHERE n.nspname = 'public' AND p.proname LIKE 'community\_%'
  LOOP
    EXECUTE 'DROP FUNCTION IF EXISTS ' || r.sig || ' CASCADE';
  END LOOP;

  -- 2. any cron job of ours (none was scheduled by community.sql; this is a guard)
  IF to_regclass('cron.job') IS NOT NULL THEN
    FOR r IN SELECT jobid FROM cron.job WHERE jobname ILIKE 'community%' LOOP
      PERFORM cron.unschedule(r.jobid);
    END LOOP;
  END IF;
END $$;

-- 3. tables (children first); realtime membership goes with them
DROP TABLE IF EXISTS public.community_idea_votes CASCADE;
DROP TABLE IF EXISTS public.community_tickets    CASCADE;
DROP TABLE IF EXISTS public.community_log        CASCADE;
DROP TABLE IF EXISTS public.community_ideas      CASCADE;
DROP TABLE IF EXISTS public.community_bot_keys   CASCADE;

NOTIFY pgrst, 'reload schema';
