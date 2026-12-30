-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41705642, "Salvage Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Tuner monster from your hand or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
