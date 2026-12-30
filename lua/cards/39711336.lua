-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39711336, "Fushioh Richie", function(c)
  c:ignition{ range = { "monster" }, description = "negate the activation and effects of all Spell and Trap Cards that target this card and destroy them.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Zombie-Type monster from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Zombie" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
