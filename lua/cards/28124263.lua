-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28124263, "Morphtronic Cameran", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower \"Morphtronic\" monster from your hand or Graveyard, except \"Morphtronic Cameran\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "morphtronic" }, exclude = "morphtronic cameran", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
