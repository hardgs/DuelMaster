-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8967776, "Sephylon, the Ultimate Timelord", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 8 or higher Fairy monster from your hand or GY, but its effects are negated, also its ATK becomes 4000.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fairy", levelMin = 8 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
