-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31969219, "Baneshade", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "Banish it.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:ignition{ range = { "monster" }, description = "Banish it, also all cards with that name from your opponent's field and GY (face-down).", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = true }) end }
end)
