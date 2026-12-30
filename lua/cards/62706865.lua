-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62706865, "Draconnet", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 2 or lower Normal Monster from your hand or Deck in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", levelMax = 2, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
