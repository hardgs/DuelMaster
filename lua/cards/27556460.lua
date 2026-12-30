-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27556460, "Primite Scream", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the Summon", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
