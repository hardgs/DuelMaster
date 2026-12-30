-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63804806, "Supersonic Skull Flame", function(c)
  c:ignition{ range = { "monster" }, description = "you can inflict 400 damage to your opponent for each \"Burning Skull Head\" in your Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Skull Flame\" from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "skull flame" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
