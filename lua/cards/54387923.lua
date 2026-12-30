-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54387923, "TiSolfachord Beautia", function(c)
  c:ignition{ range = { "monster" }, description = "banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
