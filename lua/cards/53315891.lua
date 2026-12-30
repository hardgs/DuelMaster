-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53315891, "Timaeus the Knight of Destiny", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 3 \"Legendary Knight\" monsters from your hand, Deck, and/or Graveyard, ignoring their Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "legendary knight" } }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)
