-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94484482, "Slip Summon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 4 or lower monster from your hand in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, pos = "defense", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
