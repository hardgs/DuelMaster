-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32965616, "Elemental Grace Doriado", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish 3 monsters from your GY;", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 3, max = 3 } } }) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
