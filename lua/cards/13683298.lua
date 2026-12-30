-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13683298, "Thunderclap Skywolf", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all face-up monsters your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
