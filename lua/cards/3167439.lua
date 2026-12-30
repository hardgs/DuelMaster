-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3167439, "Dark World Punishment", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can negate the Summon", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
