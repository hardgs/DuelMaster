-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40702028, "DPH Gendamoore", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 Cyberse monster from your GY in Defense Position, but negate its effects, also you cannot Special Summon for the rest of this turn, except Cyberse monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", race = "Cyberse", exclude = "cyberse monsters", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
