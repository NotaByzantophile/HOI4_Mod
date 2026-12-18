-- AI rework: define overrides (Vic3ToHoI4 blank mod, 2026-12-12).
-- Design and sources: scenario_design/drafts/ai_rework.md. Checked by scenario_design/tools/ai_validate.py:
-- every path below exists in the 1.20.2 00_defines.lua and every "base" figure matches it.
-- Format: new value -- base value | reason. No define here gives the AI a bonus: they only change its decisions.

-------------------------------------------------------------------- force concentration (AIFC)
NDefines.NAI.AIFC_ACTIVATE_AVG_ORG_RATIO_THRESHOLD = 0.35       -- base 0.2 | Frontline AI's value (ours was 0.45 until 2026-12-16)
NDefines.NAI.AIFC_ACTIVATE_IN_POSITION_RATIO_THRESHOLD = 0.4    -- base 0.3 | and with 40% of its divisions in position (Frontline AI 0.4; was 0.6 until 2026-12-16)
NDefines.NAI.AIFC_UNIT_RATIO_BASE = 0.25                        -- base 0.15 | a quarter of a front's divisions beyond its minimum may be massed for a thrust (Frontline AI 0.25)
-- path costs for the thrust's route, from our combat model (tools/ai_levers.py, armour against line infantry, 1939 and 1944;
-- refitted 2026-12-12 with the optimal tank destroyers in the line infantry)
NDefines.NAI.AIFC_PATH_COST_TRN_FOREST = 1.3                    -- base 1.2 | Frontline AI's value (ours was 2.0 until 2026-12-16)
NDefines.NAI.AIFC_PATH_COST_TRN_HILLS = 1.3                     -- base 1.2 | Frontline AI's value (ours was 2.0 until 2026-12-16)
NDefines.NAI.AIFC_PATH_COST_TRN_JUNGLE = 3.5                    -- base 3.0 | Frontline AI's value (ours was 3.3 until 2026-12-16)
NDefines.NAI.AIFC_PATH_COST_TRN_MOUNTAINS = 3.5                 -- base 3.0 | Frontline AI's value (ours was 3.8 until 2026-12-16)
NDefines.NAI.AIFC_PATH_COST_PER_FORT_LEVEL = 0.5                -- base 0.3 | Frontline AI's value (ours was 0.8 until 2026-12-16)
-- kept at base (derived, ai_rework.md): AIFC_CA_DIVISIONS_PER_PROVINCE 3 (our frontal widths give 3.1), AIFC_PATH_MAX_COST 7,
-- the AIFC unit score factors (they already rank armour 1.6x mechanised and 3x infantry), plains 0.8, desert 1.2, marsh 3.0.

-------------------------------------------------------------------- which divisions go where
NDefines.NAI.ASSIGN_TANKS_TO_WAR_FRONT = 60.0                   -- base 6.0 | armour and front_role_override = offence divisions go to the fronts at war, where the thrust chooses its divisions (Black ICE: 60; this stood at Frontline AI's 5.0 for some hours on 2026-12-16)
NDefines.NAI.ASSIGN_TANKS_TO_NON_WAR_FRONT = 0.1                -- base 0.4 | not to quiet borders
NDefines.NAI.ASSIGN_TANKS_TO_MOUNTAINS = -20                    -- base -6.0 | Frontline AI's value (ours was -10.0 until 2026-12-16)
NDefines.NAI.ASSIGN_TANKS_TO_JUNGLE = -20                       -- base -6.0 | Frontline AI's value (ours was -8.0 until 2026-12-16)

-------------------------------------------------------------------- reshuffling along the front
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_MAX_PERCENT_UNMET_DEMAND_PER_FRONT = 0.25 -- base 0.5 | fronts pull fewer divisions off other fronts
NDefines.NAI.REASSIGN_TO_ANOTHER_FRONT_FACTOR = 0.4             -- base 0.5 | Frontline AI's value (ours was 0.3 until 2026-12-16)
NDefines.NAI.ENTRENCHMENT_WEIGHT = 5.0                          -- base 2.0 | Frontline AI's value (ours was 4.0 until 2026-12-16)
NDefines.NMilitary.FRONTLINE_EXPANSION_FACTOR = 0.4             -- base 0.6 | Frontline AI's value (ours was 0.3 until 2026-12-16)
NDefines.NAI.ORDER_ASSIGNMENT_DISTANCE_FACTOR = 5.0             -- base 2.0 | Frontline AI's value (ours was 100.0 until 2026-12-16)
NDefines.NAI.GARRISON_FRACTION = 0.1                            -- base 0.0 | a tenth of each front always holds the line while the rest advance: no empty sectors behind an offensive (Frontline AI 0.1, Black ICE 0.2, Road to 56 0.05)

-------------------------------------------------------------------- attacking: planning, organisation and strength gates
NDefines.NAI.PLAN_AVG_PREPARATION_TO_EXECUTE = 0.75             -- base 0.5 | wait for 75% of max planning: 15 of our 20 points, 7.5 days at 2 a day, the same wait as vanilla's 0.5 of 30 points. Preparation is planning over its cap, the 0-1 plan_preparation_bar; read as absolute, vanilla's 0.5 would exceed its 30% cap without +20% from doctrines and generals, yet vanilla AIs attack. Reachable without a general (PLANNING_CAP_NO_HQ_SCALING 0.8)
NDefines.NAI.PLAN_ATTACK_MIN_STRENGTH_FACTOR_LOW = 0.65         -- base 0.60 | Frontline AI's value (ours was 0.85 until 2026-12-16)
NDefines.NAI.PLAN_ATTACK_MIN_STRENGTH_FACTOR_HIGH = 0.35        -- base 0.30 | Frontline AI's value (ours was 0.6 until 2026-12-16)
NDefines.NAI.CANCEL_COMBAT_DISADVANTAGE_RATIO = 1.3             -- base 1.5 | Frontline AI's value (ours was 1.25 until 2026-12-16)
NDefines.NAI.CANCEL_COMBAT_MIN_DURATION_HOURS = 24              -- base 48
NDefines.NAI.PLAN_FACTION_WEAK_TO_ABORT = 0.55                  -- base 0.65 | Frontline AI's value (ours was 0.5 until 2026-12-16)
NDefines.NAI.ORG_UNIT_WEAK = 0.3                                -- base 0.25 | spent: under 30% organisation (Frontline AI 0.3) ...
NDefines.NAI.STR_UNIT_WEAK = 0.4                                -- base 0.3 | ... or under 40% strength (Frontline AI, The Fire Rises, Road to 56 0.4)
NDefines.NAI.PLAN_ACTIVATION_PLAYER_WEIGHT_FACTOR = 5.0         -- base 50.0 | Frontline AI's value (ours was 2.0 until 2026-12-16)

-------------------------------------------------------------------- encirclement and pockets
NDefines.NAI.HOURS_BETWEEN_ENCIRCLEMENT_DISCOVERY = 24          -- base 72 | each army looks for encirclement points daily
NDefines.NAI.FRONT_CUTOFF_MIN_EDGE_PROXIMITY = 1                -- base 2 | finds cut-off chances closer to a front's edge (all three mods)
NDefines.NAI.MICRO_POCKET_SIZE = 8                              -- base 4 | micro-manages pockets up to 8 provinces
-- MAX_MICRO_ATTACKS_PER_ORDER is back at the base game's 3 (it stood at 10, then 5): a line that is holding makes few single attacks.
NDefines.NMilitary.PLAN_MIN_AUTOMATED_EMPTY_POCKET_SIZE = 5     -- base 2 | Frontline AI's value (ours was 8 until 2026-12-16)
NDefines.NAI.DESPERATE_AI_MIN_UNIT_ASSIGN_TO_ESCAPE = 4         -- base 0 | at least 4 divisions try to break out of a pocket
NDefines.NAI.DESPERATE_AI_WEAK_UNIT_STR_LIMIT = 0.7             -- base 0.35 | Frontline AI's value (ours was 0.5 until 2026-12-16)

-------------------------------------------------------------------- supply (allies share fronts at the base game's FRONT_EVAL_PERCENT_TO_ASSIST_ALLY_FRONT; rescue: ai_rework_generated.txt)
NDefines.NSupply.AI_FRONT_DIVISIONS_PER_SUPPLY_POINT = 0.35     -- base 1.0 | the base AI division uses 0.75 supply a day; ours use 1.4 (infantry) to 3.0 (armour), about 2.1 in the mix
NDefines.NAI.DEFAULT_SUPPLY_TRUCK_BUFFER_RATIO = 2.0            -- base 1.5 | spare trucks for offensives
NDefines.NAI.CONSTRUCTION_PRIO_SUPPLY_BUILDING = 0.6            -- base 1.1 | ours (2.0 until 2026-12-16). A hub costs 20,000, nearly three arms factories; on 10 July 1936 Britain's whole construction was one hub in the Transvaal (one landlocked province, infrastructure 1, no railway) at 10,214 of 20,000 and an arms factory at 0. Queue priority is this x2 on core land and x1.5 on other owned land, against 0.7 and 0.8 for factories: at 0.6 a hub or port comes after the factories at home, and railways (4.0, cheap) stay first

-------------------------------------------------------------------- equipment: no under-equipped divisions, no production churn
NDefines.NAI.MIN_FIELD_STRENGTH_TO_BUILD_UNITS = 0.8            -- base 0.7 | refill the field before training new divisions
NDefines.NAI.DEPLOY_MIN_EQUIPMENT_CAP_DEPLOY_FACTOR = 0.95       -- base 0.85 | deploy only nearly full divisions
NDefines.NAI.PRODUCTION_LINE_SWITCH_SURPLUS_NEEDED_MODIFIER = 0.5 -- base 0.2 | a bigger surplus before a line is switched (keeps factory efficiency)
NDefines.NAI.DAYS_BETWEEN_CHECK_BEST_EQUIPMENT = 30             -- base 7 | re-pick the best design monthly, not weekly
NDefines.NAI.MAX_THREAT_FOR_FIRST_YEAR_CIVILIAN_MODE = -1       -- base 60 | off: the construction rule (ai_rework_economy.txt) decides civilian or military

-------------------------------------------------------------------- air over the fighting
NDefines.NAI.LAND_COMBAT_CAS_PER_COMBAT = 120                   -- base 60 | close air support follows the battles
NDefines.NAI.LAND_COMBAT_CAS_PER_ENEMY_ARMY = 15                -- base 30 | rather than enemy divisions sitting on quiet fronts
NDefines.NAI.AIR_SUPERIORITY_FOR_FRIENDLY_CAS_RATIO = 0.5       -- base 0.334 | escort it
NDefines.NAI.MAX_AIR_REGIONS_TO_CARE_ABOUT = 4                  -- base 6 | concentrate the air force
NDefines.NAI.DAYS_BETWEEN_AIR_PRIORITIES_UPDATE = 2             -- base 4 | follow a new offensive within 2 days

-------------------------------------------------------------------- generals (Black ICE's lessons; its AI-only supply and army-size trait is not taken)
NDefines.NAI.MAX_DEPLOYED_ARMY_HQS = 24                         -- base 4 | every AI army of 10+ divisions deploys its general's HQ: without one, planning cap and speed are x0.8 (PLANNING_CAP_NO_HQ_SCALING). Players have no such cap (Frontline AI 24)
NDefines.NAI.ARMY_LEADER_ASSIGN_AMPHIBIOUS_INVASION = 40.0      -- base 1.0 | invasion armies get the naval invader (amphibious_invasion 0.3: 12 points, about one skill level; Black ICE 40)
NDefines.NAI.ARMY_LEADER_ASSIGN_NAVAL_INVASION_PREPARATION = 40.0 -- base 1.0 | and generals who prepare invasions faster (Black ICE 40)

-------------------------------------------------------------------- garrisons and naval invasions
NDefines.NAI.AREA_DEFENSE_IMPORTANCE_FACTOR = 0.75              -- base 1.0 | fewer divisions parked on coasts and rear areas
NDefines.NAI.INVASION_COASTAL_PROVS_PER_ORDER = 60              -- base 24 | Frontline AI's value (ours was 48 until 2026-12-16)
NDefines.NAI.MIN_UNITS_FACTOR_INVASION_ORDER = 1.2              -- base 1.0 | Frontline AI's value (ours was 1.5 until 2026-12-16)
NDefines.NAI.DESIRED_UNITS_FACTOR_INVASION_ORDER = 1.5          -- base 1.0
NDefines.NAI.MAX_UNITS_FACTOR_INVASION_ORDER = 1.5              -- base 1.0
NDefines.NAI.MIN_INVASION_PLAN_VALUE_TO_EXECUTE = 0.5           -- base 0.3
NDefines.NAI.MIN_INVASION_ORG_FACTOR_TO_EXECUTE = 0.5           -- base 0.4 | Frontline AI's value (ours was 0.7 until 2026-12-16)
NDefines.NAI.MIN_INVASION_UNITS_READY_TO_EXECUTE = 0.4          -- base 0.25 | Frontline AI's value (ours was 0.75 until 2026-12-16)
NDefines.NAI.INVASION_UNITS_READY_AT_MIN_PLAN = 0.90            -- base 0.75 | Frontline AI's value (ours was 1.0 until 2026-12-16)
NDefines.NAI.INVASION_UNITS_READY_AT_MAX_PLAN = 0.40            -- base 0.25 | Frontline AI's value (ours was 0.75 until 2026-12-16)
NDefines.NAI.NAVAL_INVADED_AREA_PRIO_MULT = 2.0                 -- base 1.2 | follow-up waves: a beachhead front gets twice the priority

-------------------------------------------------------------------- armies and their generals (2026-12-13)
-- Measured in the user's autosave (1937.2.1, the AI at peace; scenario_design/tools/save_armies.py): China's 152 divisions
-- were in 42 armies, 26 of them area-defence armies of 1 to 15 divisions; 18 of its 19 generals led area-defence armies
-- and its 14 front armies (60 divisions) had one general between them. Britain's 20 divisions were in 17 armies. The
-- engine makes one army for each order: one per area defended, and one per front (a neighbour's border in one theatre).
-- So: no forced garrison in every rear area, generals to the armies that have the divisions, larger theatres.
NDefines.NAI.AREA_DEFENSE_OTHER_BASE_WEIGHT = { 0.0, 0.0, 0.1 }           -- base { 0.5, 0.5, 1.0 } | (min, desired, max) areas away from home: no division is sent to stand in one (Black ICE the same; Frontline AI { 0.0, 0.10, 0.30 }, ours until 2026-12-16: the user's save had single divisions at sea for Panama and the English enclave). What must be held overseas is held by the scenario's buffers (ai_rework_theatres.txt)
NDefines.NAI.AREA_DEFENSE_HOME_COAST_WEIGHT = { 0.0, 0.1, 0.2 }           -- base { 0.0, 0.1, 0.5 } | fewer divisions on port and coast guard at home (Black ICE the same; Frontline AI { 0.0, 0.1, 0.35 })
NDefines.NAI.AREA_DEFENSE_CAPITAL_COAST_WEIGHT = { 0.0, 0.2, 0.5 }        -- base { 0.0, 0.2, 0.7 } | and round the capital (Black ICE { 0.0, 0.25, 0.5 }, Frontline AI { 0.0, 0.2, 0.6 })
NDefines.NAI.AREA_DEFENSE_HOME_BASE_WEIGHT = { 0.1, 1.0, 1.0 }            -- base { 0.5, 1.0, 1.0 } | home areas: the minimum falls, the desired garrison stays (Black ICE the same; Frontline AI { 0.10, 1.20, 1.40 })
NDefines.NAI.AREA_DEFENSE_CAPITAL_BASE_WEIGHT = { 0.2, 1.0, 1.5 }         -- base { 0.5, 1.0, 1.5 } | the capital's area likewise (Black ICE the same; Frontline AI { 0.25, 1.30, 1.80 })
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_BASE_WEIGHT = { 0.2, 1.0, 1.0 }   -- base { 0.0, 0.0, 0.0 } | at peace the spare divisions gather in the capital's area instead of being spread (both mods)
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_COAST_WEIGHT = { 0.0, 0.1, 0.2 }  -- base { 0.0, 0.0, 0.0 } | (both mods)
NDefines.NAI.MIN_UNITS_FACTOR_AREA_ORDER = 0.55                 -- base 1.0 | Frontline AI's value (ours was 0.75 until 2026-12-16)
NDefines.NAI.ARMY_LEADER_ASSIGN_EMPTYNESS_MALUS = 0.9           -- base 0.2 | a general's score falls by up to 90% on a near-empty army, so generals go to the armies that hold the divisions (Frontline AI 0.3; the size is our judgement: AI generals change armies without delay, so moving them costs nothing)
NDefines.NAI.ARMY_LEADER_MIN_DIVISIONS_FOR_HQ = 6               -- base 10 | our divisions are few and corps-sized: one of China's 14 front armies had 10, five had 6 (Frontline AI 6)
NDefines.NAITheatre.AI_THEATRE_GENERATION_BORDER_SIZE_RESTRICTION = 9     -- base 7 | "Higher value means larger theatres": fewer fronts and areas, so fewer armies (Frontline AI 9)
NDefines.NAITheatre.AI_THEATRE_GENERATION_MINIMUM_STATE_COUNT = 4         -- base 3 | small theatres merge into their neighbours (Frontline AI 4)

-------------------------------------------------------------------- the game's own judgment of each front (2026-12-16)
-- The user, after a game to 10 July 1936: the AI "still seems pretty bad at managing its army, especially overstacking on no supply
-- zones, AI not manning their allies' fronts properly, Russia not pushing the out of supply troops, and not making encirclements and
-- just linearly pushing". Two causes of mine. (1) The posture rules in ai_rework_front.txt compared whole armies (strength_ratio) and
-- switched a front's order off against any enemy a quarter stronger: every coalition power is weaker than China alone, so none of them
-- attacked anywhere. Frontline AI had the same ladder and took it out in its version 12 ("which made every army group facing an enemy
-- act the same"); it retunes the game's own per-front logic instead, and these are its values. (2) My gates were stricter than any
-- mod's: divisions stopped attacking at 85% strength, a front took only its nearest divisions (distance factor 100), and a thrust's
-- route cost so much in my terrain figures that almost none fitted inside the path limit. Where Frontline AI sets a define, ours is
-- now its value (the lines marked so above); what it leaves at the base game's value, so do we.
NDefines.NAI.AGGRESSIVENESS_CHECK_BASE = 1.3                    -- base 1.5 | Frontline AI's value: a front goes over to the attack at 1.3 times the local strength
NDefines.NAI.AGGRESSIVENESS_CHECK_CAREFUL = 0.7                 -- base 0.6 | Frontline AI's value: and turns careful below 0.7
NDefines.NAI.AGGRESSIVENESS_CHECK_FULLY_FORTIFIED_POCKET = 4    -- base 6 | Frontline AI's value: a fortified pocket is crushed from four to one
NDefines.NAI.AGGRESSIVENESS_CHECK_PARTLY_FORTIFIED_WEAK_POINTS = 0.9-- base 0.75 | Frontline AI's value: the weak points of a partly fortified line are rushed from 0.9
NDefines.NAI.AGGRESSIVENESS_BONUS_FOR_FRONTS_THAT_ARE_ON_HIGH_AGGRESSIVENESS = -0.3-- base -0.4 | Frontline AI's value: a front already attacking keeps on a little longer, not for ever
NDefines.NAI.PLAN_VALUE_TO_EXECUTE = -0.35                      -- base -0.5 | Frontline AI's value: plans are pressed down to a value of -0.35
NDefines.NAI.MANPOWER_RATIO_CAREFULNESS_THRESHOLD = 0.08        -- base 0.05 | Frontline AI's value: careful with the men from 8% of the army in reserve
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_LOW = 0.80              -- base 0.85 | Frontline AI's value: careful: divisions attack from 80% organisation
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_MED = 0.65              -- base 0.7 | Frontline AI's value: balanced: from 65%
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_HIGH = 0.50             -- base 0.45 | Frontline AI's value: rush: from 50%
NDefines.NAI.FRONT_UNITS_CAP_FACTOR = 13.0                      -- base 15.0 | Frontline AI's value: fewer divisions on a small front than its supply will bear
NDefines.NAI.AIFC_UPDATE_FREQUENCY_DAYS = 3                     -- base 5 | Frontline AI's value: thrusts are planned every three days
NDefines.NAI.AIFC_TARGET_SUPPLY_HUB_BASE_SCORE = 25.0           -- base 20.0 | Frontline AI's value: a thrust is drawn to the enemy's supply hubs
NDefines.NAI.AIFC_TARGET_NAVAL_BASE_BASE_SCORE = 15.0           -- base 10.0 | Frontline AI's value: and its ports
NDefines.NAI.AIFC_TARGET_NAVAL_BASE_SCORE_PER_LEVEL = 2.0       -- base 1.0 | Frontline AI's value
NDefines.NAI.AIFC_TARGET_CAPITAL_SCORE_EXTRA = 20.0             -- base 5.0 | Frontline AI's value: and its capital
NDefines.NAI.AIFC_TARGET_VP_SCORE_FACTOR = 1.5                  -- base 1.0 | Frontline AI's value
NDefines.NAI.AIFC_PATH_COST_TRN_MARSH = 3.5                     -- base 3.0 | Frontline AI's value: round marsh
NDefines.NAI.AIFC_PATH_COST_RAILWAY_CONNECTION = 0.7            -- base 0.75 | Frontline AI's value: along railways, so that supply can follow
NDefines.NAI.AIFC_REFRESH_NEED_SUPPLY_FACTOR_PER_DAY = 1.2      -- base 0.8 | Frontline AI's value: a spearhead out of supply gives up sooner
NDefines.NAI.AIFC_FRESHNESS_ADD_ON_PROGRESS = 20.0              -- base 25.0 | Frontline AI's value
NDefines.NAI.AIFC_CA_DIVISIONS_PER_PROVINCE = 2                 -- base 3 | Frontline AI's value: a narrower, denser spearhead
NDefines.NAI.AIFC_UNIT_OFFENSIVE_SCORE_FACTOR_BREAKTHROUGH = 15.0-- base 11.0 | Frontline AI's value: the divisions with breakthrough lead it
NDefines.NAITheatre.AI_THEATRE_SUPPLY_CRISIS_LIMIT = 0.25       -- base 0.1 | Frontline AI's value: a division standing where a quarter of its supply arrives moves out (the user, 2026-12-16: "overstacking on no supply zones")
NDefines.NAITheatre.AI_THEATRE_SEARCH_SUPPLY_NODE_MAX_DEPTH = 7 -- base 5 | Frontline AI's value: and looks further for a supply node
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_SAME_THEATRE_SCORE_MODIFIER = 1.5-- base 1.0 | Frontline AI's value: divisions already in a theatre are preferred to transfers across the map
-- not taken from Frontline AI: FIX_SUPPLY_BOTTLENECK_SATURATION_THRESHOLD 0.6 and a check every 144 hours. They make the AI build supply hubs sooner and oftener; the user's complaint is hubs built in the middle of nowhere, so the base game's 0.85 and weekly check stay.
NDefines.NAI.UPDATE_SUPPLY_MOTORIZATION_FREQUENCY_HOURS = 20    -- base 52 | Frontline AI's value: hubs are motorised sooner
NDefines.NAI.DIVISION_SUPPLY_RATIO_TO_MOTORIZE = 0.90           -- base 0.80 | Frontline AI's value
NDefines.NAI.POCKET_DISTANCE_MAX = 20000                        -- base 40000 | Frontline AI's value: pockets are chased only near by
NDefines.NAI.AIFC_TARGET_IGNORE_VP_THRESHOLD = 1                -- base 10 | ours: on the converted map 611 of 706 victory points are worth 1 and 63 are worth 10 or more (one capital a country, 16 in China), so a thrust had one city in each country to aim at; every city counts now
-- returned to the base game's value (Frontline AI's too): AIFC_FRESHNESS_BASE_VALUE (was 40; the base game's 55.0 is Frontline AI's too); AIFC_PATH_COST_TRN_URBAN (was 3.2; the base game's 1.0 is Frontline AI's too); AIFC_PATH_COST_ADJ_RIVER (was 2.5; the base game's 2.0 is Frontline AI's too); AIFC_PATH_COST_ADJ_RIVER_LARGE (was 4.3; the base game's 3.0 is Frontline AI's too); MIN_FRONT_SIZE_TO_CONSIDER_STANDARD_COHESION (was 6; the base game's 12 is Frontline AI's too); MIN_AI_UNITS_PER_TILE_FOR_STANDARD_COHESION (was 1.0; the base game's 1.5 is Frontline AI's too); PLAN_MIN_SIZE_FOR_FALLBACK (was 100000; the base game's 50 is Frontline AI's too); AI_FRONT_MOVEMENT_FACTOR_FOR_READY (was 0.1; the base game's 0.25 is Frontline AI's too); PLAN_ATTACK_MIN_STRENGTH_FACTOR_MED (was 0.75; the base game's 0.50 is Frontline AI's too); NAVAL_INVADED_AREA_PRIO_DURATION (was 120; the base game's 90 is Frontline AI's too).

-------------------------------------------------------------------- the line holds, the thrust attacks (2026-12-16, the user's second game of the day)
-- ai_rework_front.txt now holds every front's own order and leaves the attack to the massed thrust. These make the thrust big enough to be the attack.
NDefines.NAI.AIFC_MAX_NR_FRONTS = 6                             -- base 4 | China fights on eight or more fronts at once: six of them may carry a thrust
NDefines.NAI.AIFC_UNIT_NUDGE_FREQUENCY_DAYS = 7                 -- base 15 | weekly, a better division on the same front takes a worse one's place in the thrust
NDefines.NAI.AIFC_UNIT_OFFENSIVE_SCORE_FACTOR_DEFENSE = -1.0    -- base -0.2 | a division built to hold is not picked for the thrust
NDefines.NAI.AIFC_UNIT_OFFENSIVE_SCORE_FACTOR_ENTRENCHMENT = -2.0 -- base -0.5 | nor one that is dug in: it stays where it is

-------------------------------------------------------------------- no division is moved onto a template it cannot equip (2026-12-16, the user's game to 31 July 1936)
-- The user: "both sides have 0 tanks in their tank divisions by June ... every other piece of equipment is still remaining and fine."
-- The save (tools/save_armies.py) shows why: the AI moved divisions already in the field onto the Heavy Mechanised template (12 mechanised
-- and 3 heavy tank battalions, 120 tanks): Austria-Hungary 10 of its 15 mechanised divisions, Prussia 5 of 6, Britain 5 of 12, France 3,
-- Japan 6, China 33 of 170. They held 33, 25, 10, 10, 6 and 148 heavy tanks of the 1,200, 600, 360, 360, 720 and 3,960 they need: a heavy
-- tank costs 44 IC (84 for China's design), and France had 7 factories on them. China's own heavy armoured divisions held 81%.
NDefines.NAI.UPGRADE_PERCENTAGE_OF_FORCES = 0.0                 -- base 0.2 | "How big part of the army that should be considered for upgrading": none. A division keeps the template it was raised on; new templates are used for new divisions, which the AI deploys only at 95% equipment (DEPLOY_MIN_EQUIPMENT_CAP_DEPLOY_FACTOR)

-------------------------------------------------------------------- every province of a front held (2026-12-16, the user's game to 31 July 1936; FIXLIST item 131)
-- The coalition's two long fronts had divisions enough for every province and left half of them empty: the Ottoman and Russian
-- front (one front of 93 provinces) held 113 divisions, 1.31 a province, and the African one 1.32. Under 1.5 the game runs a front
-- in relaxed cohesion, in which divisions gather where the threat is: on the Ottoman stretch 22 divisions stood on 13 of its 27
-- provinces in stacks of up to five and 21 more stood one province back, while the desert provinces facing Baghdad were empty.
-- Every front above 1.5 had no gap. Standard cohesion from one division a province, and a front's minimum a fifth larger before
-- any division is spared for a thrust (Frontline AI's tested 1.2).
NDefines.NAI.MIN_AI_UNITS_PER_TILE_FOR_STANDARD_COHESION = 1.0  -- base 1.5 | a front holds every province once it has a division for each
NDefines.NAI.MIN_UNITS_FACTOR_FRONT_ORDER = 1.2                 -- base 1.0 | Frontline AI's value
NDefines.NAI.DESIRED_UNITS_FACTOR_FRONT_ORDER = 1.2             -- base 1.1 | Frontline AI's value
NDefines.NAI.MAX_UNITS_FACTOR_FRONT_ORDER = 1.2                 -- base 1.0 | Frontline AI's value
