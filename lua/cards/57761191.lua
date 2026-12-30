-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57761191, "Metaltron XII, the True Dracombatant", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Fusion, Synchro, or Xyz Monster that is EARTH, WATER, FIRE, or WIND from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "WIND", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
