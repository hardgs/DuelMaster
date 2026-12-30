-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41908872, "Supreme King Dragon Lightwurm", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 face-up \"Supreme King Dragon\" or \"Supreme King Gate\" Pendulum Monster from your Extra Deck to your hand, then, immediately after this effect resolves", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "supreme king dragon" }, typeInc = "Pendulum", exclude = "extra deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
