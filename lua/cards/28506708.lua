-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28506708, "Worm Call", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 Reptile-Type \"Worm\" monster from your hand in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", race = "Reptile", names = { "worm" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
