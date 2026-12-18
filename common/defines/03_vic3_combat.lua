-- Combat planning (user, 2026-12-10). The base planning bonus caps at 20% (vanilla 30%).
-- Planning is the one large attack layer that goes to the attacker alone; generals' planning skill
-- and max_planning modifiers still add on top, as in vanilla.
NDefines.NMilitary.PLANNING_MAX = 0.2

-- Piercing and armour (VISION 6.9, decided): a division's piercing is 70% its best battalion's and 30% the average;
-- its armour 30% the best and 70% the average (vanilla 0.4 / 0.4; Road to 56 0.9 / 0.2).
NDefines.NMilitary.PEN_VS_AVERAGE = 0.7
NDefines.NMilitary.ARMOR_VS_AVERAGE = 0.3

-- No regimental support (user, 2026-12-12): it was stat inflation (five tank destroyer companies gave an infantry
-- division +74% soft attack and armour 13 at no width). 0, as the game does for Army HQ templates.
NDefines.NMilitary.MAX_REGIMENTAL_SUPPORT_WIDTH = 0

-- Land-based planes in naval strikes (user, 2026-12-12: "Change the land-based join ratio to 0.0125"). At most
-- max(20, ratio x the enemy ships' max HP) land-based planes join each strike; carrier planes in their own battle
-- aren't capped this way. Vanilla 0.05 let a bomber force sink half a carrier group's IC in 16-32 hours; 0.0125 takes
-- 56-80 (tools/naval_strike.py).
NDefines.NAir.NAVAL_COMBAT_EXTERNAL_PLANES_JOIN_RATIO = 0.0125
