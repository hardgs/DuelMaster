-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5352328, "Exosister Sophia", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, then if you control \"Exosister Irene\", you gain 800 LP.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "exosister" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
