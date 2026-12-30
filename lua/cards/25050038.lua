-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25050038, "Chain Healing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 500 Life Points.", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
