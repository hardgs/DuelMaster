-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85551711, "Ebon High Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 DARK Spellcaster-Type monster from your hand or Deck", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
