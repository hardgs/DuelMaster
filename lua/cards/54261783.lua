-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54261783, "Ghostrick Freeze", function(c)
  c:ignition{ range = { "monster" }, description = "You can change all monsters your opponent controls to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" }) end }
end)
