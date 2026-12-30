-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41924516, "Silvera, Wolf Tamer of the White Forest", function(c)
  c:ignition{ range = { "monster" }, description = "You can change all face-up monsters your opponent controls to face-down Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" }) end }
end)
