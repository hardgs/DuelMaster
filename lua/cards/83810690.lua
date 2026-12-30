-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83810690, "X-Saber Wayne", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower Warrior-Type monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
