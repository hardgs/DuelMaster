-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73941492, "Harmonizing Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Magician\" Pendulum Monster from your Deck in Defense Position, except \"Harmonizing Magician\", but negate its effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "magician" }, exclude = "harmonizing magician", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "defense" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
