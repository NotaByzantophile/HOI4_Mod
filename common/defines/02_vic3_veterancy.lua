-- Combat veterancy (configurables are not used for defines; edit here).
-- Green -25%, Trained -10%, Regular 0%, Seasoned +10%, Veteran +25% (vanilla: -25%, 0, +25%, +50%, +75%).
-- The bonus is (level - ARMY_EXP_BASE_LEVEL) x EXPERIENCE_COMBAT_FACTOR, so there are 21 levels 2.5% apart with
-- Regular (level 10) at 0%. The named levels are 0, 6, 10, 14 and 20; the levels between them span only 0.0001
-- experience each, so divisions pass straight through them. Each level shows its named level's badge
-- (gfx/interface/unit_level.dds) and name (localisation/english/replace/vic3_veterancy_l_english.yml).
NDefines.NMilitary.EXPERIENCE_COMBAT_FACTOR = 0.025
NDefines.NMilitary.ARMY_EXP_BASE_LEVEL = 10
NDefines.NMilitary.UNIT_EXP_LEVELS = {
	0.0994, 0.0995, 0.0996, 0.0997, 0.0998, 0.0999,	-- levels 1-6: Trained from 10% experience
	0.2996, 0.2997, 0.2998, 0.2999,					-- levels 7-10: Regular from 30%
	0.7496, 0.7497, 0.7498, 0.7499,					-- levels 11-14: Seasoned from 75%
	0.8994, 0.8995, 0.8996, 0.8997, 0.8998, 0.8999	-- levels 15-20: Veteran from 90%
}
NDefines.NMilitary.TRAINING_MAX_LEVEL = 10			-- training reaches Regular, as in vanilla
NDefines.NMilitary.DEPLOY_TRAINING_MAX_LEVEL = 6		-- training before deployment reaches Trained, as in vanilla
NDefines.NMilitary.GENERAL_RANK_TO_ARMY_HQ_EXP_LEVEL_FACTOR = 3	-- army HQ divisions: roughly vanilla's levels by rank
