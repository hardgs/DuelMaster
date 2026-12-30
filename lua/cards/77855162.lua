-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77855162, "Tilting Entrainment", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower Pendulum Monster from your hand or face-up from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, levelMax = 4, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
