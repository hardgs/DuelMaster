-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49905576, "Meltiel, Sage of the Sky", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "gain 1000 LP, and if you do, if \"The Sanctuary in the Sky\" is on the field, destroy 1 card your opponent controls.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
