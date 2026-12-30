-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77610503, "Floowandereeze and the Scary Sea", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the Summon", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) end }
end)
