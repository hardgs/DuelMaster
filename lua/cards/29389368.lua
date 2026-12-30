-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29389368, "Nutrient Z", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 4000 LP first.", operation = function(g) kit.op(g, { op = "heal", n = 4000, who = "me" }) end }
end)
