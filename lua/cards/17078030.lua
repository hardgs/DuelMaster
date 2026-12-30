-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17078030, "Wall of Revealing Light", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Monsters your opponent controls cannot attack if their ATK is less than or equal to the amount you paid.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
