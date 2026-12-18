-- Vic3ToHoI4 industry scale (see Vic3ToHoi4/configurables/industry_conversion.txt).
-- The world has about 5x vanilla's factories, so military factories and dockyards produce half their normal
-- output (equipment effectively costs 2x). Civilian construction is unchanged.
-- MAX_SHARED_SLOTS is the hard cap of 2,000 factories per state. Each state's slots come from its state category,
-- plus the room it gains as its industry grows (common/scripted_effects/vic3_building_slots_effects.txt).
NDefines.NBuildings.MAX_SHARED_SLOTS = 2000
-- Engine-wide limit on any building's level (vanilla 15); each building keeps its own level_cap.
NDefines.NBuildings.MAX_BUILDING_LEVELS = 2000
-- Both the unpowered (BASE) and the powered (with energy) speeds are halved.
NDefines.NProduction.BASE_FACTORY_SPEED_MIL = NDefines.NProduction.BASE_FACTORY_SPEED_MIL / 2
NDefines.NProduction.BASE_FACTORY_SPEED_NAV = NDefines.NProduction.BASE_FACTORY_SPEED_NAV / 2
NDefines.NProduction.POWERED_FACTORY_SPEED_MIL = NDefines.NProduction.POWERED_FACTORY_SPEED_MIL / 2
NDefines.NProduction.POWERED_FACTORY_SPEED_NAV = NDefines.NProduction.POWERED_FACTORY_SPEED_NAV / 2
-- Up to 50 civilian factories can work on one construction line (vanilla 15). One state builds one building type at a
-- time, so with 15 a megacity state (Nanjing, Western Australia, Constantine) could only spend 15 factories per type.
NDefines.NProduction.MAX_CIV_FACTORIES_PER_LINE = 50
-- Up to 60 military factories show on one production line (vanilla 15; the line view's grid is 10 x 6 with smaller
-- factory icons in interface/countryproductionlineview.gui), and a line holds up to 600 (vanilla 150), so the x10
-- view reaches it. With thousands of military factories, China needs a handful of lines per equipment type rather
-- than dozens (user, 2026-12-10).
NDefines.NProduction.MAX_MIL_FACTORIES_VISIBLE_FOR_MIL_EQUIPMENT_LINE = 60
NDefines.NProduction.MAX_MIL_FACTORIES_PER_LINE = 600
-- Up to 20 military factories on a railway gun line (vanilla 5; user, 2026-12-18: the line view is built for 60, and 5
-- left it nearly empty), and the guns cost three times as much (equipment_cost_multipliers in configurables/game_rules.txt).
NDefines.NProduction.RAILWAY_GUN_MAX_MIL_FACTORIES_PER_LINE = 20
-- Dockyards per ship line x4 as well (user, 2026-12-11; vanilla 10 default, 5 capital ships and floating harbours,
-- 15 convoys), shown in the naval and refit lines' 10 x 6 grids (interface/countryproductionlineview.gui).
NDefines.NProduction.DEFAULT_MAX_NAV_FACTORIES_PER_LINE = 40
NDefines.NProduction.CAPITAL_SHIP_MAX_NAV_FACTORIES_PER_LINE = 20
NDefines.NProduction.FLOATING_HARBOR_MAX_NAV_FACTORIES_PER_LINE = 20
NDefines.NProduction.CONVOY_MAX_NAV_FACTORIES_PER_LINE = 60
