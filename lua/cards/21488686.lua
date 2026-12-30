-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21488686, "Psychic Rejuvenation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 1000 Life Points for each face-up Psychic-Type monster you control.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
