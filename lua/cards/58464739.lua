-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58464739, "Pulse Mines", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "change them to Defense Position.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Machine" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
