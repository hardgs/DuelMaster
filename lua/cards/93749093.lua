-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93749093, "Marshmacaron", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 2 other \"Marshmacaron\" from your hand, Deck, and/or Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "marshmacaron" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
