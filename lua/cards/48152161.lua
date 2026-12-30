-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48152161, "The Sanctified Darklord", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the effects of 1 Effect Monster on the field until the end of this turn", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
