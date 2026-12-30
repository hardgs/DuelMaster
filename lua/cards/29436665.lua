-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29436665, "Dark Eradicator Warlock", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "inflict 1000 damage to your opponent immediately after it resolves.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
