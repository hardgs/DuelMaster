-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32231618, "Prediction Princess Coinorma", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or higher Flip monster from your hand or Deck in face-down Defense Position, also you cannot activate monster effects for the rest of this turn, except \"Prediction Princess\" monsters'.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "prediction princess" }, exclude = "prediction princess", levelMin = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
