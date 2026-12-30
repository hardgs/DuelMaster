-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80044027, "Mikanko Fire Dance", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Mikanko\" monster from your hand or GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mikanko" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
