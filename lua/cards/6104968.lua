-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6104968, "Bubonic Vermin", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Bubonic Vermin\" from your Deck in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "bubonic vermin" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "shuffle" }) end }
end)
