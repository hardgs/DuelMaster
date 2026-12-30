-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71344451, "Slash Draw", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
