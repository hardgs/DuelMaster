-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19144622, "Fairy Tail - Matchgiru", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY, also you cannot Special Summon for the rest of this turn, except Spellcaster monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Fairy Tail\" Spell/Trap or 1 \"Fairy Tale Tails\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fairy tail" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
