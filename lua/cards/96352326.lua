-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96352326, "Eda the Sun Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Spellcaster monster with 1500 DEF from your hand or Deck in face-down Defense Position, except \"Eda the Sun Magician\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", race = "Spellcaster", names = { "eda the sun magician" }, exclude = "eda the sun magician" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
