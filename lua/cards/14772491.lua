-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14772491, "Common Soul", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Neo-Spacian\" monster from your hand to the same side of the field as the selected monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "neo-spacian" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
