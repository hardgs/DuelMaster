-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61488417, "Chiwen, Light of the Yang Zing", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Yang Zing\" monster from your Deck, except \"Chiwen, Light of the Yang Zing\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "LIGHT", names = { "yang zing" }, exclude = "chiwen, light of the yang zing" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
