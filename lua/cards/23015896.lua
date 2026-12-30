-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23015896, "Fire King High Avatar Garunix", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from the Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Fire King\" monster from your Deck, except \"Fire King High Avatar Garunix\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "FIRE", names = { "fire king" }, exclude = "fire king high avatar garunix" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
