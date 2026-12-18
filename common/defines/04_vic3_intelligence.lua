-- Intelligence agency costs (user, 2026-12-10), x5 to match the world's ~5x factories (01_vic3_industry_scale.lua).
-- Founding an agency uses 25 civilian factories for 30 days (vanilla 5); each upgrade's factory use is x5 in
-- common/intelligence_agency_upgrades/intelligence_agency_upgrades.txt. Twelve coalition agencies cost twelve times China's one.
-- The AI's upgrade pacing (AGENCY_AI_BASE_NUM_FACTORIES 25, AGENCY_AI_PER_UPGRADE_FACTORIES 6) stays vanilla: the
-- coalition members have vanilla-sized economies (Britain 39 civilian factories), and x5 pacing would stop most of them
-- from ever upgrading.
NDefines.NOperatives.AGENCY_CREATION_FACTORIES = 25
