-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52963531, "Performapal Splashmammoth", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon 1 face-up \"Odd-Eyes\" Pendulum Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "odd-eyes" }, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
