-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15590355, "Libromancer Realized", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Fire Token\" (Cyberse/FIRE/ATK 0/DEF 0) with the same Level as the revealed monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "FIRE", names = { "fire token" }, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
