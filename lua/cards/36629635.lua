-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36629635, "Dandy Whitelion", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 3 \"White Fluff Tokens\" (Plant/WIND/Level 1/ATK 0/DEF 0) in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "defense", attribute = "WIND", names = { "white fluff tokens" }, level = 1, atk = 0, isToken = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)
