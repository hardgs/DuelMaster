-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47060347, "Aegis of Gaia", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 3000 Life Points.", operation = function(g) kit.op(g, { op = "heal", n = 3000, who = "me" }) end }
end)
