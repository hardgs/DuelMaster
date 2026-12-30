-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93715853, "Mekanikal Arkfiend", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Normal Monster from your hand or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
