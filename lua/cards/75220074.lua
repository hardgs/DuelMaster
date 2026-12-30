-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75220074, "Armed Dragon, the Armored Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 or lower WIND Dragon monster from your hand or Deck, except \"Armed Dragon, the Armored Dragon\", but it cannot attack directly this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dragon", attribute = "WIND", names = { "armed dragon, the armored dragon" }, exclude = "armed dragon, the armored dragon", levelMax = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
