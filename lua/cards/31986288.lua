-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31986288, "Regenerating Rose", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 2 \"Regenerating Rose Tokens\" (Plant-Type/DARK/Level 3/ATK 1200/DEF 1200).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "regenerating rose tokens" }, level = 3, atk = 1200, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
