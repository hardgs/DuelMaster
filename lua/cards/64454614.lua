-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64454614, "Arcana Extra Joker", function(c)
  c:ignition{ range = { "monster" }, description = "negate the activation.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 Warrior Normal Monster from your Deck", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Warrior", level = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Warrior", level = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
