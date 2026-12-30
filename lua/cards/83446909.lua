-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83446909, "Batteryman Charger", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Batteryman\" monster, except \"Batteryman Charger\", from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "batteryman" }, exclude = "batteryman charger" }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
