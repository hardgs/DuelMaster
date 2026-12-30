-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2526224, "Fire King High Avatar Kirin", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Fire King\" monster from your hand or GY, except \"Fire King High Avatar Kirin\"", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "FIRE", names = { "fire king" }, exclude = "fire king high avatar kirin" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
