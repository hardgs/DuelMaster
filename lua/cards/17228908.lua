-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17228908, "Lost World", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"Jurraegg Token\" (Dinosaur-Type/EARTH/Level 1/ATK 0/DEF 0) to your opponent's field in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", pos = "defense", attribute = "EARTH", names = { "jurraegg token" }, level = 1, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
