-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59080, "Magia Magic - Thunder of Judgment", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Spellcaster monster from your hand, face-up Extra Deck, or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, race = "Spellcaster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
