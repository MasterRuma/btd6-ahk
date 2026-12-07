global MAPS := [
    ; Page 1  - Beginner
    [
        ["Monkey Meadow", MONKEY_MEADOW_DATA],
        ["In the Loop", IN_THE_LOOP_DATA],
        ["Skull Tweak", SKULL_TWEAK_DATA],
        ["Three Mines 'Round", THREE_MINES_ROUND_DATA],
        ["Spa Pits", SPA_PITS_DATA],
        ["Tinkerton", TINKERTON_DATA],
    ],
    ; Page 2  - Beginner
    [
        ["Tree Stump", TREE_STUMP_DATA],
        ["Town Center", TOWN_CENTER_DATA],
        ["Middle of the road", MIDDLE_OF_THE_ROAD_DATA],
        ["One Two Tree", ONE_TWO_TREE_DATA],
        ["Scrapyard", SCRAPYARD_DATA],
        ["The Cabin", THE_CABIN_DATA],
    ],
    ; Page 3  - Beginner
    [
        ["Resort", RESORT_DATA],
        ["Skates", SKATES_DATA],
        ["Lotus Island", LOTUS_ISLAND_DATA],
        ["Candy Falls", CANDY_FALLS_DATA],
        ["Winter Park", WINTER_PARK_DATA],
        ["Carved", CARVED_DATA],
    ],
    ; Page 4  - Beginner
    [
        ["Park Path", PARK_PATH_DATA],
        ["Alpine Run", ALPINE_RUN_DATA],
        ["Frozen Over", FROZEN_OVER_DATA],
        ["Cubism", CUBISM_DATA],
        ["Four Circles", FOUR_CIRCLES_DATA],
        ["Hedge", HEDGE_DATA],
    ],
    ; Page 5  - Beginner
    [
        ["Logs", LOGS_DATA],
        ["End of the Road", END_OF_THE_ROAD_DATA],
    ],
    ; Page 6  - Intermediate
    [
        ["Scrapyard Derby", SCRAPYARD_DERBY_DATA],
        ["Lost Crevasse", LOST_CREVASSE_DATA],
        ["Luminous Cove", LUMINOUS_COVE_DATA],
        ["Ancient Portal", ANCIENT_PORTAL_DATA],
        ["Sulfur Springs", SULFUR_SPRINGS_DATA],
        ["Water Park", WATER_PARK_DATA],
    ],
    ; Page 7  - Intermediate
    [
        ["Polyphemus", POLYPHEMUS_DATA],
        ["Covered Garden", COVERED_GARDEN_DATA],
        ["Quarry", QUARRY_DATA],
        ["Quiet Street", QUIET_STREET_DATA],
        ["Bloonarius Prime", BLOONARIUS_PRIME_DATA],
        ["Balance", BALANCE_DATA],
    ],
    ; Page 8  - Intermediate
    [
        ["Encrypted", ENCRYPTED_DATA],
        ["Bazaar", BAZAAR_DATA],
        ["Adora's Temple", ADORAS_TEMPLE_DATA],
        ["Spring Spring", SPRING_SRPING_DATA],
        ["KartsNDarts", KARTSNDARTS_DATA],
        ["Moon Landing", MOON_LANDING_DATA],
    ],
    ; Page 9  - Intermediate
    [
        ["Haunted", HAUNTED_DATA],
        ["Downstream", DOWNSTREAM_DATA],
        ["Firing Range", FIRING_RANGE_DATA],
        ["Cracked", CRACKED_DATA],
        ["Streambed", STREAMBED_DATA],
        ["Chutes", CHUTES_DATA],
    ],
    ; Page 10 - Intermediate
    [
        ["Rake", RAKE_DATA],
        ["Spice Islands", SPICE_ISLANDS_DATA],
    ],
    ; Page 11 - Advanced
    [
        ["Ship Capture", SHIP_CAPTURE_DATA],
        ["Ascent", ASCENT_DATA],
        ["Mushroom Grotto", MUSHROOM_GROTTO_DATA],
        ["Party Parade", PARTY_PARADE_DATA],
        ["Sunset Gulch", SUNSET_GULCH_DATA],
        ["Enchanted Glade", ENCHANTED_GLADE_DATA],
    ],
    ; Page 12 - Advanced
    [
        ["Last Resort", LAST_RESORT_DATA],
        ["Castle Revenge", CASTLE_REVENGE_DATA],
        ["Dark Path", DARK_PATH_DATA],
        ["Erosion", EROSION_DATA],
        ["Midnight Mansion", MIDNIGHT_MANSION_DATA],
        ["Sunken Columns", SUNKEN_COLUMNS_DATA],
    ],
    ; Page 13 - Advanced
    [
        ["X Factor", X_FACTOR_DATA],
        ["Mesa", MESA_DATA],
        ["Geared", GEARED_DATA],
        ["Spillway", SPILLWAY_DATA],
        ["Cargo", CARGO_DATA],
        ["Pat's Pond", PATS_POND_DATA],
    ],
    ; Page 14 - Advanced
    [
        ["Peninsula", PENINSULA_DATA],
        ["High Finance", HIGH_FINANCE_DATA],
        ["Another Brick", ANOTHER_BRICK_DATA],
        ["Off the Coast", OFF_THE_COAST_DATA],
        ["Cornfield", CORNFIELD_DATA],
        ["Underground", UNDERGROUND_DATA],
    ],
    ; Page 15 - Expert
    [
        ["Tricky Tracks", TRICKY_TRACKS_DATA],
        ["Glacial Trail", GLACIAL_TRAIL_DATA],
        ["Dark Dungeons", DARK_DUNGEONS_DATA],
        ["Sanctuary", SANCTUARY_DATA],
        ["Ravine", RAVINE_DATA],
        ["Flooded Valley", FLOODED_VALLEY_DATA],
    ],
    ; Page 16 - Expert
    [
        ["Infernal", INFERNAL_DATA],
        ["Bloody Puddles", BLOODY_PUDDLES_DATA],
        ["Workshop", WORKSHOP_DATA],
        ["Quad", QUAD_DATA],
        ["Dark Castle", DARK_CASTLE_DATA],
        ["Muddy Puddles", MUDDY_PUDDLES_DATA],
    ],
    ; Page 17 - Expert
    [
        ["#Ouch", OUCH_DATA],
    ],
]

global ALL_MAPS := []
global MAP_LOCATIONS := Map()
for pageNumber, page in MAPS {
    for mapNumber, mapData in page {
        name := StrReplace(StrLower(mapData[1]), " ", "_")
        name := StrReplace(StrReplace(name, "'"), "#")
        MAP_LOCATIONS[name] := [pageNumber, mapNumber]
        if mapData[2].Count > 0 {
            ALL_MAPS.Push([pageNumber, mapNumber])
        }
    }
}
