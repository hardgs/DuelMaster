-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36614113, "D/D Ark", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 face-up \"D/D\" Pendulum Monster from your Extra Deck, except \"D/D Ark\", but its effects are negated.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "d/d" }, exclude = "d/d ark", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
