-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47960073, "K9-04 Noroi", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 non-Machine \"K9\" monster from your Deck, but you cannot Special Summon from the Extra Deck, except \"K9\" monsters, while you control that face-up monster.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "k9" }, exclude = "k9" }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
