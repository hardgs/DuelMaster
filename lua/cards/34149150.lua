-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34149150, "Horned Brute Carnovorus", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Dinosaur monster from your hand, ignoring its Summoning conditions, also you cannot Special Summon for the rest of this turn, except Dinosaur monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur", exclude = "dinosaur monsters" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
