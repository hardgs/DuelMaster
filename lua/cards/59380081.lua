-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59380081, "Big-Tusked Mammoth", function(c)
  c:ignition{ range = { "monster" }, description = "Monsters your opponent controls cannot attack the turn they are Summoned.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
