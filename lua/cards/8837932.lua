-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8837932, "Cubic Mandala", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them to your opponent's field, but each becomes ATK 0 and has 1 Cubic Counter placed on it.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "cubic" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
