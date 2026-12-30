-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74845897, "Rekindling", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon from your GY as many FIRE monsters as possible with 200 DEF, but banish them during the End Phase of this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "FIRE" }, n = { min = 1, max = 99 } }, pos = "attack" }) end }
end)
