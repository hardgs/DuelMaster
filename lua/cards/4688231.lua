-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4688231, "Metalfoes Mithrilium", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Metalfoes\" Pendulum Monster from your GY or face-up Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "metalfoes" }, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
