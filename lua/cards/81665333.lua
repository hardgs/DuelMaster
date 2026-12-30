-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81665333, "Sound the Retreat!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Return all monsters you control to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
