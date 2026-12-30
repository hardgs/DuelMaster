-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22404570, "Power Patron Shade of the Final Hour", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Power Patron\" monster from your hand, face-up Extra Deck, or GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, names = { "power patron" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
