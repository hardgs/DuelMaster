-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59464593, "Armed Dragon LV10", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
