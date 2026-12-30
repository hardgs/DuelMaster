-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40279770, "Black Feather Beacon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 4 or lower \"Blackwing\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "blackwing" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
