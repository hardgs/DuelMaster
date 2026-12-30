-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53046408, "Emergency Provisions", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "gain 1000 LP for each card sent to the Graveyard this way.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
