-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49980185, "Supernatural Regeneration", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 1000 Life Points for each Psychic-Type monster sent to the Graveyard this turn.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
