-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(176392, "Koa'ki Meiru Prototype", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Koa'ki Meiru Token\" (Rock-Type/EARTH/Level 4/ATK 1800/DEF 1800).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "EARTH", names = { "koa'ki meiru token" }, level = 4, atk = 1800, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
