-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90642597, "Future Samurai", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish 1 monster from your Graveyard to target 1 face-up monster on the field;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
